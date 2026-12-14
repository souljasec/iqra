// The bubble above a tapped word: its level and meaning, without covering the text. "+" saves a new
// word; a tap anywhere else on it, or a swipe up, opens the panel.
import { letGo } from '../lib/gesture.ts';
import { bubbleAt } from '../lib/sheet.ts';
import { KNOWN, isLearning } from '../lib/terms.ts';
import { drag } from './drag.ts';
import { chosen, config, level, onChange, setLevel } from './terms.ts';

const $ = (id: string) => document.getElementById(id)!;
const bubble = $('bubble');
const round = $('bubble-level');
const PLUS = round.innerHTML; // server-rendered icon
let word: DOMRect | null = null;
let openPanel = () => {};

export const onOpen = (f: () => void) => (openPanel = f);

export function showBubble(at: DOMRect) {
  word = at;
  bubble.hidden = false;
  render();
  bubble.style.animation = 'none'; // start again for every word
  bubble.offsetWidth;
  bubble.style.animation = '';
}

export function hideBubble() {
  bubble.hidden = true;
}

/** "+" for a new word, else its level; a check for known ones. */
function levelMark(s = level()): string {
  if (isLearning(s)) return String(s);
  return s === KNOWN ? '✓' : '–';
}

function render() {
  if (bubble.hidden || !chosen) return;
  const isNew = level() === undefined;
  round.hidden = !chosen.savable;
  round.classList.toggle('new', isNew);
  if (isNew) round.innerHTML = PLUS;
  else round.textContent = levelMark();
  $('bubble-meaning').textContent = chosen.meaning || (chosen.state === 'asking' ? '…' : config.i18n.failed);
  place();
}

function place() {
  const top = document.querySelector('.rbar')!.getBoundingClientRect().bottom;
  const area = { left: 0, right: innerWidth, top, bottom: innerHeight };
  const { left, top: y } = bubbleAt(word!, { width: bubble.offsetWidth, height: bubble.offsetHeight }, area);
  bubble.style.left = `${left}px`;
  bubble.style.top = `${y}px`;
}

onChange(render);
round.addEventListener('click', () => (level() === undefined ? setLevel(1) : openPanel()));
$('bubble-open').addEventListener('click', () => openPanel());
drag(bubble, 'y', {
  move: (d) => (bubble.style.transform = `translateY(${d / 2}px)`),
  end(d, speed) {
    bubble.style.transform = '';
    if (letGo(d, speed, 80) === -1) openPanel();
  },
});
