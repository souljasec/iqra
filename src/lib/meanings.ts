// Asking the translation services and cleaning what they return (pure, so it can be tested without them).
import { language, requestLang, type Learn } from './languages.ts';
import { keyOf } from './tokenize.ts';

/**
 * One meaning, tidied. NFC: the two services can encode the same Vietnamese accents differently.
 * MyMemory sometimes returns markup fragments like '<g id="1">'; strip tags and stray brackets.
 */
export const cleanMeaning = (s: string) =>
  s.normalize('NFC').replace(/<[^>]*>?|[^\s<>]*>/g, '').replace(/[<>]/g, '').replace(/\s+/g, ' ').trim()
    .replace(/^[-–•\s]+|[.。\s]+$/g, ''); // "- Anh đã bay." → "Anh đã bay"

/**
 * Up to 6 other meanings for a word or short phrase. Entries like "thủ đô, tiền vốn" are split so
 * the main meaning isn't repeated inside them. Each must contain a letter, and not the
 * query itself (MyMemory returns fragments like "He flew").
 */
export function otherMeanings(alts: string[], main: string, query: string): string[] {
  const seen = new Set([main.toLowerCase()]);
  return alts.flatMap((a) => a.split(/[,;/]/)).map(cleanMeaning).filter((a) => {
    const k = a.toLowerCase();
    return /\p{L}/u.test(a) && !k.includes(query) && !seen.has(k) && seen.add(k);
  }).slice(0, 6);
}

/** Words and short phrases (up to 3 words) get other meanings, examples and the shared cache; longer ones are sentences. */
export const isShortQuery = (q: string) => q.trim().split(/\s+/).length <= 3;

/** Without the marks around it: words chosen in the text come without the first quote and the last full stop. */
const bare = (s: string) => s.replace(/^[^\p{L}\p{N}]+|[^\p{L}\p{M}\p{N}]+$/gu, '');

/** Whether two pieces of text differ only in the marks around them. */
export const sameWords = (a: string, b: string) => bare(a) === bare(b);

/**
 * A story's own translation of `q` when it is one of its lines, whole. A few words alone are looked up
 * as words, and a line whose twins (same words, other marks) are translated differently is left out.
 */
export function ownLine(lines: Record<string, string>, q: string): string | undefined {
  if (Object.hasOwn(lines, q)) return lines[q];
  if (isShortQuery(q)) return undefined;
  const found = new Set(Object.keys(lines).filter((l) => sameWords(l, q)).map((l) => lines[l]));
  return found.size === 1 ? [...found][0] : undefined;
}

export type TranslationQuery = { q: string; key: string; cacheable: boolean; lang: Learn };

// The services' addresses for one query, from language `from` to `to`.
export const googleUrl = (q: string, from: Learn, to: Learn) =>
  `https://clients5.google.com/translate_a/t?client=dict-chrome-ex&sl=${from}&tl=${to}&q=${encodeURIComponent(q)}`;
export const myMemoryUrl = (q: string, from: Learn, to: Learn) =>
  `https://api.mymemory.translated.net/get?langpair=${from}|${to}&q=${encodeURIComponent(q)}`;
export const tatoebaUrl = (q: string, from: Learn, to: Learn) =>
  `https://api.tatoeba.org/unstable/sentences?lang=${language(from).tatoeba}&sort=relevance&limit=20&trans:lang=${language(to).tatoeba}&q=${encodeURIComponent(q)}`;

/** The ?q= and ?lang= of a translation request, or null when empty or in an unknown language. Words and short phrases are cached for
 * everyone; sentences are not (they may come from students' private texts). */
export function translationQuery(params: URLSearchParams): TranslationQuery | null {
  const q = (params.get('q') ?? '').normalize('NFC').trim().slice(0, 500);
  const lang = requestLang(params.get('lang'));
  if (!q || !lang) return null;
  const key = keyOf(q);
  return { q, key, cacheable: isShortQuery(key), lang };
}

/** Google's dict-chrome-ex reply: [["meaning", …]] for words, ["meaning"] for some phrases. */
export const googleText = (j: any): string => (Array.isArray(j[0]) ? j[0][0] : j[0]);

/** MyMemory's reply: the main translation and up to 5 distinct alternatives from its matches. */
export function myMemoryResult(j: any): { main: string; alts: string[] } {
  const alts = [...new Set<string>((j.matches ?? []).map((m: any) => String(m.translation).trim()))].slice(0, 5);
  return { main: j.responseData?.translatedText || '', alts };
}

/** The meaning to show: Google's when it gave one, else MyMemory's, cleaned. */
export const mainMeaning = (google: string | undefined, mymemory: string | undefined) => cleanMeaning(google || mymemory || '');

/** What the student sees. Other meanings only help for words and short phrases; for sentences they are noise. */
export function translationAnswer(query: TranslationQuery, google: string | undefined, mymemory: { main: string; alts: string[] } | undefined) {
  const vi = mainMeaning(google, mymemory?.main);
  return { vi, alts: query.cacheable ? otherMeanings(mymemory?.alts ?? [], vi, query.key) : [] };
}

/** A sentence in the learned language and its translation. */
export type Example = { text: string; tr: string };

/** Up to 3 Tatoeba sentences with a translation in `to`, skipping ones under 4 words. */
export function tatoebaExamples(data: any[] | undefined, to: Learn): Example[] {
  const code = language(to).tatoeba;
  return (data ?? [])
    .map((s) => ({ text: String(s.text), tr: (s.translations ?? []).flat().find((t: any) => t.lang === code)?.text as string | undefined }))
    .filter((x): x is Example => !!x.tr && x.text.split(/\s+/).length >= 4)
    .slice(0, 3);
}

/** Whether a word of an example sentence is one of the looked-up words (any capitals, punctuation stripped). */
export function exampleBold(q: string) {
  const qw = keyOf(q).split(/\s+/);
  return (t: string) => qw.includes(keyOf(t).replace(/[^\p{L}\p{N}']/gu, ''));
}
