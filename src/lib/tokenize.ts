// Text parser, ported from Lute v3's SpaceDelimitedParser (lute/parse/space_delimited_parser.py, MIT)
// with one set of rules per language (languages.ts):
//   1. character substitutions are applied first,
//   2. each line is a paragraph,
//   3. sentence-split exceptions ("Mr.", "U.S.") are matched before ordinary words, so they stay
//      one word and don't end a sentence,
//   4. a non-word gap containing . ! ? ends the sentence, unless endOf() below knows better.
// Differences from Lute: contractions (didn't, it's) stay one word, the Vietnamese letter block is
// included so names like "Bác Hồ" are whole words, and a sentence ends after its closing quote, so
// that the next one keeps its opening quote, "¿" or dash: in the reader each has a line of its own.

import { LEARN, language, type Learn } from './languages.ts';

const SUBSTITUTIONS: [string, string][] = [
  ['´', "'"], ['`', "'"], ['’', "'"], ['‘', "'"], ['...', '…'], ['..', '‥'], ['ʼ', "'"],
];

const LETTERS = 'a-zA-ZÀ-ÖØ-öø-ȳẠ-ỹ\\u0621-\\u065F\\u0670-\\u06D3\\u0400-\\u0481\\u048A-\\u052F'; // Latin, then Arabic, then Cyrillic

/** The pattern of a word in this language. */
function wordPattern(lang: Learn): RegExp {
  const { abbreviations, closing, hyphens } = language(lang);
  // Single initials go last: regex alternatives are tried in order and "[A-Z]." would otherwise
  // take the "U." of "U.S.".
  const exceptions = [...abbreviations, ...closing, '[A-ZÀ-ÖØ-ÞĞİŞĐЁІЇЄҐА-Я].'].map((e) => e.replace(/\./g, '\\.')).join('|');
  const joiner = hyphens ? "['-]" : "'";
  // Exceptions must not be glued to a preceding letter ("Items." is not "Ms.").
  return new RegExp(`(?<![${LETTERS}])(?:${exceptions})|[${LETTERS}]+(?:${joiner}[${LETTERS}]+)*`, 'gu');
}
const PATTERNS = Object.fromEntries(LEARN.map((l) => [l, wordPattern(l)])) as Record<Learn, RegExp>;

