// The Everyday Stories are the same in every language, line for line, so a line's translation is the
// same line in the student's language: better than a machine, and no service is asked.
import type { Learn } from './languages.ts';
import { PRINTS } from './story-prints.ts';

export const STORIES = 'Everyday Stories';

/** Story 39, line 11: "He's so loud!" is misheard as "it's cloudy". Every language has its own rhyme there. */
const WORDPLAY: Record<number, number> = { 39: 11 };

type Story = { title: string; body: string; category: string; lang: Learn };

/** 24 for "24. The Flat Tire"; 0 for anything that is not one of the stories. */
export const storyNumber = (title: string, category: string) => (category === STORIES ? Number(/^(\d+)\. /.exec(title)?.[1] ?? 0) : 0);

/** A short fingerprint of a text (FNV-1a), to notice a change; not for security. */
export function print(body: string): string {
  let h = 0x811c9dc5;
  for (let i = 0; i < body.length; i++) h = Math.imul(h ^ body.charCodeAt(i), 0x01000193);
  return (h >>> 0).toString(16).padStart(8, '0');
}

/** Whether a story still reads exactly as published. In an edited one, lines may say something else. */
export const asPublished = (s: Story) => PRINTS[s.lang][storyNumber(s.title, s.category) - 1] === print(s.body);

const lines = (body: string) => body.split('\n').map((l) => l.replace(/\s+/g, ' ').trim()).filter(Boolean);

/**
 * Each line of a story with its translation. Empty unless both are the same story, as published.
 * A line that occurs twice with two translations is left out: which one is meant depends on the place.
 * So is a play on words, which every language has in its own way.
 */
export function storyLines(from: Story, to: Story | null): Record<string, string> {
  const n = storyNumber(from.title, from.category);
  if (!to || n !== storyNumber(to.title, to.category)) return {};
  if (!asPublished(from) || !asPublished(to)) return {};
  const target = lines(to.body);
  const out = new Map<string, string>();
  const unsure = new Set<string>();
  lines(from.body).forEach((line, i) => {
    if (i + 1 === WORDPLAY[n] || (out.has(line) && out.get(line) !== target[i])) unsure.add(line);
    out.set(line, target[i]);
  });
  return Object.fromEntries([...out].filter(([line]) => !unsure.has(line)));
}
