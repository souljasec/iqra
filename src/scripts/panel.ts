// The word panel: everything about the chosen word. At the bottom on phones, pulled down to close;
// beside the text on computers. Text from outside sources is only ever set via textContent.
import { baseForms } from '../lib/lemma.ts';
import { exampleBold, isShortQuery, sameWords, tatoebaExamples, tatoebaUrl, type Example } from '../lib/meanings.ts';
import { offers, type Chosen } from '../lib/sheet.ts';
import { isStatus } from '../lib/terms.ts';
import { pullDown } from './drag.ts';
import { computer } from './pages.ts';
import { isOneLine } from './player.ts';
import { sayOrTell, words } from './say.ts';
import { chosen, config, fillParent, level, link, lookUp, onChange, remove, setLevel, setMeaning, termOf } from './terms.ts';

const $ = (id: string) => document.getElementById(id)!;
export const sheet = $('sheet');
export const panel = sheet.querySelector<HTMLElement>('.panel')!;
const SPEAKER = $('say').innerHTML; // reuse the server-rendered icons
const CLOSE = sheet.querySelector('.close')!.innerHTML;
const meaning = $('meaning') as HTMLTextAreaElement;
let close = () => {};
let filled: Chosen | null = null; // the word whose examples are loaded

export const onClose = (f: () => void) => (close = f);
export const isOpen = () => !sheet.hidden;

export function openPanel() {
  sheet.hidden = false;
  render();
  panel.scrollTop = 0;
}

/** A button made here rather than on the server. */
function button(className: string, text: string, run: () => void) {
  const b = document.createElement('button');
  b.className = className;
  b.textContent = text;
  b.addEventListener('click', run);
  return b;
}

function render() {
  if (!chosen || sheet.hidden) return;
  if (filled !== chosen) fill(chosen);
  showMeanings(chosen);
  showLevel();
  showParent(chosen);
}

/** What belongs to the word and does not change while it is chosen. */
function fill(c: Chosen) {
  filled = c;
  panel.classList.toggle('long', !isShortQuery(c.q));
  $('level-box').hidden = !c.savable; // sentences are not vocabulary
  meaning.readOnly = !c.savable;
  ($('parent-form') as HTMLFormElement).hidden = true;
  const whole = !c.sentence || isOneLine() || sameWords(c.sentence, c.q); // shown already, or has its own button
  $('whole-box').hidden = whole;
  $('whole').hidden = false;
  $('whole-tr').replaceChildren();
  showExamples(c);
}

// ---- meanings ----------------------------------------------------------------

function showMeanings(c: Chosen) {
  // Not under the student's fingers while they type their own.
  if (document.activeElement !== meaning) meaning.value = c.meaning;
  meaning.placeholder = c.state === 'asking' ? '…' : config.i18n.failed;
  fit();
  $('alts').replaceChildren(...(c.savable ? offers(c.found, c.meaning).map((m) => button('offer', m, () => setMeaning(m))) : []));
}

/** As high as its text. */
function fit() {
  meaning.style.height = 'auto';
  meaning.style.height = `${meaning.scrollHeight}px`;
}

meaning.addEventListener('input', fit);
meaning.addEventListener('keydown', (e) => {
  if (e.key !== 'Enter' || e.isComposing) return;
  e.preventDefault();
  meaning.blur();
});
meaning.addEventListener('change', () => {
  setMeaning(meaning.value.replace(/\s+/g, ' ').trim());
});
meaning.addEventListener('blur', () => chosen && showMeanings(chosen)); // emptied: the old one comes back

// ---- level ---------------------------------------------------------------------

function showLevel() {
  const s = level();
  $('level-box').querySelectorAll<HTMLElement>('[data-s]').forEach((b) => b.setAttribute('aria-pressed', String(Number(b.dataset.s) === s)));
  $('remove').hidden = s === undefined;
}

