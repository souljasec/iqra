import type { APIRoute } from 'astro';
import { env } from 'cloudflare:workers';
import { parseReviewInput, review } from '../../lib/srs.ts';
import { statusSql, type Learning } from '../../lib/terms.ts';
import { XP, award } from '../../lib/xp.ts';
import { locale } from '../../brand/locale.ts';
import { meaningLang } from '../../lib/languages.ts';
import { json } from '../../lib/http.ts';

// Flashcard answer: POST {lang, term, correct}. Moves the term up a level (5 → known) or back to 1.
export const POST: APIRoute = async ({ request, locals }) => {
  const user = locals.user!;
  const { lang, term, correct, translation } = parseReviewInput(await request.json().catch(() => null));
  if (!lang) return json({ error: 'unknown language' }, 400);
  const now = Math.floor(Date.now() / 1000);
  const row = await env.DB.prepare(`SELECT status, due_at FROM words WHERE user_id = ? AND lang = ? AND term = ? AND ${statusSql().learning}`)
    .bind(user.id, lang, term)
    .first<{ status: Learning; due_at: number }>();
  if (!row) return json({ error: 'not found' }, 404);
  // Only due cards can be answered: otherwise one card could be answered forever for XP (THREATS.md X1).
  if (row.due_at > now) return json({ error: 'not due' }, 409);
  const next = review(row.status, correct, now);
  // A card revealed with a freshly looked-up meaning keeps it (only if none was saved).
  await env.DB.prepare(
    `UPDATE words SET status = ?1, due_at = ?2, translation = CASE WHEN ?3 <> '' AND (translation = '' OR coalesce(nullif(meaning_lang, ''), ?7) <> ?8) THEN ?3 ELSE translation END,
       meaning_lang = CASE WHEN ?3 <> '' AND (translation = '' OR coalesce(nullif(meaning_lang, ''), ?7) <> ?8) THEN ?8 ELSE meaning_lang END
     WHERE user_id = ?4 AND lang = ?5 AND term = ?6`,
  )
    .bind(next.status, next.due, translation, user.id, lang, term, locale.translateTo, meaningLang(lang, user.meaning))
    .run();
  const xp = await award(user, correct ? XP.reviewGood : XP.reviewAgain, 'reviews');
  return json({ ...next, xp });
};
