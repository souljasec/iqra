// Account settings: the choices offered on /account and the one parser for that form.
import { isLang, type Lang } from './i18n.ts';
import { isLearn, meaningLang, type Learn } from './languages.ts';

export const SIZES = ['small', 'medium', 'large'] as const;
export const THEMES = ['light', 'dim'] as const;
export const RATES = { slow: 0.7, normal: 0.9 } as const; // speech speed
export const GOALS = [10, 20, 30, 50] as const; // daily XP; the users.daily_goal CHECK in migration 0010 must match
export type Size = (typeof SIZES)[number];
export type Theme = (typeof THEMES)[number];
/** What a student learns, and the language meanings are shown in ('' = this copy's default). */
export type Study = { learning: Learn; meaning: Learn | '' };
export type Prefs = Study & { ui_lang: Lang; text_size: Size; speech_rate: number; daily_goal: number; theme: Theme };

const oneOf = <T>(list: readonly T[], v: unknown): v is T => list.includes(v as T);

export const isTheme = (v: unknown): v is Theme => oneOf(THEMES, v);

/**
 * The two study languages from a form, or null when one is unknown. Fields the form doesn't have
 * stay as they are. The same language twice: meanings switch to another one.
 */
export function parseStudy(f: { get(name: string): unknown }, current: Study): Study | null {
  const learning = f.get('learning') ?? current.learning;
  const meaning = f.get('meaning');
  if (!isLearn(learning)) return null;
  if (meaning === null || meaning === undefined) return { learning, meaning: current.meaning };
  return isLearn(meaning) ? { learning, meaning: meaningLang(learning, meaning) } : null;
}

/** The settings form as values to store, or null when any field is not one of the choices. */
export function parsePrefs(f: { get(name: string): unknown }, current: Study): Prefs | null {
  const study = parseStudy(f, current);
  const ui_lang = f.get('ui_lang');
  const text_size = f.get('text_size');
  const rate = f.get('speech_rate');
  // Own keys only: a plain lookup would accept "toString" and store a function.
  const speech_rate = typeof rate === 'string' && Object.hasOwn(RATES, rate) ? RATES[rate as keyof typeof RATES] : 0;
  const daily_goal = Number(f.get('daily_goal'));
  const theme = f.get('theme');
  if (!study || !isLang(ui_lang) || !oneOf(SIZES, text_size) || !speech_rate || !oneOf(GOALS, daily_goal) || !oneOf(THEMES, theme)) return null;
  return { ...study, ui_lang, text_size, speech_rate, daily_goal, theme };
}

/** Study languages of a new account: meanings in the interface language, unless that is the one to learn. */
export const firstStudy = (learning: Learn, uiLang: Lang): Study => ({ learning, meaning: uiLang === learning ? '' : uiLang });
