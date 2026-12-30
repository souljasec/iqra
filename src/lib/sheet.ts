// The reader panel's rules for saving a term (pure; the reader script does the requests and the DOM).
import { isTooLong, type Status, type Term } from './terms.ts';
import { keyOf } from './tokenize.ts';

/** The sentence a term was saved from, kept for its flashcard; none when the term is the whole sentence. */
export const sourceSentence = (term: string, sentence: string) => (term === keyOf(sentence) ? '' : sentence);

/**
 * The panel's copy of a term after saving it: the meaning shown, else the one it had. `parent`
 * undefined keeps the link it had (the server does too), '' unlinks.
 */
export function savedTerm(prev: Term | undefined, shown: string, s: Status, parent = prev?.p): Term {
  return { t: shown || prev?.t || '', s, ...(parent ? { p: parent } : {}) };
}

/** A chosen or typed base word, '' to unlink, or null when it would link a term to itself. */
export function parentChoice(term: string, input: string | null): string | null {
  const p = keyOf(input?.trim() ?? '');
  return p === term ? null : p;
}

/** The base word to add to the panel after linking: only one the server returned and the panel lacks. */
export const newParent = (p: string, returned: Term | null, terms: Record<string, Term>) =>
  p && returned && !(p in terms) ? returned : null;

export type WordPart = { text: string; start: number; word: boolean };

/** Text as words and the spaces between them, with each part's character position (for speech highlighting). */
export function wordParts(text: string): WordPart[] {
  let start = 0;
  return text.split(/(\s+)/).filter(Boolean).map((part) => {
    const p = { text: part, start, word: !!part.trim() };
    start += part.length;
    return p;
  });
}

/** Index of the word being spoken: the last one starting at or before `charIndex`, or -1. `starts` ascend. */
export const spokenAt = (starts: number[], charIndex: number) => starts.filter((s) => s <= charIndex).length - 1; // not findLastIndex: older phones

/**
 * How far to scroll so the selection (top to bottom) shows between the header and `limit`, the
 * lowest line the panel leaves visible; 0 when it already does. Never pushes its top under the header.
 */
export function scrollFor(top: number, bottom: number, header: number, limit: number): number {
  if (bottom > limit) return Math.min(bottom - limit, top - header - 16);
  return top < header + 8 ? top - header - 16 : 0;
}

/** The word or phrase the student chose, with what is known about it so far. */
export type Chosen = {
  q: string; // as written in the text
  term: string; // as saved
  sentence: string; // the one it stands in
  savable: boolean; // not a sentence, nor parts of two
  meaning: string; // the one shown, saved along with a level
  found: string[]; // all there are to pick from
  state: 'asking' | 'done';
};

/** A fresh choice. `own` is the meaning saved with it ('' = none): it shows at once, the dictionary only adds to it. */
export const chosenWord = (q: string, sentence: string, acrossSentences: boolean, own: string): Chosen => ({
  q, sentence, term: keyOf(q), savable: !acrossSentences && !isTooLong(q), meaning: own, found: own ? [own] : [], state: 'asking',
});

/** A dictionary's answer; null = it could not be asked. */
export type Answer = { vi?: string; alts?: string[] };

/** Adds the dictionary's answer. A meaning that is already there, also one typed meanwhile, stays. */
export function addAnswer(c: Chosen, answer: Answer | null) {
  c.state = 'done';
  if (!answer?.vi) return;
  c.found.push(answer.vi, ...(answer.alts ?? []));
  c.meaning ||= answer.vi;
}

/** Whether a tapped word is now being learned: it was new and its meaning has been seen. A dragged-over phrase is not: it is only being read. */
export const nowLearning = (c: Chosen, level: Status | undefined, tapped: boolean) => tapped && c.savable && level === undefined && !!c.meaning;

type Box = { left: number; right: number; top: number; bottom: number };

/**
 * Where the bubble goes: centred above the word, kept `gap` px inside the screen; below the word
 * when the top bar leaves no room. `area` is the part of the screen between the bars.
 */
export function bubbleAt(word: Box, size: { width: number; height: number }, area: Box, gap = 10): { left: number; top: number } {
  const middle = (word.left + word.right) / 2 - size.width / 2;
  const left = Math.max(area.left + gap, Math.min(middle, area.right - size.width - gap));
  const above = word.top - size.height - 6;
  return { left, top: above >= area.top ? above : word.bottom + 6 };
}

/** Up to three meanings to offer below the chosen one, each once. More would push the levels off the panel. */
export function offers(found: string[], chosen: string): string[] {
  const seen = new Set(['', chosen.trim().toLowerCase()]);
  return found.filter((m) => {
    const k = m.trim().toLowerCase();
    return !seen.has(k) && seen.add(k);
  }).slice(0, 3);
}
