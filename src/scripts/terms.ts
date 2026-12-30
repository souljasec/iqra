// The chosen word or phrase and everything known about it: its meanings, level and base word. The
// bubble and the panel both show this, and both change it through here. A change is shown at once and
// taken back if the server does not accept it.
import type { Learn } from '../lib/languages.ts';
import { googleText, googleUrl, myMemoryResult, myMemoryUrl, ownLine } from '../lib/meanings.ts';
import { addAnswer, chosenWord, newParent, nowLearning, parentChoice, savedTerm, sourceSentence, type Answer, type Chosen } from '../lib/sheet.ts';
import { LEARNING, statusClass, type Status, type Term } from '../lib/terms.ts';
import { keyOf } from '../lib/tokenize.ts';
import { xpFeedback } from './celebrate.ts';

export const config = JSON.parse(document.getElementById('sheet')!.dataset.config!) as {
  rate: number;
  textId: number;
  lang: Learn; // the text's language
  meaning: Learn; // the language of meanings
  terms: Record<string, Term>; // the user's terms in this text (+ their parents)
  lines: Record<string, string>; // an Everyday Story: its lines in the language of meanings
  i18n: Record<'failed' | 'saveFailed' | 'listenSentence' | 'textDone' | 'unlink', string>;
};

export let chosen: Chosen | null = null;
const watchers: (() => void)[] = [];
/** Runs after every change to the chosen word. */
export const onChange = (f: () => void) => watchers.push(f);
const changed = () => watchers.forEach((f) => f());

export const termOf = (term: string): Term | undefined => config.terms[term];
/** The level of the chosen word; none = new. */
export const level = () => (chosen ? termOf(chosen.term)?.s : undefined);

/** Chooses a word or phrase: its own meaning shows at once, the dictionary's follow. A new word that was tapped is saved with it, at level 1. */
export async function choose(q: string, sentence: string, acrossSentences: boolean, tapped: boolean) {
  const c = chosenWord(q, sentence, acrossSentences, termOf(keyOf(q))?.t ?? '');
  chosen = c;
  changed();
  addAnswer(c, await lookUp(q));
  if (chosen !== c) return; // another word was tapped meanwhile
  if (nowLearning(c, level(), tapped)) save();
  else changed();
}

export function unchoose() {
  chosen = null;
}

// ---- looking up ------------------------------------------------------------

// Direct lookups from the phone: used when the server's sources refuse Cloudflare's shared IPs (429).
// Each phone has its own IP, like the Lute panel had. Results are not written to the shared cache.
async function translateHere(q: string): Promise<Answer> {
  const g = await fetch(googleUrl(q, config.lang, config.meaning))
    .then(async (r) => googleText(await r.json()))
    .catch(() => ''); // blocked, offline or not JSON: try MyMemory
  if (g) return { vi: g };
  const r = await fetch(myMemoryUrl(q, config.lang, config.meaning));
  return { vi: myMemoryResult(await r.json()).main };
}

/** The server's translation, or null when it refused or failed. Not logged in: off to the login page. */
async function serverTranslation(q: string): Promise<Answer | null> {
  const r = await fetch(`/api/translate?lang=${config.lang}&q=${encodeURIComponent(q)}`).catch(() => null);
  if (r?.status === 401) location.assign('/login');
  return r?.ok ? r.json() : null;
}

/** A story's own line first. Then the server; when its sources refuse Cloudflare's IPs, straight from this phone. Null when all fail. */
export async function lookUp(q: string): Promise<Answer | null> {
  const own = ownLine(config.lines, q);
  if (own) return { vi: own };
  const j = await serverTranslation(q);
  return j?.vi ? j : translateHere(q).catch(() => null);
}

// ---- saving ----------------------------------------------------------------

type Saved = { parent: Term | null; xp?: Parameters<typeof xpFeedback>[0] };

