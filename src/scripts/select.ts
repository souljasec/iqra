// Choosing words in the text: by tap, by holding and dragging, or with the mouse. On phones a tap
// shows the bubble and the panel comes on request; on computers the panel beside the text opens.
import { isShortQuery, sameWords } from '../lib/meanings.ts';
import { scrollFor } from '../lib/sheet.ts';
import { hideBubble, onOpen, showBubble } from './bubble.ts';
import { calm, computer, fixed, paged } from './pages.ts';
import { isOpen, onClose, openPanel, panel, sheet } from './panel.ts';
import { isPlaying, oneLine, translateLine } from './player.ts';
import { say, words } from './say.ts';
import { choose, unchoose } from './terms.ts';

const $ = (id: string) => document.getElementById(id)!;
const reader = $('reader');
let picked: [HTMLElement, HTMLElement] | null = null; // first and last chosen word

const clearMarks = () => document.querySelectorAll('.sel, .w.start').forEach((x) => x.classList.remove('sel', 'start', 'part'));

/** Marks the words from a to b, in the order of the text; returns them in that order. */
function markRange(a: HTMLElement, b: HTMLElement): [HTMLElement, HTMLElement] {
  if (a.compareDocumentPosition(b) & Node.DOCUMENT_POSITION_PRECEDING) [a, b] = [b, a];
  clearMarks();
  const all = [...document.querySelectorAll<HTMLElement>('#text .w')];
  const range = all.slice(all.indexOf(a), all.indexOf(b) + 1);
  range.forEach((x) => x.classList.add('sel', ...(range.length > 1 ? ['part'] : [])));
  return [a, b];
}

const plain = (s: string) => s.replace(/\s+/g, ' ').trim();

/** Chooses the words from `a` to `b`. `tapped`: one word, by a tap; else a run of words. */
function pick(a: HTMLElement, b: HTMLElement, tapped = false) {
  picked = [a, b] = markRange(a, b);
  // Range text keeps the original spacing and punctuation between the words.
  const r = document.createRange();
  r.setStartBefore(a);
  r.setEndAfter(b);
  const q = plain(r.toString());
  const from = a.closest('.s');
  words($('term'), q);
  say(q, $('term')); // first: must run inside the tap for iOS to allow audio
  if (!isShortQuery(q) && sameWords(oneLine(), q)) return wholeLine(); // a few words may be saved
  choose(q, plain(from?.textContent ?? ''), from !== b.closest('.s'), tapped);
  present(a, b);
}

/** Sentence mode, all of its line: that translation has its own place, under the line. */
function wholeLine() {
  unchoose();
  hideBubble();
  sheet.hidden = true;
  translateLine();
}

/** An open panel goes straight on to the next word; else the bubble comes first (phones). */
function present(a: HTMLElement, b: HTMLElement) {
  if (computer.matches || isOpen()) return open();
  const one = a.getClientRects()[0];
  const last = b.getBoundingClientRect();
  const sameLine = Math.abs(last.top - one.top) < 4;
  showBubble(sameLine ? new DOMRect(Math.min(one.left, last.left), one.top, Math.max(one.right, last.right) - Math.min(one.left, last.left), one.height) : one);
}

function open() {
  hideBubble();
  openPanel();
  if (picked) keepVisible(...picked);
}

/** A tap inside a saved phrase opens the whole phrase, as in Lute. */
function pickAt(w: HTMLElement) {
  const mw = w.closest<HTMLElement>('.mw');
  if (!mw) return pick(w, w, true);
  const ws = mw.querySelectorAll<HTMLElement>('.w');
  pick(ws[0], ws[ws.length - 1], true);
  mw.classList.add('sel');
}

function close() {
  if (!picked) return;
  picked = null;
  unchoose();
  hideBubble();
  sheet.hidden = true;
  lift(null);
  if (!isPlaying()) window.speechSynthesis?.cancel();
  clearMarks();
}

onOpen(open);
onClose(close);
document.addEventListener('keydown', (e) => e.key === 'Escape' && close());

// Moving on in the text leaves the word behind.
let pageAt = 0;
$('pages').addEventListener('scroll', () => {
  const now = $('pages').scrollLeft;
  if (paged() && Math.abs(now - pageAt) > 24) close();
  if (!picked) pageAt = now;
}, { passive: true });
addEventListener('scroll', () => isOpen() || close(), { passive: true });
reader.addEventListener('leave', close);

// ---- keeping the word above the panel ---------------------------------------
// The panel covers the bottom of the text without a backdrop, so the next word can be tapped
// directly. Scrolling text gets room below it; a page is moved up behind the top bar.

const panelHeight = () => (sheet.hidden || computer.matches ? 0 : panel.offsetHeight);
new ResizeObserver(() => {
  document.body.style.paddingBottom = panelHeight() && !fixed() ? panelHeight() + 'px' : '';
}).observe(panel);

function keepVisible(a: HTMLElement, b: HTMLElement) {
  const header = document.querySelector('.rbar')!.getBoundingClientRect().bottom;
  // Examples load a moment later and make the panel higher, so keep clear of its full height (56vh).
  const limit = innerHeight - (computer.matches ? 0 : Math.max(panelHeight(), innerHeight * 0.56)) - 16;
  const by = scrollFor(a.getBoundingClientRect().top, b.getBoundingClientRect().bottom, header, limit);
  if (fixed()) lift(by);
  else if (by) scrollBy({ top: by, behavior: calm.matches ? 'auto' : 'smooth' });
}

