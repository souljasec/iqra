// Turning a text into pages, and remembering where the reader stopped (pure; scripts/pages.ts
// measures and moves). Offsets count from the side the language starts on, so right-to-left
// languages need nothing special here.

export type View = 'pages' | 'scroll';

/** How a text is shown: pages on phones unless the reader chose scrolling; computers always scroll. */
export const viewFor = (computer: boolean, saved: string | null): View => (computer || saved === 'scroll' ? 'scroll' : 'pages');

/** The page something `offset` px from the start of the first page is on. Half a pixel belongs to the next. */
export const pageAt = (offset: number, width: number) => (width > 0 ? Math.max(0, Math.floor((offset + 0.5) / width)) : 0);

/**
 * The sentence that stands for a page: the first one starting there, else (one long sentence fills
 * the page, or it is the finishing page) the last one before it. `pages` has each sentence's page.
 */
export function sentenceOn(pages: number[], page: number): number {
  const first = pages.indexOf(page);
  return first >= 0 ? first : Math.max(0, pages.filter((p) => p < page).length - 1);
}

/** Where the reader stopped. Before 2.2 it was how far down the text they had scrolled, 0 to 1. */
export const savePlace = (sentence: number) => `s${sentence}`;

/** The sentence to open a text at, from what was saved; none, damaged or beyond the text = the start. */
export function openAt(raw: string | null, sentences: number): number {
  const place = /^s(\d+)$/.exec(raw ?? '');
  const n = place ? Number(place[1]) : Math.round(Number(raw) * (sentences - 1));
  return n > 0 && n < sentences ? n : 0;
}
