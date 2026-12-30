// The space beside a sentence plays the text from there. Mouse: the sentence is underlined on the way,
// a click plays. Finger: a tap, or hold and slide up and down to choose; letting go plays.
// The small gaps between words never count: a tap that just misses a word must not start the sound.
import { besideLine, type Box } from '../lib/player.ts';
import { computer } from './pages.ts';
import { isOneLine, playAt, units } from './player.ts';

const $ = (id: string) => document.getElementById(id)!;
const pages = $('pages');
const text = $('text');
const HOLD_MS = 350; // as for words
const MOVE_PX = 8;

const isEmpty = (e: Event) => !isOneLine() && !(e.target as Element).closest('.w, a, button, input, .ttl, #finish-page');

/** The part of the screen that shows the text: this page, between the bar and the player. */
function shown(): Box {
  const { left, right } = pages.getBoundingClientRect();
  return { left, right, top: document.querySelector('.rbar')!.getBoundingClientRect().bottom, bottom: $('player').getBoundingClientRect().top };
}

const overlap = (r: Box, view: Box) => r.right > view.left && r.left < view.right && r.bottom > view.top && r.top < view.bottom;
const sentencesOf = (unit: Element) => (unit.matches('.s') ? [unit] : [...unit.querySelectorAll('.s')]);

/** The sentence at a point of the screen, or -1. `any`: also right on the text, and however far. */
function at(x: number, y: number, any = false): number {
  const view = shown();
  const boxes: Box[] = [];
  const owner: number[] = [];
  units.forEach((u, i) => {
    for (const s of sentencesOf(u)) {
      for (const [n, r] of [...s.getClientRects()].entries()) {
        if (!overlap(r, view)) continue; // another page
        boxes.push({ left: r.left, right: r.right, top: r.top, bottom: r.bottom, starts: n === 0 });
        owner.push(i);
      }
    }
  });
  return owner[besideLine(boxes, x, y, any)] ?? -1;
}

let aimed = -1;
function aim(i: number) {
  if (i === aimed) return;
  units[aimed]?.classList.remove('aim');
  units[i]?.classList.add('aim');
  pages.classList.toggle('aiming', i >= 0);
  aimed = i;
}

// ---- mouse -----------------------------------------------------------------

let frame = 0;
pages.addEventListener('pointermove', (e) => {
  if (e.pointerType !== 'mouse') return;
  cancelAnimationFrame(frame);
  frame = requestAnimationFrame(() => aim(!e.buttons && isEmpty(e) ? at(e.clientX, e.clientY) : -1));
});
const lose = () => {
  cancelAnimationFrame(frame);
  if (!holding) aim(-1);
};
pages.addEventListener('pointerleave', lose);
addEventListener('scroll', lose, { passive: true });

// ---- click and tap ---------------------------------------------------------

// On a phone, a tap beside the words first lets go of a chosen one (select.ts, which runs later).
let busy = false;
let pressed = false; // the press began on empty space too: not the end of dragging across words
pages.addEventListener('pointerdown', (e) => {
  pressed = isEmpty(e);
  busy = !computer.matches && !!text.querySelector('.sel, .start');
}, { capture: true });
pages.addEventListener('click', (e) => {
  if (!pressed || busy || !isEmpty(e)) return;
  const i = at(e.clientX, e.clientY);
  aim(-1);
  if (i >= 0) playAt(i);
});

// ---- hold and slide --------------------------------------------------------

let timer = 0;
let holding = false;
let from = { x: 0, y: 0 };

function stop() {
  clearTimeout(timer);
  holding = false;
  aim(-1);
}

text.addEventListener('touchstart', (e) => {
  stop();
  if (e.touches.length > 1 || !isEmpty(e) || text.querySelector('.start')) return;
  from = { x: e.touches[0].clientX, y: e.touches[0].clientY };
  timer = window.setTimeout(() => {
    holding = true;
    navigator.vibrate?.(15);
    aim(at(from.x, from.y, true));
  }, HOLD_MS);
}, { passive: true });

text.addEventListener('touchmove', (e) => {
  const p = e.touches[0];
  if (holding) {
    e.preventDefault(); // or the text scrolls or turns the page
    aim(at(p.clientX, p.clientY, true));
  } else if (Math.hypot(p.clientX - from.x, p.clientY - from.y) > MOVE_PX) clearTimeout(timer);
}, { passive: false });

text.addEventListener('touchend', (e) => {
  const i = aimed;
  const chosen = holding;
  stop();
  if (!chosen) return;
  e.preventDefault(); // no click after it
  if (i >= 0) playAt(i); // at once: phones let sound start only during the touch
});
text.addEventListener('touchcancel', stop);
