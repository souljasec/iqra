// The player under a text, and sentence mode (one line at a time). A text with a recording plays
// it, line by line as timed; one without is read by the device's voice, sentence by sentence.
import { brand } from '../brand/brand';
import { followBy, nextSpeed, playFrom, savedSpeed } from '../lib/player.ts';
import { spokenAt } from '../lib/sheet.ts';
import type { Learn } from '../lib/languages.ts';
import { keepAwake, lockScreen } from './device.ts';
import { DeviceVoice, Recording, type Reports } from './sound.ts';
import { hasVoice } from './voice.ts';

const $ = (id: string) => document.getElementById(id)!;
const bar = $('player');
const { lang, rate, audio: src, cues } = JSON.parse(bar.dataset.config!) as { lang: Learn; rate: number; audio: string; cues: number[] };
// A recording is timed by the body's lines, which are the paragraphs on screen.
const units = [...document.querySelectorAll<HTMLElement>(src ? '#text p' : '#text .s')];
const SPEED_KEY = `${brand.storagePrefix}.speed`;
let at = 0;
let playing = false;
let one = false; // sentence mode
let heardAll = false;
let following = true; // until the reader moves the text themselves

// ---- what is shown ---------------------------------------------------------

function show(i: number) {
  at = Math.max(0, Math.min(units.length - 1, i));
  units.forEach((u, n) => u.classList.toggle('current', n === at));
  // A sentence is inside a paragraph: hide the paragraphs without the current one too.
  document.querySelectorAll('#text p').forEach((p) => p.classList.toggle('has-current', p === units[at] || p.contains(units[at])));
  $('line').textContent = `${at + 1}/${units.length}`;
  $('line-tr').textContent = '';
  unmark();
}

/** The part of the screen that shows text, between the top bar and the player. */
const view = () => ({ top: (document.querySelector('.top')?.getBoundingClientRect().bottom ?? 0) + 16, bottom: bar.getBoundingClientRect().top - 8 });
const calm = matchMedia('(prefers-reduced-motion: reduce)');

/** Moves the text only when the line being heard is off screen, and never against the reader. */
function follow() {
  if (one || !following) return;
  const by = followBy(units[at].getBoundingClientRect(), view());
  if (by) scrollBy({ top: by, behavior: calm.matches ? 'auto' : 'smooth' });
}
for (const moved of ['wheel', 'touchmove'] as const) addEventListener(moved, () => (following = false), { passive: true });

const unmark = () => document.querySelectorAll('#text .now').forEach((w) => w.classList.remove('now'));

/** What the voice is given for a line: the same length as its text from the first letter on, so positions match. */
const spoken = (u: HTMLElement) => u.textContent!.trim().replace(/\s/g, ' ');

/** Marks the word being spoken; `char` counts from the line's first letter. */
function markWord(char: number) {
  const unit = units[at];
  const words = [...unit.querySelectorAll<HTMLElement>('.w')];
  const before = document.createRange();
  before.setStart(unit, 0);
  const indent = unit.textContent!.search(/\S/);
  const starts = words.map((w) => {
    before.setEndBefore(w);
    return before.toString().length - indent;
  });
  unmark();
  words[spokenAt(starts, char)]?.classList.add('now');
}

function setPlaying(on: boolean) {
  playing = on;
  bar.classList.toggle('playing', on);
  $('play').setAttribute('aria-pressed', String(on));
  keepAwake(on);
  if (!on) unmark();
}

// ---- sound -----------------------------------------------------------------

const reports: Reports = {
  line(i) {
    show(i);
    follow();
  },
  word: markWord,
  stopped: () => setPlaying(false),
  ended() {
    heardAll = !one && at === units.length - 1;
    setPlaying(false);
  },
};
const sound = src ? new Recording(src, cues, reports) : new DeviceVoice(units.map(spoken), lang, rate, reports);

function play() {
  $('no-voice').hidden = !!src || hasVoice(lang);
  if (!$('no-voice').hidden || !units.length) return;
  const from = playFrom(at, heardAll, one);
  if (from !== at) show(from); // the same line keeps its translation
  heardAll = false;
  following = true;
  setPlaying(true);
  follow();
  sound.play(at, one);
}

/** Looking up a word must not be drowned out: the reader calls this before it speaks. */
export function pause() {
  if (!playing) return;
  sound.pause();
  setPlaying(false);
}

export const isPlaying = () => playing;

function go(i: number) {
  if (!units.length) return;
  heardAll = false;
  following = true;
  show(i);
  sound.choose(at);
  // In sentence mode, moving to a line reads it.
  if (playing || one) play();
  else follow();
}

function setSpeed(x: number) {
  $('speed').textContent = `${x}×`;
  sound.setSpeed(x);
}

let speed = 1;
try {
  speed = savedSpeed(localStorage.getItem(SPEED_KEY));
} catch {} // private mode: normal speed
setSpeed(speed);

// ---- controls --------------------------------------------------------------

$('play').addEventListener('click', () => (playing ? pause() : play()));
$('prev').addEventListener('click', () => go(at - 1));
$('next').addEventListener('click', () => go(at + 1));
$('speed').addEventListener('click', () => {
  speed = nextSpeed(speed);
  setSpeed(speed);
  try {
    localStorage.setItem(SPEED_KEY, String(speed));
  } catch {}
});
$('mode').addEventListener('click', () => {
  pause();
  one = !one;
  $('mode').setAttribute('aria-pressed', String(one));
  $('text').classList.toggle('one', one);
  $('line-box').hidden = !one;
  show(at);
});
$('line-translate').addEventListener('click', () => {
  // The reader knows how to ask for a translation; it fills #line-tr.
  bar.dispatchEvent(new CustomEvent('translate-line', { detail: units[at].textContent!.replace(/\s+/g, ' ').trim() }));
});
if (src) lockScreen(document.querySelector('.ttl h2')!.textContent!, brand.name, { play, pause, previoustrack: () => go(at - 1), nexttrack: () => go(at + 1) });
addEventListener('pagehide', pause);
// The device voice is silenced when the phone is locked or the app is left, sometimes without a word.
document.addEventListener('visibilitychange', () => {
  if (document.visibilityState === 'visible' && !src && playing && !speechSynthesis.speaking) pause();
});

if (units.length) show(0);
