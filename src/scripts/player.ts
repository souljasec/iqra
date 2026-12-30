// The player under a text, and sentence mode (one line at a time). A text with a recording plays
// it, line by line as timed; one without is read by the device's voice, sentence by sentence.
import { brand } from '../brand/brand';
import { letGo, swipeStep } from '../lib/gesture.ts';
import { glideAt, nextSpeed, playFrom, savedSpeed } from '../lib/player.ts';
import { spokenAt } from '../lib/sheet.ts';
import type { Learn } from '../lib/languages.ts';
import { keepAwake, lockScreen } from './device.ts';
import { drag } from './drag.ts';
import { calm, here, layOut, reveal, sentences, setPlace } from './pages.ts';
import { DeviceVoice, Recording, type Reports, type Sound } from './sound.ts';
import { recall, remember } from './store.ts';
import { hasVoice } from './voice.ts';

const $ = (id: string) => document.getElementById(id)!;
const bar = $('player');
const reader = $('reader');
const seek = $('seek') as HTMLInputElement;
const { lang, rate, audio: src, cues, words: times } = JSON.parse(bar.dataset.config!) as { lang: Learn; rate: number; audio: string; cues: number[]; words: number[][] };
// A recording is timed by the body's lines, which are the paragraphs on screen.
export const units = [...document.querySelectorAll<HTMLElement>(src ? '#text p' : '#text .s')];
let at = 0;
let begun = false; // until something is played, the player is wherever the reader is
let playing = false;
let one = false; // sentence mode
let heardAll = false;
let following = true; // until the reader moves the text themselves
let sliding = false; // a finger is on the slider, or it is gliding back: the sound moves neither it nor the text

// ---- what is shown ---------------------------------------------------------

function show(i: number) {
  at = Math.max(0, Math.min(units.length - 1, i));
  units.forEach((u, n) => u.classList.toggle('current', n === at));
  // A sentence is inside a paragraph: hide the paragraphs without the current one too.
  document.querySelectorAll('#text p').forEach((p) => p.classList.toggle('has-current', p === units[at] || p.contains(units[at])));
  $('line').textContent = `${at + 1} / ${units.length}`;
  $('line-tr').textContent = '';
  $('line-translate').hidden = false;
  unmark();
  if (!src) showSeek(at / Math.max(1, units.length - 1));
  if (one) setPlace(sentences.findIndex((s) => units[at].contains(s)));
}

function showSeek(part: number) {
  seek.value = String(part);
  seek.style.setProperty('--at', String(part));
}

/** The line the reader is looking at. */
const lineHere = () => Math.max(0, units.findIndex((u) => u.contains(sentences[here()])));

/** The line to play: the player's own, or where the reader is until something has been played. */
const lineNow = () => (begun ? at : lineHere());

/** Turns the page (or scrolls) only when what is being heard is off screen, and never against the reader. */
function follow(el: Element | undefined) {
  if (el && !one && following) reveal(el);
}
for (const moved of ['wheel', 'touchmove'] as const) addEventListener(moved, () => (following = false), { passive: true });
$('where').addEventListener('input', () => (following = false));

const unmark = () => document.querySelectorAll('#text .now').forEach((w) => w.classList.remove('now'));

/** What the voice is given for a line: the same length as its text from the first letter on, so positions match. */
const spoken = (u: HTMLElement) => u.textContent!.trim().replace(/\s/g, ' ');

/** Marks the word being spoken; `char` counts from the line's first letter, -1 marks none. */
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
  const word = words[spokenAt(starts, char)];
  word?.classList.add('now');
  follow(word);
}

function setPlaying(on: boolean) {
  playing = on;
  bar.classList.toggle('playing', on);
  $('play').setAttribute('aria-label', (on ? $('play').dataset.pause : $('play').dataset.play)!);
  keepAwake(on);
  if (!on) unmark();
}

function goTo(i: number) {
  show(i);
  follow(units[i]);
}

// ---- sound -----------------------------------------------------------------

const reports: Reports = {
  line(i) {
    if (!sliding) goTo(i);
  },
  word(char) {
    if (!sliding) markWord(char);
  },
  progress(whole, line) {
    if (sliding) return;
    showSeek(whole);
    // A long line can run onto the next page: go with the word that is probably being said.
    // With word times, markWord goes with the real one.
    if (times[at]?.length) return;
    const words = units[at].querySelectorAll('.w');
    follow(words[Math.floor(line * (words.length - 1))]);
  },
  stopped: () => setPlaying(false),
  ended() {
    heardAll = !one && at === units.length - 1;
    setPlaying(false);
  },
};
const sound: Sound = src ? new Recording(src, cues, times, reports) : new DeviceVoice(units.map(spoken), lang, rate, reports);

/** A short message above the player. */
export function note(text: string) {
  $('note').textContent = text;
  $('note').hidden = !text;
}

/** Says so when this device has no voice for the language. */
function canPlay() {
  const silent = !src && !hasVoice(lang);
  note(silent ? $('note').dataset.noVoice! : '');
  return units.length > 0 && !silent;
}

/** The player has a place of its own from now on, and the text follows it. */
function start() {
  begun = following = true;
  heardAll = false;
  reader.classList.add('heard');
}

function play() {
  if (!canPlay()) return;
  const from = playFrom(lineNow(), heardAll, one);
  if (from !== at) show(from); // the same line keeps its translation
  start();
  setPlaying(true);
  follow(units[at]);
  sound.play(at, one);
}

