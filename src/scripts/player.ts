// The player under a text, and sentence mode (one line at a time). A text with a recording plays
// it, line by line as timed; one without is read by the device's voice, sentence by sentence.
import { speak } from './voice.ts';
import { lineAt, lineEnd } from '../lib/player.ts';
import type { Learn } from '../lib/languages.ts';

const $ = (id: string) => document.getElementById(id)!;
const bar = $('player');
const { lang, rate, audio: src, cues } = JSON.parse(bar.dataset.config!) as { lang: Learn; rate: number; audio: string; cues: number[] };
const audio = src ? new Audio(src) : null;
// A recording is timed by the body's lines, which are the paragraphs on screen.
const units = [...document.querySelectorAll<HTMLElement>(audio ? '#text p' : '#text .s')];
const SPEEDS = [1, 0.85, 0.7];
let speed = 0;
let at = 0;
let playing = false;
let one = false; // sentence mode
let spoken = 0; // only the latest utterance may move on

function show(i: number, scroll = true) {
  at = Math.max(0, Math.min(units.length - 1, i));
  units.forEach((u, n) => u.classList.toggle('current', n === at));
  // A sentence is inside a paragraph: hide the paragraphs without the current one too.
  document.querySelectorAll('#text p').forEach((p) => p.classList.toggle('has-current', p === units[at] || p.contains(units[at])));
  $('line').textContent = `${at + 1}/${units.length}`;
  $('line-tr').textContent = '';
  if (scroll && !one) units[at]?.scrollIntoView({ block: 'center', behavior: 'smooth' });
}

function setPlaying(on: boolean) {
  playing = on;
  bar.classList.toggle('playing', on);
  $('play').setAttribute('aria-pressed', String(on));
}

function stop() {
  spoken++;
  audio?.pause();
  window.speechSynthesis?.cancel();
  setPlaying(false);
}

function read() {
  const mine = ++spoken;
  speak(units[at].textContent!.trim(), lang, rate * SPEEDS[speed], (u) => {
    u.onend = () => {
      if (mine !== spoken) return;
      if (one || at >= units.length - 1) return setPlaying(false);
      show(at + 1);
      read();
    };
  });
}

function play() {
  setPlaying(true);
  if (!audio) return read();
  if (lineAt(cues, audio.currentTime) !== at || audio.ended) audio.currentTime = cues[at] ?? 0;
  audio.playbackRate = SPEEDS[speed];
  audio.play().catch(() => setPlaying(false));
}

function go(i: number) {
  const was = playing;
  stop();
  show(i);
  if (audio) audio.currentTime = cues[at] ?? 0;
  // In sentence mode, moving to a line reads it.
  if (was || one) play();
}

audio?.addEventListener('timeupdate', () => {
  if (!playing) return;
  if (one) {
    if (audio.currentTime >= lineEnd(cues, at) - 0.15) stop();
  } else {
    const i = lineAt(cues, audio.currentTime);
    if (i !== at) show(i);
  }
});
audio?.addEventListener('ended', () => setPlaying(false));

$('play').addEventListener('click', () => (playing ? stop() : play()));
$('prev').addEventListener('click', () => go(at - 1));
$('next').addEventListener('click', () => go(at + 1));
$('speed').addEventListener('click', () => {
  speed = (speed + 1) % SPEEDS.length;
  $('speed').textContent = `${SPEEDS[speed]}×`;
  if (audio) audio.playbackRate = SPEEDS[speed];
});
$('mode').addEventListener('click', () => {
  stop();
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
// Looking up a word must not be drowned out.
$('text').addEventListener('click', stop);
addEventListener('pagehide', stop);

if (units.length) show(0, false);
