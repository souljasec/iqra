// Flashcards: tap to flip, swipe right for "knew it" and left for "again". The next card shows at
// once and the answer is saved behind it; a card whose answer could not be saved comes back.
import { around, baseLine, isSettled, lean, progress, putBack, type Card } from '../lib/cards.ts';
import { letGo } from '../lib/gesture.ts';
import type { Learn } from '../lib/languages.ts';
import { isStatus, type Status } from '../lib/terms.ts';
import { celebrate, xpFeedback } from './celebrate.ts';
import { drag } from './drag.ts';
import { recall, remember } from './store.ts';
import { hasVoice, speak } from './voice.ts';

const $ = (id: string) => document.getElementById(id)!;
const config = JSON.parse($('cards').dataset.config!) as {
  rate: number;
  lang: Learn;
  cards: Card[];
  i18n: Record<'noMeaning' | 'done' | 'saveFailed' | 'noVoice', string>;
};
const top = $('top');
const face = part('.face');
const own = part('.own') as HTMLTextAreaElement;
const calm = matchMedia('(prefers-reduced-motion: reduce)');
const EASE = 'cubic-bezier(0.2, 0.8, 0.2, 1)';
let left = config.cards;
const total = left.length;
let lastXp: Parameters<typeof xpFeedback>[0];

function part(selector: string) {
  return top.querySelector<HTMLElement>(selector)!;
}

const move = (el: HTMLElement, frames: Keyframe[], duration: number, easing = EASE) =>
  el.animate(frames, { duration: calm.matches ? 0 : duration, easing, fill: 'backwards' }).finished;

/** A short message, until the next tap. */
function tell(text: string) {
  $('note').textContent = text;
  $('note').hidden = false;
  addEventListener('pointerdown', () => ($('note').hidden = true), { once: true });
}

// ---- showing a card ----------------------------------------------------------

function term(el: HTMLElement, text: string) {
  el.textContent = text;
  el.classList.toggle('long', text.length > 24);
}

function render() {
  showCount();
  showUnder();
  const c = left[0];
  if (!c) return;
  term(part('.term'), c.term);
  showSentence(c);
  part('.parent').textContent = baseLine(c);
  part('.levels').querySelectorAll<HTMLElement>('[data-s]').forEach((b) => b.setAttribute('aria-pressed', String(Number(b.dataset.s) === c.status)));
  turn(false);
  showMeaning(c);
  if (!c.translation) findMeaning(c);
  part('.middle').scrollTop = 0;
}

function showCount() {
  const { at, done } = progress(left.length, total);
  $('count').textContent = `${at}/${total}`;
  $('fill').style.setProperty('--done', String(done));
}

function showUnder() {
  const next = left[1];
  $('under').hidden = !next;
  if (next) term($('under').querySelector<HTMLElement>('.term')!, next.term);
}

/** The source sentence with the term in bold, from text nodes only (no HTML). */
function showSentence(c: Card) {
  const cut = around(c.sentence, c.term);
  const b = document.createElement('b');
  b.textContent = cut?.[1] ?? '';
  part('.ctx').replaceChildren(...(cut ? [cut[0], b, cut[2]] : [c.sentence]));
}

function showMeaning(c: Card, text = c.translation || '…') {
  part('.meaning').textContent = text;
  part('.meaning').classList.toggle('none', !c.translation);
}

/** A term marked before its meaning loaded: look it up now. It is saved along with the answer. */
async function findMeaning(c: Card) {
  const r = await fetch(`/api/translate?lang=${config.lang}&q=${encodeURIComponent(c.term)}`).catch(() => null);
  const found: string = r?.ok ? (await r.json()).vi : '';
  c.translation ||= found;
  if (left[0] === c) showMeaning(c, c.translation || config.i18n.noMeaning);
}

// ---- flipping ------------------------------------------------------------------

const isFlipped = () => !part('.answer').hidden;

function turn(flipped: boolean) {
  part('.answer').hidden = !flipped;
  part('.show').hidden = flipped;
  edit(false);
}

async function flip() {
  const c = left[0];
  const to = !isFlipped();
  if (to) speak(c.term, config.lang, config.rate); // first: must run inside the tap for iOS to allow audio
  await move(face, [{ transform: 'none' }, { transform: 'rotateY(90deg)' }], 130, 'ease-in');
  if (left[0] !== c) return; // answered meanwhile
  turn(to);
  move(face, [{ transform: 'rotateY(-90deg)' }, { transform: 'none' }], 170, 'ease-out');
}

face.addEventListener('click', (e) => {
  const control = (e.target as HTMLElement).closest('button, textarea');
  if (!control || control.matches('.show')) flip();
});
part('.ear').addEventListener('click', () => {
  if (hasVoice(config.lang)) speak(left[0].term, config.lang, config.rate);
  else tell(config.i18n.noVoice);
});

// ---- changing the meaning ----------------------------------------------------------

const isEditing = () => document.activeElement === own;

function edit(on: boolean) {
  own.hidden = !on;
  part('.meaning').hidden = on;
}

function fit() {
  own.style.height = 'auto';
  own.style.height = `${own.scrollHeight}px`;
}

part('.edit').addEventListener('click', () => {
  turn(true);
  edit(true);
  own.value = left[0].translation;
  fit();
  own.focus({ preventScroll: true });
  part('.middle').scrollLeft = 0;
});
own.addEventListener('input', fit);
own.addEventListener('keydown', (e) => {
  if (e.key !== 'Enter' || e.isComposing) return;
  e.preventDefault();
  own.blur();
});
own.addEventListener('blur', () => {
  const c = left[0];
  const text = own.value.replace(/\s+/g, ' ').trim();
  edit(false);
  if (c && text && text !== c.translation) setMeaning(c, text);
});

