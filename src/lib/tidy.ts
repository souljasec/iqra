// Cleaning up a pasted text when it is first saved (pure). Every line is a paragraph in the reader, so
// a text from a PDF or an email, broken at the width of its page, would fall apart in mid-sentence.
// Its lines are joined only when the whole text shows that this is what happened: in poems, songs,
// dialogues and lists the short lines are meant.
import { language, type Learn } from './languages.ts';
import { clean, parseParagraph } from './tokenize.ts';

const NARROWEST = 50; // characters: the lines of songs and most poems are shorter than those of a page
const LIST_ITEM = /^(?:[-–—•*·▪◦‣]|\d+[.)]\s|\p{L}\)\s)/u;
const FIRST = /^\P{L}*(\p{L})/u;

/** Spaces and characters nobody can see. French keeps the hard space before "!" and inside « ». */
export function plainSpaces(text: string): string {
  return text
    .replace(/\r\n?|[\u2028\u2029\f\v]/g, '\n')
    .replace(/[\u200B\u2060\uFEFF\u00AD]/g, '')
    .replace(/[\uFB00-\uFB06]/g, (c) => c.normalize('NFKC')) // "ﬁ" as one letter, from PDFs
    .replace(/(?<!«)[\u00A0\u202F](?![!?:;»%])/g, ' ')
    .replace(/[ \t\u2000-\u200A\u3000]+/g, ' ')
    .replace(/ ?\n ?/g, '\n')
    .replace(/\n{3,}/g, '\n\n')
    .trim();
}

/** Two lines in a row. `full`: the next word had no room on the first. `ended`: so had the sentence. */
type Pair = { full: boolean; ended: boolean; next: string };

/** Whether a sentence (as the reader splits them) or an introduction ("He said:") ends with this line. */
export function endsLine(line: string, next: string, lang: Learn): boolean {
  const first = clean(line);
  let length = 0;
  const starts = parseParagraph(`${first} ${clean(next)}`, lang).map((s) => (length += s.reduce((n, t) => n + t.w.length, 0)));
  return first.endsWith(':') || starts.includes(first.length + 1);
}

function pairOf(line: string, next: string, width: number, lang: Learn): Pair {
  const full = line.length + 1 + next.split(' ', 1)[0].length > width * 0.9; // letters differ in width
  return { full, ended: full && endsLine(line, next, lang), next }; // looked up only where it matters: it takes time
}

/** Broken off in mid-sentence. */
const goesOn = ({ full, ended, next }: Pair) => full && !ended && !LIST_ITEM.test(next);

/** Verse starts its lines with capitals, a broken line only now and then (more often in German). */
const startsSmall = ({ next }: Pair) => !/\p{Lu}/u.test(FIRST.exec(next)?.[1] ?? 'A');

/**
 * Whether the lines were broken by a page's width. Most must be full and break off in mid-sentence,
 * and some sentences must end inside a line, which lines of verse hardly ever let happen.
 */
function isWrapped(lines: string[], pairs: Pair[]): boolean {
  const cut = pairs.filter(goesOn);
  const small = cut.filter(startsSmall).length;
  const inside = lines.filter((l) => /[\p{L}\p{M}\d][.!?؟]["'”’»)]* \P{Ll}/u.test(l)).length;
  return small >= 2 && cut.length >= pairs.length / 2 && small >= pairs.length / 3 && inside >= lines.length / 5;
}

/** "beauti-" and "ful" are one word again. Where hyphens are part of words ("anak-anak") it stays. */
function join(line: string, next: string, lang: Learn): string {
  if (!/\p{L}-$/u.test(line) || !/^\p{Ll}/u.test(next)) return `${line} ${next}`;
  if (/^(?:und|oder|and|or)\b/.test(next)) return `${line} ${next}`; // "Vor- und Nachname"
  return (language(lang).hyphens && lang !== 'de' ? line : line.slice(0, -1)) + next;
}

export function tidy(body: string, lang: Learn): string {
  const text = plainSpaces(body);
  const lines = text.split('\n');
  const width = Math.max(...lines.map((l) => l.length));
  if (width < NARROWEST) return text;
  // An empty line always separates.
  const pairs = lines.slice(1).map((next, i) => (lines[i] && next ? pairOf(lines[i], next, width, lang) : null));
  if (!isWrapped(lines.filter(Boolean), pairs.filter((p) => p !== null))) return text;
  const out = [lines[0]];
  pairs.forEach((p, i) => {
    const next = lines[i + 1];
    if (p && goesOn(p)) out.push(join(out.pop()!, next, lang));
    else out.push(next);
  });
  return out.join('\n');
}
