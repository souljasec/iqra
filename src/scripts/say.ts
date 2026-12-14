// Reading a word, phrase or example aloud, marking each word as it is spoken.
import { spokenAt, wordParts, type WordPart } from '../lib/sheet.ts';
import { pause } from './player.ts';
import { config } from './terms.ts';
import { hasVoice, speak } from './voice.ts';

/** Text as one span per word, so speech can mark the word being spoken. */
export function words(el: HTMLElement, text: string, isBold: (t: string) => boolean = () => false) {
  el.replaceChildren(...wordParts(text).map((p) => (p.word ? wordSpan(p, isBold(p.text)) : p.text)));
}

function wordSpan(p: WordPart, bold: boolean) {
  const w = document.createElement(bold ? 'b' : 'span');
  w.className = 'tw';
  w.dataset.start = String(p.start);
  w.textContent = p.text;
  return w;
}

/** Speaks `text`, shown in `el` by words(). A text being played is paused. */
export function say(text: string, el: HTMLElement) {
  const spans = [...el.querySelectorAll<HTMLElement>('.tw')];
  pause();
  unmark();
  speak(text, config.lang, config.rate, (u) => {
    u.onboundary = (e) => markSpoken(spans, e);
    u.onend = u.onerror = unmark;
  });
}

/** For the speaker buttons: says so when this device has no voice for the language. */
export function sayOrTell(text: string, el: HTMLElement) {
  if (hasVoice(config.lang)) return say(text, el);
  document.dispatchEvent(new CustomEvent('note', { detail: document.getElementById('note')!.dataset.noVoice }));
}

/** Marks the word being spoken (word boundaries only; some voices also report sentences). */
function markSpoken(spans: HTMLElement[], e: SpeechSynthesisEvent) {
  if (e.name && e.name !== 'word') return;
  unmark();
  spans[spokenAt(spans.map((x) => Number(x.dataset.start)), e.charIndex)]?.classList.add('now');
}

const unmark = () => document.querySelectorAll('.tw.now').forEach((x) => x.classList.remove('now'));