async function setMeaning(c: Card, text: string) {
  const before = c.translation;
  c.translation = text;
  showMeaning(c);
  const r = await send(c, '/api/words', { status: c.status, translation: text });
  if (r?.ok) return;
  c.translation = before;
  if (left[0] === c) showMeaning(c);
  tell(config.i18n.saveFailed);
}

// ---- answering ------------------------------------------------------------------------

/** What is being sent for each card: one thing at a time, so an answer never overtakes a new meaning. */
const sending = new Map<Card, Promise<Response | null>>();

function send(c: Card, url: string, body: object) {
  const post = () =>
    fetch(url, { method: 'POST', keepalive: true, headers: { 'content-type': 'application/json' }, body: JSON.stringify({ lang: config.lang, term: c.term, ...body }) }).catch(() => null);
  const before = sending.get(c);
  const r = before ? before.then(post) : post();
  sending.set(c, r);
  return r;
}

const review = (correct: boolean) => (c: Card) => send(c, '/api/review', { correct, translation: c.translation });
/** A level chosen by hand is an answer too: the card is due again when that level is. */
const setLevel = (status: Status) => (c: Card) => send(c, '/api/words', { status, translation: c.translation });

/** The top card leaves to one side, from where the finger let it go, and its answer is saved. */
function answer(way: -1 | 1, how: (c: Card) => Promise<Response | null>, from = 0) {
  const c = left[0];
  if (!c) return;
  $('note').hidden = true;
  own.blur(); // a meaning being typed is kept
  flyOff(way, from);
  left = left.slice(1);
  render();
  top.hidden = !left.length;
  rise();
  $('how').classList.add('known');
  remember('cards', 1);
  settle(c, how(c));
}

async function settle(c: Card, saving: Promise<Response | null>) {
  const r = await saving;
  if (r?.status === 401) return location.assign('/login');
  if (!r || !isSettled(r.status)) comeBack(c);
  else if (r.ok) await reward((await r.json()).xp);
  finish(c);
}

function comeBack(c: Card) {
  const wasEmpty = !left.length;
  left = putBack(left, c);
  tell(config.i18n.saveFailed);
  if (!wasEmpty) return void (showCount(), showUnder());
  top.hidden = false;
  render();
}

/** The last answer's XP goes into the celebration at the end. */
async function reward(xp: typeof lastXp) {
  if (left.length) return xpFeedback(xp);
  lastXp = xp;
}

/** Done once every card is answered and every answer saved. */
function finish(c: Card) {
  sending.delete(c);
  if (left.length || sending.size) return;
  for (const id of ['deck', 'answers', 'how']) $(id).hidden = true;
  $('done').hidden = false;
  celebrate(config.i18n.done, lastXp);
}

// ---- movement -----------------------------------------------------------------------------

const place = (d: number) => `translateX(${d}px) rotate(${calm.matches ? 0 : lean(d, top.offsetWidth).angle}deg)`;

function pull(d: number) {
  const { sure } = lean(d, top.offsetWidth);
  top.style.transform = d ? place(d) : '';
  part('.mark.yes').style.opacity = String(d > 0 ? sure : 0);
  part('.mark.no').style.opacity = String(d < 0 ? sure : 0);
}

/** A copy flies off, so the real card can show the next word at once. */
function flyOff(way: -1 | 1, from: number) {
  pull(from || way); // a button shows its mark as well
  part(way > 0 ? '.mark.yes' : '.mark.no').style.opacity = '1';
  const copy = top.cloneNode(true) as HTMLElement;
  pull(0);
  if (calm.matches) return;
  copy.removeAttribute('id');
  copy.inert = true;
  copy.style.zIndex = '2';
  $('deck').append(copy);
  const away = way * (innerWidth / 2 + top.offsetWidth);
  move(copy, [{ transform: place(from) }, { transform: place(away) }], 320, 'cubic-bezier(0.3, 0.4, 0.6, 1)').then(() => copy.remove());
}

/** The next card comes up from behind. */
const rise = () => move(top, [{ transform: 'scale(0.94) translateY(14px)' }, { transform: 'none' }], 260);

drag(top, 'x', {
  may: () => !isEditing(),
  move: pull,
  end(d, speed) {
    const way = letGo(d, speed, top.offsetWidth);
    if (way) return answer(way, review(way > 0), d);
    pull(0);
    if (d) move(top, [{ transform: place(d) }, { transform: 'none' }], 260);
  },
});

$('good').addEventListener('click', () => answer(1, review(true)));
$('again').addEventListener('click', () => answer(-1, review(false)));
part('.levels').addEventListener('click', (e) => {
  const s = Number((e.target as HTMLElement).closest<HTMLElement>('[data-s]')?.dataset.s);
  if (isStatus(s) && s !== left[0].status) answer(1, setLevel(s));
});

const KEYS: Record<string, () => void> = { ArrowRight: () => $('good').click(), ArrowLeft: () => $('again').click(), ' ': flip };
document.addEventListener('keydown', (e) => {
  const busy = (e.target as HTMLElement).closest('button, a, textarea') && (e.key === ' ' || isEditing());
  if (busy || e.repeat || !left.length || document.querySelector('.celebrate') || !KEYS[e.key]) return;
  e.preventDefault();
  KEYS[e.key]();
});

$('how').hidden = !!recall('cards'); // later in the same sitting it only fades, so the card keeps its size
render();