// The end of a sentence inside a gap: its marks, closing quotes and brackets, "[1]" (Wikipedia), an
// emoji, and the space after it. A quote right after the full stop closes; French has « Oui. ».
const END = /[.!?؟۔][.!?؟۔…‥]*(?<closed>(?:["'”“’‘»«)\]]|\s»(?=[\s,]))*)(?:\[\d+\])*(?:\s*\p{Extended_Pictographic}\uFE0F?)*(?:\s+|$)/gu;
const LOWER = /^\p{Ll}/u;
/** Clearly a new sentence, even with no space before it ("the end.The next"; not "example.com"). */
const GLUED = /^(?:\p{Lu}\p{Ll}|\p{Lo})/u;

/** What is around a gap: the word before it, and the text from the word after it on. */
type Around = { before: string; next: string; lang: Learn };

/** «Where?» — she asked, "Where?" she asked, "Where?" Tom asked, — Where? — she asked: the sentence goes on. */
const saidBy = (closed: string, opener: string, { next, lang }: Around) =>
  /^[—–-]\s*$/.test(opener) ? !!closed || LOWER.test(next) : !!closed && !opener && (LOWER.test(next) || !!language(lang).said?.test(next));

/** "5. gün", "am 3. Mai": the full stop belongs to the number. */
const isOrdinal = (upTo: string, opener: string, { next, lang }: Around) =>
  /\d\.\s+$/.test(upTo) && !opener && (LOWER.test(next) || !!language(lang).ordinals?.test(next));

/** "at 6 a.m. Then": the full stop of these abbreviations can also be the sentence's. */
function endsAbbreviated(gap: string, { before, next, lang }: Around): number {
  if (!language(lang).closing.some((c) => c.replace('\\s?', '') === before.replace(/\s/g, ''))) return -1;
  const space = /^["'”“’»«)\]]*\s+/.exec(gap);
  return space && /^\p{Lu}/u.test(next) ? space[0].length : -1;
}

/** Where in a gap between two words the sentence ends (the next one starts there), or -1. */
function endOf(gap: string, around: Around): number {
  for (const m of gap.matchAll(END)) {
    const end = m.index + m[0].length;
    const opener = gap.slice(end);
    const glued = !/\s$/.test(m[0]);
    if (glued && !GLUED.test(around.next)) continue;
    if (saidBy(m.groups!.closed, opener, around) || isOrdinal(gap.slice(0, end), opener, around)) continue;
    return end;
  }
  return endsAbbreviated(gap, around);
}

// Arabic vowel marks and the stretching line: the same word with or without them.
const MARKS = '[\\u0640\\u064B-\\u065F\\u0670]';
const ALL_MARKS = new RegExp(MARKS, 'g');

/** How a word is saved and compared: lowercased, without Arabic vowel marks. */
// Turkish İ lowercases to two characters otherwise.
export const keyOf = (s: string) => s.replace(/İ/g, 'i').toLowerCase().replace(ALL_MARKS, '');

export type Token = { w: string; word: boolean };
export type Sentence = Token[];
export type Paragraph = Sentence[];

/** NFC first: pasted text can spell an accented letter as a letter plus loose accents, which would split words. */
export function clean(text: string): string {
  let t = text.normalize('NFC').replace(/\r\n?/g, '\n');
  for (const [from, to] of SUBSTITUTIONS) t = t.split(from).join(to);
  return t;
}

export function parseParagraph(text: string, lang: Learn): Paragraph {
  const sentences: Paragraph = [];
  let cur: Sentence = [];
  let before = '';
  const add = (w: string) => w && cur.push({ w, word: false });
  const gap = (s: string, next: string) => {
    // Without a word there is no sentence yet: the "1. " of a list belongs to what follows. After
    // the last word everything belongs to the last sentence.
    const end = before && next ? endOf(s, { before, next, lang }) : -1;
    if (end < 0) return add(s);
    add(s.slice(0, end));
    sentences.push(cur);
    cur = [];
    add(s.slice(end));
  };
  let pos = 0;
  for (const m of text.matchAll(PATTERNS[lang])) {
    gap(text.slice(pos, m.index), text.slice(m.index));
    cur.push({ w: m[0], word: true });
    before = m[0];
    pos = m.index + m[0].length;
  }
  gap(text.slice(pos), '');
  if (cur.length) sentences.push(cur);
  return sentences;
}

export function parse(body: string, lang: Learn): Paragraph[] {
  return clean(body)
    .split('\n')
    .map((line) => line.trim())
    .filter(Boolean)
    .map((line) => parseParagraph(line, lang));
}

/** Lowercased word list of a text (for term lookups and "mark rest as known"). */
export const wordsOf = (paras: Paragraph[]) => paras.flat(2).filter((t) => t.word).map((t) => keyOf(t.w));

/** The text of a run of tokens as a saved term: lowercased, whitespace collapsed. */
export const termOf = (tokens: Token[]) => keyOf(tokens.map((t) => t.w).join('').replace(/\s+/g, ' ').trim());

/**
 * Find saved multi-word terms in a sentence, longest first from the left (Lute matches multiword
 * terms the same way). Returns [startIndex, endIndex] token ranges, word to word inclusive.
 */
export function findPhrases(sentence: Sentence, phrases: Set<string>, maxWords = 8): [number, number][] {
  if (!phrases.size) return [];
  const wordIdx = sentence.flatMap((t, i) => (t.word ? [i] : []));
  const found: [number, number][] = [];
  for (let a = 0; a < wordIdx.length; a++) {
    for (let b = Math.min(wordIdx.length - 1, a + maxWords - 1); b > a; b--) {
      const from = wordIdx[a], to = wordIdx[b];
      if (phrases.has(termOf(sentence.slice(from, to + 1)))) {
        found.push([from, to]);
        a = b; // no overlapping phrases
        break;
      }
    }
  }
  return found;
}

/**
 * A sentence split around the first whole-word match of `term` (any capitals), for the
 * fill-the-gap game: [before, the word as written, after]. Null if it isn't there as a whole word.
 */
export function gapSplit(sentence: string, term: string): [string, string, string] | null {
  const esc = [...term]
    .map((c) => c.replace(/[.*+?^${}()|[\]\\]/g, '\\$&') + (/[\u0621-\u06D3]/.test(c) ? `${MARKS}*` : ''))
    .join('');
  const m = new RegExp(`(?<![\\p{L}\\p{N}])${esc}(?![\\p{L}\\p{N}])`, 'iu').exec(sentence);
  return m ? [sentence.slice(0, m.index), m[0], sentence.slice(m.index + m[0].length)] : null;
}
