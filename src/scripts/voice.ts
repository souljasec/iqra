// Device voices. Speech is synthesised by the phone/laptop itself, so the available voices differ
// per device; the student's choice per language is kept in this device's localStorage, not on the server.

import { brand } from '../brand/brand';
import { language, type Learn } from '../lib/languages.ts';
import { canSpeak, chooseVoice, voicesFor } from '../lib/voices.ts';

// English keeps the key it had before there were other languages, so saved choices stay.
const key = (lang: Learn) => `${brand.storagePrefix}.voice${lang === 'en' ? '' : `.${lang}`}`;

export function savedVoiceURI(lang: Learn): string {
  try {
    return localStorage.getItem(key(lang)) ?? '';
  } catch {
    return ''; // private mode / blocked storage: fall back to automatic
  }
}

export function saveVoiceURI(lang: Learn, uri: string) {
  try {
    if (uri) localStorage.setItem(key(lang), uri);
    else localStorage.removeItem(key(lang));
  } catch {}
}

/** This device's voices for a language, preferred region first, offline before online. */
export const deviceVoices = (lang: Learn): SpeechSynthesisVoice[] => voicesFor(window.speechSynthesis?.getVoices() ?? [], lang);

/** Whether this device can read the language aloud. */
export const hasVoice = (lang: Learn) =>
  canSpeak('speechSynthesis' in window, window.speechSynthesis?.getVoices().length ?? 0, deviceVoices(lang).length);

/** Something to speak, or null when the device has no voice for the language: silence is better than the wrong sounds. */
export function utterance(text: string, lang: Learn, rate: number): SpeechSynthesisUtterance | null {
  if (!text || !hasVoice(lang)) return null;
  const u = new SpeechSynthesisUtterance(text);
  // The chosen voice if this device still has it, else the app's default, else the device's best.
  const v = chooseVoice(deviceVoices(lang), savedVoiceURI(lang), lang);
  if (v) u.voice = v;
  u.lang = language(lang).speech;
  u.rate = rate;
  return u;
}

/** Speaks, replacing what is being spoken. `setup` may add event handlers before it starts. */
export function speak(text: string, lang: Learn, rate: number, setup?: (u: SpeechSynthesisUtterance) => void) {
  const u = utterance(text, lang, rate);
  if (!u) return;
  setup?.(u);
  speechSynthesis.cancel();
  speechSynthesis.speak(u);
}

/** Voices load asynchronously on some browsers (iOS, Chrome). */
export function onVoices(cb: () => void) {
  cb();
  window.speechSynthesis?.addEventListener?.('voiceschanged', cb);
}
