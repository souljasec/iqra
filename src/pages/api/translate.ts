import type { APIRoute } from 'astro';
import { env } from 'cloudflare:workers';
import { locale } from '../../brand/locale.ts';
import { json } from '../../lib/http.ts';
import { meaningLang, type Learn } from '../../lib/languages.ts';
import { googleText, googleUrl, myMemoryResult, myMemoryUrl, translationAnswer, translationQuery, type TranslationQuery } from '../../lib/meanings.ts';

// GET ?lang=&q=: from the text's language into the student's meanings language.
// Same sources as the Lute panel (lute-custom/custom/vi.html): Google first, MyMemory for fallback
// and alternative meanings. Words and short phrases are cached for everyone; sentences are not
// (they may come from students' private texts).

async function google(query: TranslationQuery, to: Learn): Promise<string> {
  const r = await fetch(googleUrl(query.q, query.lang, to));
  if (!r.ok) throw new Error(`google ${r.status}`);
  return googleText(await r.json());
}

async function mymemory(query: TranslationQuery, to: Learn): Promise<{ main: string; alts: string[] }> {
  const r = await fetch(myMemoryUrl(query.q, query.lang, to));
  if (!r.ok) throw new Error(`mymemory ${r.status}`);
  return myMemoryResult(await r.json());
}

/** Both services at once; a failed one is logged and counts as no answer. */
async function ask(query: TranslationQuery, to: Learn) {
  const [g, m] = await Promise.allSettled([google(query, to), mymemory(query, to)]);
  for (const r of [g, m]) if (r.status === 'rejected') console.error('translate source failed:', String(r.reason));
  return [g.status === 'fulfilled' ? g.value : undefined, m.status === 'fulfilled' ? m.value : undefined] as const;
}

/** A remembered meaning. English words looked up before 2.0 are in translation_cache, in this copy's default language. */
const cached = (query: TranslationQuery, to: Learn) =>
  query.cacheable
    ? env.DB.prepare(
        `SELECT meaning, alts FROM meanings WHERE lang = ?1 AND target = ?2 AND term = ?3
         UNION ALL SELECT vi, alts FROM translation_cache WHERE term = ?3 AND ?1 = 'en' AND ?2 = ?4 LIMIT 1`,
      ).bind(query.lang, to, query.key, locale.translateTo).first<{ meaning: string; alts: string }>()
    : null;

const remember = async (query: TranslationQuery, to: Learn, meaning: string, alts: string[]) => {
  if (query.cacheable) {
    await env.DB.prepare('INSERT OR REPLACE INTO meanings (lang, target, term, meaning, alts) VALUES (?, ?, ?, ?, ?)')
      .bind(query.lang, to, query.key, meaning, JSON.stringify(alts)).run();
  }
};

// Logged-out requests never get here: the middleware answers 401 for every /api/ route.
// The answer's `vi` is the meaning in any language: the name is older than the other languages.
export const GET: APIRoute = async ({ url, locals }) => {
  const query = translationQuery(url.searchParams);
  if (!query) return json({ error: 'empty' }, 400);
  const to = meaningLang(query.lang, locals.user!.meaning);
  const hit = await cached(query, to);
  if (hit) return json({ vi: hit.meaning, alts: JSON.parse(hit.alts), cached: true });
  const answer = translationAnswer(query, ...(await ask(query, to)));
  if (!answer.vi) return json({ error: 'unavailable' }, 502);
  await remember(query, to, answer.vi, answer.alts);
  return json(answer);
};
