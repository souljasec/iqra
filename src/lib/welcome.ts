// The first-time setup of a new account: one question per screen, one tap per answer (pure).
import { LANGS, isLang, type Lang } from './i18n.ts';
import { LEARN, isLearn, meaningLang, type Learn } from './languages.ts';
import { GOALS, firstStudy, type Study } from './prefs.ts';

export const STEPS = ['app', 'learning', 'meaning', 'goal'] as const;
export type Step = (typeof STEPS)[number];
/** What one answer changes; the last one also ends the setup. */
export type Setup = Partial<Study & { ui_lang: Lang; daily_goal: number; welcomed: 1 }>;

/** The step of "/welcome" (the first) or "/welcome/<step>"; null = no such page. */
export const stepAt = (part: string | undefined): Step | null => STEPS.slice(part ? 1 : 0).find((s) => !part || s === part) ?? null;

const path = (i: number) => (i === 0 ? '/welcome' : `/welcome/${STEPS[i]}`);

/** Where a step stands: its number, the page before it (none for the first) and the page after it. */
export function place(step: Step) {
  const i = STEPS.indexOf(step);
  return { n: i + 1, back: i ? path(i - 1) : undefined, next: i + 1 < STEPS.length ? path(i + 1) : '/' };
}

/** The languages offered at a step. Meanings: the likely one first, never the language being learned. */
export function offered(step: Step, study: Study): Learn[] {
  if (step === 'app') return Object.keys(LANGS) as Lang[];
  if (step === 'learning') return LEARN;
  if (step === 'goal') return [];
  const likely = meaningLang(study.learning, study.meaning);
  return [likely, ...LEARN.filter((l) => l !== likely && l !== study.learning)];
}

const ANSWERS: Record<Step, (v: unknown, user: Study & { ui_lang: string }) => Setup | null> = {
  app: (v) => (isLang(v) ? { ui_lang: v } : null),
  // Meanings follow the app's language until the next step asks.
  learning: (v, { ui_lang }) => (isLearn(v) && isLang(ui_lang) ? firstStudy(v, ui_lang) : null),
  meaning: (v, { learning }) => (isLearn(v) && v !== learning ? { meaning: v } : null),
  goal: (v) => {
    const daily_goal = GOALS.find((g) => String(g) === v);
    return daily_goal ? { daily_goal, welcomed: 1 } : null;
  },
};

/** What to store for an answer, or null when it is not one of the choices. */
export const answer = (step: Step, value: unknown, user: Study & { ui_lang: string }): Setup | null => ANSWERS[step](value, user);

/** Until the setup is done every page leads to it, except the ones it needs and the legal ones. */
export const mustSetUp = (user: { welcomed: number } | null, path: string): boolean =>
  user?.welcomed === 0 && !/^\/(welcome|api|audio|logout|about|privacy)(\/|$)/.test(path);
