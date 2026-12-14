// The library page (pure): which row a text stands in, and what the search and the filters leave.

type Listed = { owner_id: number | null; visibility: string; category: string; level: number };
type Opened = { opened_at: number | null; finished_at: number | null };

/** Rows that are not a topic; the page gives them a name in the user's language. */
export const MINE = '__mine';
export const CLASS = '__class';
export const OTHER = '__other';

/** The row of a text: the user's own, set by a class, a topic, or (a text without a topic) the rest. */
export function shelfOf(text: Listed, userId: number): string {
  if (text.owner_id === userId) return MINE;
  if (text.visibility === 'classes') return CLASS;
  return text.category || OTHER;
}

const RANK: Record<string, number> = { [MINE]: 0, [CLASS]: 1, [OTHER]: 3 };
const rank = (key: string) => (Object.hasOwn(RANK, key) ? RANK[key] : 2);
/** A topic's average level; texts without one count as hard. */
const hardness = (texts: Listed[]) => texts.reduce((sum, x) => sum + (x.level || 4), 0) / texts.length;

/** All rows: own texts, class texts, then the topics with the easiest first. Texts keep their order. */
export function shelves<T extends Listed>(texts: T[], userId: number): { key: string; texts: T[] }[] {
  const byKey = new Map<string, T[]>();
  for (const x of texts) {
    const key = shelfOf(x, userId);
    byKey.set(key, [...(byKey.get(key) ?? []), x]);
  }
  return [...byKey]
    .map(([key, list]) => ({ key, texts: list }))
    .sort((a, b) => rank(a.key) - rank(b.key) || hardness(a.texts) - hardness(b.texts) || a.key.localeCompare(b.key));
}

/** "Continue reading": the text opened last that isn't finished. */
export function unfinished<T extends Opened>(texts: T[]): T | undefined {
  return texts.filter((x) => x.opened_at && !x.finished_at).sort((a, b) => b.opened_at! - a.opened_at!)[0];
}

/** Reading time: about 120 words a minute for learners. */
export const minutes = (chars: number) => Math.max(1, Math.round(chars / 5 / 120));

/** Text as the search sees it: only letters and digits, no capitals, no accents, so "tet" finds "Tết". */
export const fold = (s: string) =>
  s.normalize('NFD').replace(/\p{M}/gu, '').toLowerCase().replace(/đ/g, 'd').replace(/[^\p{L}\p{N}]+/gu, ' ').trim();

export type Pick = { topic: string; level: string; find: string };
export type Card = { topic: string; level: string; words: string };

/** Does a text stay? `words` is its folded title and topic; every typed word must be in there. */
export function stays(card: Card, pick: Pick): boolean {
  if (pick.topic && card.topic !== pick.topic) return false;
  if (pick.level && card.level !== pick.level) return false;
  return fold(pick.find).split(' ').every((w) => card.words.includes(w));
}

/** Rows to swipe, or one list from top to bottom: after "All", a topic or a search. */
export const isList = (pick: Pick) => !!pick.topic || !!pick.find.trim();

/**
 * A list is one step deeper than the rows, so the phone's back swipe returns to them: opening one
 * adds a step, closing it goes back over that step (when there is one).
 */
export function step(was: boolean, now: boolean, stepped: boolean): 'in' | 'out' | 'none' {
  if (now === was) return 'none';
  if (now) return 'in';
  return stepped ? 'out' : 'none';
}

/** The library opens as it was left only after a text, a reload or the browser's own back button. */
export const comesBack = (fromText: boolean, navigation = '') => fromText || navigation === 'reload' || navigation === 'back_forward';