/** Looking up a word must not be drowned out: the reader calls this before it speaks. */
export function pause() {
  if (!playing) return;
  sound.pause();
  setPlaying(false);
}

export const isPlaying = () => playing;
export const isOneLine = () => one;

/** From the start of line `i`, also when it is the one being heard. */
export function playAt(i: number) {
  if (!canPlay()) return;
  show(i);
  start();
  sound.choose(i);
  play();
}

/** The words on screen go away: a chosen one is let go. */
const leave = () => reader.dispatchEvent(new Event('leave'));

/** To the next line (1) or the one before (-1). */
function go(step: number) {
  if (!units.length) return;
  if (one) leave();
  show(lineNow() + step);
  start();
  sound.choose(at);
  if (sound.startOf) showSeek(sound.startOf(at));
  // In sentence mode, moving to a line reads it.
  if (playing || one) play();
  else follow(units[at]);
}

function setSpeed(x: number) {
  $('speed').textContent = `${x}×`;
  sound.setSpeed(x);
}

let speed = savedSpeed(recall('speed'));
setSpeed(speed);

// ---- controls --------------------------------------------------------------

$('play').addEventListener('click', () => (playing ? pause() : play()));
$('prev').addEventListener('click', () => go(-1));
$('next').addEventListener('click', () => go(1));
$('speed').addEventListener('click', () => {
  speed = nextSpeed(speed);
  setSpeed(speed);
  remember('speed', speed);
});

// The slider: the text goes along with the finger, the sound waits. Letting go lands on the start of
// the sentence, and the sound goes there once.
seek.disabled = !sound.lineAt;
let held = false;
let glide = 0; // the frame asked for while gliding back
seek.addEventListener('input', () => {
  cancelAnimationFrame(glide);
  if (one && !held) leave();
  held = sliding = true;
  start();
  seek.style.setProperty('--at', seek.value);
  const i = sound.lineAt!(Number(seek.value)) ?? at;
  if (i !== at) goTo(i);
});

function land() {
  if (!held) return;
  held = false;
  sound.choose(at);
  glideTo(sound.startOf!(at));
}
// Not every browser sends "change" when the finger ends where it began.
for (const done of ['change', 'pointerup', 'touchend'] as const) seek.addEventListener(done, land);

function glideTo(to: number) {
  const from = Number(seek.value);
  const began = performance.now();
  const step = () => {
    const part = calm.matches ? 1 : Math.min(1, (performance.now() - began) / 180);
    showSeek(glideAt(from, to, part));
    sliding = part < 1;
    if (sliding) glide = requestAnimationFrame(step);
  };
  step();
}

// A key's small step would always land back on the same sentence, so keys go sentence by sentence.
const KEYS: Record<string, number> = { ArrowRight: 1, ArrowUp: 1, ArrowLeft: -1, ArrowDown: -1 };
seek.addEventListener('keydown', (e) => {
  if (!KEYS[e.key]) return;
  e.preventDefault();
  go(KEYS[e.key]);
});
$('mode').addEventListener('click', () => {
  pause();
  leave();
  one = !one;
  $('mode').setAttribute('aria-pressed', String(one));
  reader.classList.toggle('one', one);
  show(lineNow());
  begun = true;
  layOut(); // back in the text: at this line
});

// Sentence mode: the line follows the finger, and the next one comes in from the other side.
const flow = $('flow');
const rtl = $('pages').dir === 'rtl';
drag($('pages'), 'x', {
  may: (e) => one && e.pointerType !== 'mouse' && !$('text').classList.contains('holding'),
  move(d) {
    flow.style.transform = `translateX(${d}px)`;
    flow.style.opacity = String(1 - Math.min(0.8, Math.abs(d) / innerWidth));
  },
  end(d, speed) {
    const way = letGo(d, speed, innerWidth, 0.25);
    const step = swipeStep(way, rtl);
    const possible = step && at + step >= 0 && at + step < units.length;
    flow.style.transform = flow.style.opacity = '';
    if (possible) go(step); // at once: phones let sound start only during the touch
    slideIn(possible ? -way * innerWidth * 0.5 : d, possible ? 0 : 1);
  },
});

const slideIn = (from: number, opacity: number) =>
  calm.matches || flow.animate([{ transform: `translateX(${from}px)`, opacity }, { transform: 'none', opacity: 1 }], { duration: 240, easing: 'cubic-bezier(0.2, 0.8, 0.2, 1)' });

/** The text of sentence mode's line; '' in the text. */
export const oneLine = () => (one ? units[at].textContent!.replace(/\s+/g, ' ').trim() : '');

/** The reader knows how to ask for a translation; it takes the button's place. */
export const translateLine = () => bar.dispatchEvent(new CustomEvent('translate-line', { detail: oneLine() }));
$('line-translate').addEventListener('click', translateLine);
if (src) lockScreen(document.querySelector('.ttl h1')!.textContent!, brand.name, { play, pause, previoustrack: () => go(-1), nexttrack: () => go(1) });
addEventListener('pagehide', pause);
// The device voice is silenced when the phone is locked or the app is left, sometimes without a word.
document.addEventListener('visibilitychange', () => {
  if (document.visibilityState === 'visible' && !src && playing && !speechSynthesis.speaking) pause();
});

if (units.length) show(lineHere());
