// Where the reader is in the text: pages to swipe on phones (the browser's own sideways scrolling
// with a snap point per page), plain scrolling on computers or when chosen. Moves there, follows
// the position line, and remembers the place as a sentence, so it survives any change of size.
import { followBy } from '../lib/player.ts';
import { openAt, pageAt, savePlace, sentenceOn, viewFor, type View } from '../lib/pages.ts';
import { recall, remember } from './store.ts';

const $ = (id: string) => document.getElementById(id)!;
const reader = $('reader');
const box = $('pages'); // what scrolls in page view
const line = $('where') as HTMLInputElement;
export const sentences = [...document.querySelectorAll<HTMLElement>('#text .s')];
const PLACE = `pos.${reader.dataset.text}`;

/** A computer keeps the scrolling text with the word panel beside it. */
export const computer = matchMedia('(min-width: 60rem) and (pointer: fine)');
export const calm = matchMedia('(prefers-reduced-motion: reduce)');
const smooth = (yes: boolean): ScrollBehavior => (yes && !calm.matches ? 'smooth' : 'instant');

const view = (): View => viewFor(computer.matches, recall('view'));
export const paged = () => reader.dataset.view === 'pages' && !reader.classList.contains('one');

/** The text does not scroll up and down: it has pages, or shows one sentence. */
export const fixed = () => reader.dataset.view === 'pages' || reader.classList.contains('one');

let count = 1;
let turning: number | null = null; // the page being turned to
let place = openAt(recall(PLACE), sentences.length); // the sentence the reader is at
export const here = () => place;

// ---- measuring -------------------------------------------------------------

const width = () => box.getBoundingClientRect().width;
const rtl = box.dir === 'rtl';
const scrolled = () => Math.abs(box.scrollLeft); // negative in right-to-left

/** The page where an element starts. */
function pageOf(el: Element): number {
  const r = el.getClientRects()[0];
  const b = box.getBoundingClientRect();
  if (!r) return 0;
  return pageAt((rtl ? b.right - r.right : r.left - b.left) + scrolled(), b.width);
}

const pageNow = () => Math.round(scrolled() / width());
const maxScroll = () => document.documentElement.scrollHeight - innerHeight;
const top = () => document.querySelector('.rbar')!.getBoundingClientRect().bottom + 16;
const bottom = () => $('player').getBoundingClientRect().top - 8;

// ---- moving ----------------------------------------------------------------

function turnTo(page: number, animate: boolean) {
  turning = page;
  box.scrollTo({ left: page * width() * (rtl ? -1 : 1), behavior: smooth(animate) });
}

/** Brings an element into view if it is not: by turning the page, or by scrolling the least that works. */
export function reveal(el: Element, animate = true) {
  if (!paged()) {
    const by = followBy(el.getBoundingClientRect(), { top: top(), bottom: bottom() });
    if (by) scrollBy({ top: by, behavior: smooth(animate) });
  } else if (pageOf(el) !== (turning ?? pageNow())) turnTo(pageOf(el), animate);
}

/** Goes to a sentence without showing the way there. */
function goTo(i: number) {
  if (paged()) turnTo(i ? pageOf(sentences[i]) : 0, false);
  else scrollTo({ top: i ? scrollY + sentences[i].getBoundingClientRect().top - top() : 0, behavior: 'instant' });
}

// ---- the position line -----------------------------------------------------

const part = () => (paged() ? scrolled() / Math.max(1, (count - 1) * width()) : scrollY / Math.max(1, maxScroll()));

function showPart() {
  const p = Math.min(1, Math.max(0, part()));
  line.value = String(p);
  line.style.setProperty('--at', String(p));
}

line.addEventListener('input', () => {
  const p = Number(line.value);
  line.style.setProperty('--at', String(p));
  if (paged()) turnTo(Math.round(p * (count - 1)), false);
  else scrollTo({ top: p * maxScroll(), behavior: 'instant' });
});
line.addEventListener('change', showPart); // the dot settles on the page

// ---- remembering -----------------------------------------------------------

/** The first sentence that can be read now. */
function firstSeen(): number {
  if (paged()) return sentenceOn(sentences.map(pageOf), pageNow());
  return Math.max(0, sentences.findIndex((s) => s.getBoundingClientRect().bottom > top()));
}

let settling = 0;
function moved() {
  if (reader.classList.contains('one')) return; // the player says where we are
  showPart();
  clearTimeout(settling);
  settling = window.setTimeout(() => {
    turning = null;
    if (!paged() && scrollY === 0) setPlace(0);
    else setPlace(firstSeen());
  }, 200);
}

export function setPlace(i: number) {
  place = i;
  remember(PLACE, savePlace(i));
}

// ---- layout ----------------------------------------------------------------

/** One snap point per page. They also make the last page full width, so it can be reached. */
function countPages() {
  $('snaps').replaceChildren();
  count = paged() ? pageOf($('finish-page')) + 1 : 1;
  if (!paged()) return;
  const points = Array.from({ length: count }, (_, i) => {
    const s = document.createElement('i');
    s.style.insetInlineStart = `${i * 100}%`;
    return s;
  });
  $('snaps').append(...points);
}

/** After anything that changes the lines (size, font, rotation, view): count again, stay at the sentence. */
export function layOut() {
  const at = place;
  reader.dataset.view = view();
  countPages();
  goTo(at);
  showPart();
  clearTimeout(settling); // that was us, not the reader
  turning = null;
  place = at;
}

export function setView(v: View) {
  remember('view', v);
  layOut();
}

box.addEventListener('scroll', moved, { passive: true });
addEventListener('scroll', moved, { passive: true });
let size = '';
new ResizeObserver(() => {
  // On phones the height also changes when the browser's own bars slide away while scrolling.
  const now = paged() ? `${box.clientWidth}×${box.clientHeight}` : `${box.clientWidth}`;
  if (now !== size) layOut();
  size = now;
}).observe(box);
document.fonts?.ready.then(layOut);

// Arrow keys turn pages, unless something else is using them.
document.addEventListener('keydown', (e) => {
  const way = { ArrowRight: 1, ArrowLeft: -1 }[e.key];
  if (!way || !paged() || (e.target as Element).closest('input, dialog')) return;
  e.preventDefault();
  turnTo(Math.min(count - 1, Math.max(0, pageNow() + (rtl ? -way : way))), true);
});

box.addEventListener('touchstart', () => (turning = null), { passive: true });

history.scrollRestoration = 'manual'; // we know better: the sentence
layOut();