$('level-box').addEventListener('click', (e) => {
  const s = Number((e.target as HTMLElement).closest<HTMLElement>('[data-s]')?.dataset.s);
  if (isStatus(s)) setLevel(s);
});
$('remove').addEventListener('click', remove);

// ---- base word -----------------------------------------------------------------

function showParent(c: Chosen) {
  $('parent-box').hidden = !c.savable || c.term.includes(' ');
  const p = termOf(c.term)?.p;
  $('parent-add').hidden = !!p;
  $('parent-chips').replaceChildren(...(p ? [linked(p)] : baseForms(c.term, config.lang).map((b) => button('chip', `+ ${b}`, () => link(b)))));
}

/** The linked base word and its meaning (looked up once if it has none yet). */
function linked(p: string) {
  const chip = document.createElement('span');
  chip.className = 'chip on';
  const b = document.createElement('b');
  b.textContent = p;
  const m = termOf(p)?.t;
  if (!m) askParent(p);
  const off = button('', '', () => link(null));
  off.innerHTML = CLOSE;
  off.setAttribute('aria-label', config.i18n.unlink);
  chip.append(b, m ? ` · ${m}` : '', off);
  return chip;
}

const asked = new Set<string>();
function askParent(p: string) {
  if (asked.has(p)) return;
  asked.add(p);
  fillParent(p);
}

$('parent-add').addEventListener('click', () => {
  ($('parent-form') as HTMLFormElement).hidden = false;
  ($('parent-input') as HTMLInputElement).focus();
});
$('parent-form').addEventListener('submit', (e) => {
  e.preventDefault();
  const input = $('parent-input') as HTMLInputElement;
  if (input.value.trim()) link(input.value);
  input.value = '';
  ($('parent-form') as HTMLFormElement).hidden = true;
});

// ---- the whole sentence, and examples --------------------------------------------

$('whole').addEventListener('click', async () => {
  const c = chosen;
  if (!c) return;
  $('whole').hidden = true;
  const row = sentenceRow({ text: c.sentence, tr: '…' }, exampleBold(c.q));
  $('whole-tr').replaceChildren(row);
  const j = await lookUp(c.sentence);
  row.querySelector('.tr')!.textContent = j?.vi ?? config.i18n.failed;
});

async function showExamples(c: Chosen) {
  $('ex').hidden = true;
  if (!isShortQuery(c.q)) return;
  const items = await tatoeba(c.q);
  if (c !== chosen || !items.length) return;
  $('ex-list').replaceChildren(...items.map((x) => sentenceRow(x, exampleBold(c.q))));
  $('ex').hidden = false;
}

/** Example sentences for a word; none when Tatoeba is unreachable (examples are optional). */
const tatoeba = (q: string): Promise<Example[]> =>
  fetch(tatoebaUrl(q, config.lang, config.meaning))
    .then(async (r) => tatoebaExamples((await r.json()).data, config.meaning))
    .catch(() => []);

/** A speaker button, the sentence (looked-up words in bold) and its translation. */
function sentenceRow(x: Example, isBold: (t: string) => boolean) {
  const row = document.createElement('div');
  row.className = 'exi';
  const src = document.createElement('div');
  src.className = 'src';
  src.lang = config.lang;
  src.dir = 'auto';
  words(src, x.text, isBold);
  const speaker = button('ear', '', () => sayOrTell(x.text, src));
  speaker.innerHTML = SPEAKER;
  speaker.setAttribute('aria-label', config.i18n.listenSentence);
  const tr = document.createElement('div');
  tr.className = 'tr';
  tr.dir = 'auto';
  tr.textContent = x.tr;
  const col = document.createElement('div');
  col.append(src, tr);
  row.append(speaker, col);
  return row;
}

onChange(render);
$('say').addEventListener('click', () => chosen && sayOrTell(chosen.q, $('term')));
sheet.querySelector('.close')!.addEventListener('click', () => close());
pullDown(panel, () => !computer.matches, () => close());
