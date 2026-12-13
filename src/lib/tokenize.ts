// Text parser, ported from Lute v3's SpaceDelimitedParser (lute/parse/space_delimited_parser.py, MIT)
// with one set of rules per language (languages.ts):
//   1. character substitutions are applied first,
//   2. each line is a paragraph,
//   3. sentence-split exceptions ("Mr.", "U.S.") are matched before ordinary words, so they stay
//      one word and don't end a sentence,
//   4. a non-word gap containing . ! ? ends the sentence.
// Differences from Lute: contractions (didn't, it's) stay one word, and the Vietnamese letter
// block is included so names like "Bác Hồ" are whole words.

import { LEARN, language, type Learn } from './languages.ts';

const SUBSTITUTIONS: [string, string][] = [
  ['´', "'"], ['`', "'"], ['’', "'"], ['‘', "'"], ['...', '…'], ['..', '‥'], ['ʼ', "'"],
];

const LETTERS = 'a-zA-ZÀ-ÖØ-öø-ȳẠ-ỹ\\u0621-\\u065F\\u0670-\\u06D3\\u0400-\\u0481\\u048A-\\u052F'; // Latin, then Arabic, then Cyrillic

/** The pattern of a word in this language. */
function wordPattern(lang: Learn): RegExp {
  const { abbreviations, hyphens } = language(lang);
  // Single initials go last: regex alternatives are tried in order and "[A-Z]." would otherwise
  // take the "U." of "U.S.".
  const exceptions = [...abbreviations, '[A-Z].'].map((e) => e.replace(/\./g, '\\.')).join('|');
  const joiner = hyphens ? "['-]" : "'";
  // Exceptions must not be glued to a preceding letter ("Items." is not "Ms.").
  return new RegExp(`(?<![${LETTERS}])(?:${exceptions})|[${LETTERS}]+(?:${joiner}[${LETTERS}]+)*`, 'gu');
}
const PATTERNS = Object.fromEntries(LEARN.map((l) => [l, wordPattern(l)])) as Record<Learn, RegExp>;
const SENTENCE_END = /[.!?؟]/;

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
  const gap = (s: string) => {
    if (!s) return;
    cur.push({ w: s, word: false });
    if (SENTENCE_END.test(s)) {
      sentences.push(cur);
      cur = [];
    }
  };
  let pos = 0;
  for (const m of text.matchAll(PATTERNS[lang])) {
    gap(text.slice(pos, m.index));
    cur.push({ w: m[0], word: true });
    pos = m.index + m[0].length;
  }
  gap(text.slice(pos));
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
