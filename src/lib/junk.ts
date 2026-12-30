// What a new text brings along from where it was copied: subtitle times, page numbers, HTML and the
// like (pure). The rule: a thing goes only when its pattern proves that it is no part of the text.
// In doubt it stays: a leftover can be deleted by hand, a lost sentence is never noticed.
import type { Learn } from './languages.ts';
import { withoutMarkup } from './markup.ts';
import { withoutPages } from './page-marks.ts';
import { withoutTimes } from './subtitles.ts';
import { endsLine, plainSpaces, tidy } from './tidy.ts';

/** In the order in which they are named to the user. */
export const JUNK = ['times', 'pages', 'headers', 'code', 'notes', 'links'] as const;
export type Removed = Partial<Record<(typeof JUNK)[number], number>>;
export type Cleaned = { text: string; removed: Removed };

const URL_LINE = /^<?(?:https?:\/\/|www\.)[^\s<>]+>?$/i;

/** Lines that are nothing but a link, unless a sentence runs through them ("See\nhttps://…\nfor more"). */
function withoutLinks(text: string, lang: Learn): { text: string; count: number } {
  const lines = text.split('\n');
  const alone = (i: number) => {
    const [before, next] = [lines[i - 1] ?? '', lines[i + 1] ?? ''];
    const starts = !before || URL_LINE.test(before) || (!before.endsWith(':') && endsLine(before, 'Next', lang));
    return starts && !/^\p{Ll}/u.test(next);
  };
  const kept = lines.filter((l, i) => !URL_LINE.test(l) || !alone(i));
  return { text: kept.join('\n'), count: lines.length - kept.length };
}

const DIGIT = '[\\d٠-٩۰-۹]';
const SUPER = '⁰¹²³⁴⁵⁶⁷⁸⁹';
// "[1]" right after a word or its full stop, not before a letter, "(" or "=" ("list[1] = 5").
const NOTE = new RegExp(`(?<=[\\p{L}\\p{M}\\d.,;:!?…؟،"'”’»)\\]])\\[(${DIGIT}{1,3})\\](?![\\p{L}\\d(]| ?=)`, 'gu');
// "word.¹" and "words²", not "m²", "km³" or "x²".
const RAISED = new RegExp(`(?<=[.,;:!?…؟،"'”’»)]|\\p{L}{4})([${SUPER}]{1,3})(?![\\p{L}\\d${SUPER}])`, 'gu');
const valueOf = (digits: string) => [...digits].reduce((n, d) => n * 10 + (SUPER.includes(d) ? SUPER.indexOf(d) : d.charCodeAt(0) & 15), 0);

/** Verses of the Bible or the Quran: a number after every line, or after nearly every sentence. */
function areVerses(text: string, marks: RegExpMatchArray[], counting: boolean): boolean {
  if (marks.length >= 3 && marks.every((m) => /^\s*(?:\n|$)/.test(text.slice(m.index! + m[0].length, m.index! + m[0].length + 3)))) return true;
  const ends = text.match(/[.!?؟](?=\s|\[|["'”’»)]|[⁰¹²³⁴-⁹]|$)/g)?.length ?? 0;
  return counting && marks.length >= 5 && marks.length >= ends * 0.8;
}

/** Footnote numbers of one kind. `strict`: only a full series 1, 2, 3 … proves them. */
function withoutNotes(text: string, pattern: RegExp, strict: boolean): { text: string; count: number } {
  const marks = [...text.matchAll(pattern)];
  const numbers = marks.map((m) => valueOf(m[1]));
  const counting = numbers.every((n, i) => !i || n === numbers[i - 1] + 1);
  const proven = strict
    ? marks.length >= 2 && counting && numbers[0] === 1
    : marks.some((m) => /[.,;!?…؟،”’»]/.test(text[m.index - 1])) && !numbers.includes(0);
  if (!proven || areVerses(text, marks, counting)) return { text, count: 0 };
  return { text: text.replace(pattern, ''), count: marks.length };
}

/** The words a reader would read: not tags, entities, addresses or the settings of a cue. */
const wordCount = (text: string) => text.replace(/^.*-->.*$|<[^<>]*>|https?:\/\/[^\s<>]+|&#?\w{2,8};/gm, ' ').match(/[\p{L}\p{M}]+/gu)?.length ?? 0;

/** One kind of junk after the other; each notes what it removed. */
function strip(text: string, lang: Learn): Cleaned {
  const removed: Removed = {};
  const count = (kind: keyof Removed, n: number) => {
    if (n) removed[kind] = (removed[kind] ?? 0) + n;
  };
  const code = withoutMarkup(text);
  count('code', code.count);
  text = code.count ? plainSpaces(code.text) : text;
  const said = withoutTimes(text, lang);
  if (said) {
    count('times', said.count);
    return { text: said.text, removed }; // subtitles have no pages or footnotes
  }
  const paged = withoutPages(text);
  count('pages', paged.pages);
  count('headers', paged.headers);
  text = paged.text;
  for (const [pattern, strict] of [[NOTE, false], [RAISED, true]] as const) {
    const done = withoutNotes(text, pattern, strict);
    count('notes', done.count);
    text = done.text;
  }
  const links = withoutLinks(text, lang);
  count('links', links.count);
  return { text: links.text, removed };
}

/** A new text without junk, its broken lines joined. Untouched by the first if too much would go. */
export function cleanPaste(body: string, lang: Learn): Cleaned {
  const text = plainSpaces(body);
  const done = strip(text, lang);
  const left = wordCount(done.text);
  const safe = left > 0 && left >= wordCount(text) / 2;
  return safe ? { text: tidy(done.text, lang), removed: done.removed } : { text: tidy(text, lang), removed: {} };
}
