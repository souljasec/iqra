// The stack of flashcards in one sitting (pure; scripts/review.ts shows it). The first in `left` is
// on top. Answers are saved while the next card already shows, so a card can come back.
import type { Learning } from './terms.ts';

export type Card = { term: string; translation: string; status: Learning; parent: string; sentence: string; parent_t: string | null };

/** The number to show ("5/20") and how full the line is (0 to 1). */
export const progress = (left: number, total: number) => ({ at: Math.min(total - left + 1, total), done: total ? (total - left) / total : 1 });

/** A card whose answer was not saved: it comes next, and the one on top stays where it is. */
export const putBack = <T>(left: T[], card: T): T[] => (left.length ? [left[0], card, ...left.slice(1)] : [card]);

/**
 * Whether the server has dealt with an answer. "Not found" and "not due" count: the card was
 * answered or removed elsewhere, and asking again would change nothing.
 */
export const isSettled = (status: number) => (status >= 200 && status < 300) || status === 404 || status === 409;

/** How a card pulled `d` px of its width leans (degrees), and how clearly it is an answer (0 to 1). */
export function lean(d: number, width: number): { angle: number; sure: number } {
  const part = Math.max(-1, Math.min(1, d / width));
  return { angle: part * 12, sure: Math.min(1, Math.abs(part) / 0.3) };
}

/** The sentence cut around the term: before, the term as written, after. Null when it is not in there. */
export function around(sentence: string, term: string): [string, string, string] | null {
  const at = sentence.toLowerCase().indexOf(term);
  return at < 0 ? null : [sentence.slice(0, at), sentence.slice(at, at + term.length), sentence.slice(at + term.length)];
}

/** "→ go: đi" for a word with a base word, else ''. */
export const baseLine = (c: Pick<Card, 'parent' | 'parent_t'>) => (c.parent ? `→ ${c.parent}${c.parent_t ? `: ${c.parent_t}` : ''}` : '');