async function post(body: { term: string; translation: string; status: Status; parent?: string; sentence?: string }): Promise<Saved | null> {
  const r = await fetch('/api/words', { method: 'POST', headers: { 'content-type': 'application/json' }, body: JSON.stringify({ ...body, lang: config.lang }) }).catch(() => null);
  return r?.ok ? r.json() : null;
}

/** Puts a term (or its absence) in place here: the list, the text's colours, the bubble and panel. */
function put(term: string, value: Term | undefined) {
  if (value) config.terms[term] = value;
  else delete config.terms[term];
  recolour(term, value?.s);
  changed();
}

/** Saves the chosen word; what is not given stays as it is. A new word starts at level 1. */
async function save({ s = level() ?? 1, p }: { s?: Status; p?: string } = {}) {
  const c = chosen;
  if (!c?.savable) return;
  const before = termOf(c.term);
  put(c.term, savedTerm(before, c.meaning, s, p));
  const r = await post({ term: c.term, translation: c.meaning, status: s, parent: p, sentence: sourceSentence(c.term, c.sentence) });
  if (!r) return takeBack(c.term, before);
  xpFeedback(r.xp);
  if (p) addParent(p, r.parent);
}

function takeBack(term: string, before: Term | undefined) {
  put(term, before);
  document.dispatchEvent(new CustomEvent('note', { detail: config.i18n.saveFailed }));
}

export const setLevel = (s: Status) => save({ s });

/** Another meaning, picked or typed. Picking one for a new word saves the word. */
export function setMeaning(text: string) {
  if (!chosen || !text || text === chosen.meaning) return;
  chosen.meaning = text;
  return save();
}

export async function remove() {
  const c = chosen;
  if (!c) return;
  const before = termOf(c.term);
  put(c.term, undefined);
  const r = await fetch(`/api/words?lang=${config.lang}&term=${encodeURIComponent(c.term)}`, { method: 'DELETE' }).catch(() => null);
  if (!r?.ok) takeBack(c.term, before);
}

// ---- base words (Lute's parent terms) ----------------------------------------
// "went" can be linked to its base word "go": the panel then shows go's meaning too.

/** Links the chosen word to a base word; null unlinks. */
export function link(base: string | null) {
  const p = chosen && parentChoice(chosen.term, base);
  if (p !== null) return save({ p });
}

function addParent(p: string, returned: Term | null) {
  const added = newParent(p, returned, config.terms);
  if (added) put(p, added);
}

/** A parent created by linking has no meaning yet: look it up once and save it with the parent. */
export async function fillParent(p: string) {
  const j = await serverTranslation(p);
  if (!j?.vi) return;
  const filled = savedTerm(termOf(p), j.vi, termOf(p)?.s ?? 1);
  put(p, filled);
  await post({ term: p, translation: j.vi, status: filled.s });
}

// ---- colours in the text ------------------------------------------------------

const COLOURS = ['st0', ...LEARNING.map((n) => `st${n}`)];

function paint(el: Element, s: number | undefined) {
  el.classList.remove(...COLOURS);
  const c = statusClass(s);
  if (c) el.classList.add(c);
}

/** Recolour every occurrence of a term in the text. */
function recolour(term: string, s: number | undefined) {
  if (term.includes(' ')) recolourPhrase(term, s);
  else recolourWord(term, s);
}

function recolourPhrase(term: string, s: number | undefined) {
  document.querySelectorAll<HTMLElement>('#text .mw').forEach((m) => m.dataset.term === term && paint(m, s));
  // A phrase saved just now has no .mw wrapper until reload: colour the selected words.
  if (chosen?.term === term) document.querySelectorAll('#text .w.sel').forEach((w) => !w.closest('.mw') && paint(w, s));
}

/** Single words outside saved phrases (a phrase keeps its own colour). */
function recolourWord(term: string, s: number | undefined) {
  document.querySelectorAll('#text .w').forEach((w) => !w.closest('.mw') && keyOf(w.textContent!) === term && paint(w, s));
}