let lifted = 0;
/** Moves the page up by so many px more; null puts it back. */
function lift(by: number | null) {
  lifted = by === null ? 0 : Math.max(0, lifted + by);
  $('flow').style.transform = lifted ? `translateY(${-lifted}px)` : '';
}

// ---- gestures -------------------------------------------------------------
//
// Touch:
//   tap                      one word (handled on click, below)
//   hold, then move          select the words under the finger; lift to translate + speak
//   hold, lift, tap another  Lute's two-step phrase selection
//   sweep sideways           turns the page (or the line in sentence mode); where the text
//                            scrolls, it selects words without holding first
//   move up/down first       ordinary scrolling
// Mouse: drag across words.

const LONG_PRESS_MS = 350;
const MOVE_PX = 8; // movement that turns a press into a sweep or a scroll
let start: HTMLElement | null = null; // first word of a two-step phrase pick
let timer = 0;
let skipClick = false; // the click that follows a long-press or a sweep
let held = false; // long-press fired during this touch
let touch: { el: HTMLElement; x: number; y: number } | null = null;
let sweep: { from: HTMLElement; to: HTMLElement } | null = null;

function setStart(el: HTMLElement | null) {
  if (el) close();
  clearMarks();
  start = el;
  el?.classList.add('start');
  $('pick').hidden = !el;
}

const wordAt = (x: number, y: number) => {
  const el = document.elementFromPoint(x, y)?.closest<HTMLElement>('.w');
  return el && text.contains(el) ? el : null;
};

const text = $('text');
text.addEventListener('contextmenu', (e) => e.preventDefault()); // Android long-press menu

text.addEventListener(
  'touchstart',
  (e) => {
    const el = (e.target as HTMLElement).closest<HTMLElement>('.w');
    if (!el || e.touches.length > 1) return;
    touch = { el, x: e.touches[0].clientX, y: e.touches[0].clientY };
    held = false;
    sweep = null;
    timer = window.setTimeout(() => {
      held = true;
      text.classList.add('holding'); // sentence mode must not take it for a swipe
      skipClick = true;
      navigator.vibrate?.(15);
      setStart(el);
    }, LONG_PRESS_MS);
  },
  { passive: true },
);

// Not passive: once a sweep has started, scrolling must be blocked so the finger can select.
text.addEventListener(
  'touchmove',
  (e) => {
    if (!touch) return;
    const p = e.touches[0];
    const dx = p.clientX - touch.x;
    const dy = p.clientY - touch.y;
    if (held) e.preventDefault(); // at once, or the phone starts turning the page
    if (!sweep) {
      if (Math.hypot(dx, dy) < MOVE_PX) return;
      clearTimeout(timer);
      // Moving after a hold is a selection; so is sideways first, unless sideways turns the page.
      if (!held && (Math.abs(dy) > Math.abs(dx) || fixed())) {
        touch = null;
        return;
      }
      setStart(null);
      sweep = { from: touch.el, to: touch.el };
    }
    e.preventDefault();
    const el = wordAt(p.clientX, p.clientY);
    if (el) {
      sweep.to = el;
      markRange(sweep.from, el);
    }
  },
  { passive: false },
);

text.addEventListener('touchend', (e) => {
  clearTimeout(timer);
  text.classList.remove('holding');
  if (sweep) {
    // touchend counts as a user gesture, so speech is allowed to start here (iOS too).
    e.preventDefault(); // no click after a sweep
    skipClick = true;
    pick(sweep.from, sweep.to);
  }
  touch = null;
  sweep = null;
});

text.addEventListener('touchcancel', () => {
  clearTimeout(timer);
  text.classList.remove('holding');
  if (sweep) clearMarks();
  touch = null;
  sweep = null;
});

// Mouse: drag across words, highlighted live.
let mouse: HTMLElement | null = null;
let over: HTMLElement | null = null; // the last word dragged to: letting go beside the text counts for it
text.addEventListener('pointerdown', (e) => {
  over = null;
  if (e.pointerType === 'mouse') mouse = (e.target as HTMLElement).closest<HTMLElement>('.w');
});
text.addEventListener('pointermove', (e) => {
  if (e.pointerType !== 'mouse' || !mouse || !(e.buttons & 1)) return;
  const el = wordAt(e.clientX, e.clientY);
  if (el && (over || el !== mouse)) markRange(mouse, (over = el));
});
text.addEventListener('pointerup', (e) => {
  if (e.pointerType !== 'mouse' || !mouse) return;
  const el = wordAt(e.clientX, e.clientY) ?? over;
  if (el && el !== mouse) {
    skipClick = true;
    setTimeout(() => (skipClick = false)); // no click comes when it was let go outside the text
    pick(mouse, el);
  }
  mouse = null;
});

// Taps are handled on click: it is the event every phone accepts for starting speech.
text.addEventListener('click', (e) => {
  const el = (e.target as HTMLElement).closest<HTMLElement>('.w');
  if (skipClick) {
    skipClick = false;
    return;
  }
  if (!el) return computer.matches || close(); // a tap beside the words
  if (start) {
    const a = start;
    setStart(null);
    pick(a, el);
  } else pickAt(el);
});

$('pick-cancel').addEventListener('click', () => setStart(null));
