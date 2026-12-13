// Word levels (Lute's statuses) and phrase size: the one place these numbers live.
// Pure, so the reader script, pages, API and tests share it. Terms are defined in GLOSSARY.md.

import { keyOf } from './tokenize.ts';
import { locale } from '../brand/locale.ts';
import { requestLang, type Learn } from './languages.ts';

export const LEARNING = [1, 2, 3, 4, 5] as const; // 1 = just met … 5 = almost known
export const IGNORED = 98; // names and the like: never coloured, never reviewed, no XP
export const KNOWN = 99;
export type Learning = (typeof LEARNING)[number];
export type Status = Learning | typeof IGNORED | typeof KNOWN;

/** Longest new phrase, in words. Longer selections are sentences: they translate but aren't saved. */
export const MAX_PHRASE = 5;

export const isLearning = (s: unknown): s is Learning => LEARNING.includes(s as Learning);
export const isStatus = (s: unknown): s is Status => isLearning(s) || s === IGNORED || s === KNOWN;

/** Reader colour class: a word with no status is new (blue), learning levels are coloured, known and ignored are plain. */
export const statusClass = (s: number | undefined) => (s === undefined ? 'st0' : isLearning(s) ? `st${s}` : '');

/** SQL conditions on a words.status column. */
export const statusSql = (col = 'status') => ({
  learning: `${col} BETWEEN ${LEARNING[0]} AND ${LEARNING.at(-1)}`,
  known: `${col} = ${KNOWN}`,
  notIgnored: `${col} != ${IGNORED}`,
});

/** Text on one line: whitespace collapsed and trimmed, at most `max` characters. */
const oneLine = (s: unknown, max: number) => String(s ?? '').normalize('NFC').replace(/\s+/g, ' ').trim().slice(0, max);

/** A saved term's text: lowercased, whitespace collapsed, at most 200 characters. */
export const cleanTerm = (s: unknown) => keyOf(oneLine(s, Infinity)).slice(0, 200);

/** What POST /api/words may set. parent: null leaves the link as is, '' unlinks. */
export type TermInput = { lang: Learn; term: string; translation: string; status: Status; parent: string | null; sentence: string };

/** The term body as values to save, or null when the term is empty, the language or status unknown or the term its own parent. */
export function parseTermInput(input: unknown): TermInput | null {
  const b = (input && typeof input === 'object' ? input : {}) as Record<string, unknown>;
  const lang = requestLang(b.lang);
  const term = cleanTerm(b.term);
  const status = Number(b.status ?? 1);
  const parent = b.parent === undefined ? null : cleanTerm(b.parent);
  if (!lang || !term || !isStatus(status) || parent === term) return null;
  return {
    lang,
    term,
    translation: String(b.translation ?? '').trim().slice(0, 500), // may keep line breaks
    status,
    parent,
    sentence: oneLine(b.sentence, 300),
  };
}

/** More words than a new phrase may have (sentences translate but aren't saved). */
export const isTooLong = (term: string) => term.split(' ').length > MAX_PHRASE;

/** New-word XP: only the first save of a term, and never for ignoring it. */
export const paysNewWordXp = (existed: boolean, status: Status) => !existed && status !== IGNORED;

/** A saved term as the reader gets it: translation, status, and parent when linked. */
export type Term = { t: string; s: Status; p?: string };
export type TermRow = { term: string; translation: string; status: Status; parent: string };
export const toTerm = (r: TermRow): Term => (r.parent ? { t: r.translation, s: r.status, p: r.parent } : { t: r.translation, s: r.status });

/** D1 caps bound parameters per query, so long lists are looked up in chunks of this size. */
export const LOOKUP_CHUNK = 90;
export const chunks = <T>(list: T[], size = LOOKUP_CHUNK): T[][] =>
  Array.from({ length: Math.ceil(list.length / size) }, (_, i) => list.slice(i * size, (i + 1) * size));

/** Parents the terms link to but don't include yet ("go" for "went"), at most one lookup's worth. */
export const missingParents = (terms: Record<string, Term>) =>
  [...new Set(Object.values(terms).flatMap((x) => (x.p && !terms[x.p] ? [x.p] : [])))].slice(0, LOOKUP_CHUNK);

/**
 * SQL for a saved word's meaning as a student with meanings in `target` sees it: their own saved one
 * if it is in that language ('' = saved before this was recorded, in this copy's default), else a
 * remembered lookup, else ''. `target` must be a checked language code: it goes into the SQL.
 */
export const meaningSql = (target: Learn, words = 'words') =>
  `CASE WHEN ${words}.translation <> '' AND coalesce(nullif(${words}.meaning_lang, ''), '${locale.translateTo}') = '${target}' THEN ${words}.translation
   ELSE coalesce((SELECT meaning FROM meanings m WHERE m.lang = ${words}.lang AND m.target = '${target}' AND m.term = ${words}.term), '') END`;
