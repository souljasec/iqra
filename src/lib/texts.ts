import { env } from 'cloudflare:workers';
import { meaningLang, type Learn } from './languages.ts';
import { STORIES, storyNumber } from './stories.ts';
import { chunks, meaningSql, missingParents, statusSql, toTerm, type Term, type TermRow } from './terms.ts';

const S = statusSql();

export type TextRow = { id: number; title: string; body: string; owner_id: number | null; visibility: string; category: string; level: number; lang: Learn; audio: string; cues: string; words: string };

/**
 * The one visibility rule. A user may read a text if it is for everyone, linked to one of
 * their classes, or their own. Admins read every school text but not students' private ones.
 * Every text query goes through this.
 */
const VISIBLE = `(
  (?1 = 'admin' AND t.visibility != 'private')
  OR t.visibility = 'all'
  OR t.owner_id = ?2
  OR (t.visibility = 'classes' AND EXISTS (
    SELECT 1 FROM text_classes tc JOIN class_members cm ON cm.class_id = tc.class_id
    WHERE tc.text_id = t.id AND cm.user_id = ?2))
)`;

const MY_CLASSES = 'FROM class_members cm JOIN classes c ON c.id = cm.class_id WHERE cm.user_id = ?2 AND c.lang = ?3';

/**
 * Library filter by class categories (not a lock: direct links still open). A text for
 * everyone shows unless every class the student is in limits categories and none allows it.
 * Only classes in the language being learned (?3) count.
 * No subquery mentions `t`, so SQLite runs each once per query, not once per text (~4× fewer rows read).
 */
const ALLOWED = `(
  ?1 = 'admin' OR t.visibility != 'all' OR t.owner_id IS NOT NULL
  OR NOT EXISTS (SELECT 1 ${MY_CLASSES})
  OR EXISTS (SELECT 1 ${MY_CLASSES}
    AND NOT EXISTS (SELECT 1 FROM class_categories cc WHERE cc.class_id = cm.class_id))
  OR t.category IN (SELECT cc.category FROM class_categories cc WHERE cc.class_id IN (SELECT cm.class_id ${MY_CLASSES}))
)`;

/** The library: texts in the language the user is learning. */
export async function listTexts(user: User) {
  const { results } = await env.DB.prepare(
    `SELECT t.id, t.title, t.owner_id, t.visibility, t.category, t.level, length(t.body) AS chars, p.opened_at, p.finished_at
     FROM texts t LEFT JOIN progress p ON p.text_id = t.id AND p.user_id = ?2
     WHERE t.lang = ?3 AND ${VISIBLE} AND ${ALLOWED} ORDER BY t.id DESC`,
  )
    .bind(user.role, user.id, user.learning)
    .all<{ id: number; title: string; owner_id: number | null; visibility: string; category: string; level: number; chars: number; opened_at: number | null; finished_at: number | null }>();
  return results;
}

export async function getText(user: User, id: number) {
  return env.DB.prepare(`SELECT t.* FROM texts t WHERE t.id = ?3 AND ${VISIBLE}`)
    .bind(user.role, user.id, id)
    .first<TextRow>();
}

/** The same Everyday Story in another language, or null. */
export async function sameStory(text: TextRow, lang: Learn) {
  const n = storyNumber(text.title, text.category);
  if (!n) return null;
  return env.DB.prepare('SELECT title, body, category, lang FROM texts WHERE lang = ? AND category = ? AND owner_id IS NULL AND title LIKE ? LIMIT 1')
    .bind(lang, STORIES, `${n}. %`)
    .first<Pick<TextRow, 'title' | 'body' | 'category' | 'lang'>>();
}

export async function markOpened(user: User, textId: number) {
  // opened_at = last opened, so the library's "continue" card shows the text read most recently.
  await env.DB.prepare('INSERT INTO progress (user_id, text_id) VALUES (?, ?) ON CONFLICT (user_id, text_id) DO UPDATE SET opened_at = unixepoch()')
    .bind(user.id, textId)
    .run();
}

/** True the first time a text earns its finishing XP for this user (then never again). */
export async function firstReward(user: User, textId: number) {
  const r = await env.DB.prepare(
    `INSERT INTO progress (user_id, text_id, rewarded) VALUES (?1, ?2, 1)
     ON CONFLICT (user_id, text_id) DO UPDATE SET rewarded = 1 WHERE progress.rewarded = 0`,
  )
    .bind(user.id, textId)
    .run();
  return (r.meta.changes ?? 0) > 0;
}

export async function getProgress(user: User, textId: number) {
  return env.DB.prepare('SELECT finished_at FROM progress WHERE user_id = ? AND text_id = ?')
    .bind(user.id, textId)
    .first<{ finished_at: number | null }>();
}

const selectTerms = (target: Learn) =>
  `SELECT term, ${meaningSql(target)} AS translation, status, parent FROM words WHERE user_id = ? AND lang = ?`;
const byTerms = (userId: number, lang: Learn, target: Learn, terms: string[]) =>
  env.DB.prepare(`${selectTerms(target)} AND term IN (${terms.map(() => '?').join(',')})`).bind(userId, lang, ...terms);

/**
 * The user's terms relevant to a text in `lang`: every single word that occurs in it, plus all their
 * multi-word terms (matched against the text by findPhrases), plus the parents those link to.
 */
export async function termsFor(user: User, lang: Learn, words: string[]) {
  const out: Record<string, Term> = {};
  const add = ({ results }: { results: TermRow[] }) => results.forEach((r) => (out[r.term] = toTerm(r)));
  const target = meaningLang(lang, user.meaning);
  const lookups = chunks([...new Set(words)]).map((c) => byTerms(user.id, lang, target, c));
  (await env.DB.batch<TermRow>([...lookups, env.DB.prepare(`${selectTerms(target)} AND term LIKE '% %'`).bind(user.id, lang)])).forEach(add);
  // Parents of these terms ("go" for "went"), so the sheet can show their meaning.
  const parents = missingParents(out);
  if (parents.length) add(await byTerms(user.id, lang, target, parents).all<TermRow>());
  return out;
}

/** Counts for the stats header, in the language being learned: known, learning, and learning terms due for review. */
export async function termCounts(user: User) {
  return (await env.DB.prepare(
    `SELECT sum(${S.known}) AS known, sum(${S.learning}) AS learning,
       sum(${S.learning} AND due_at <= unixepoch()) AS due
     FROM words WHERE user_id = ? AND lang = ?`,
  )
    .bind(user.id, user.learning)
    .first<{ known: number | null; learning: number | null; due: number | null }>())!;
}
