// Choosing a speech voice from the ones this device has (pure; scripts/voice.ts reads the device).

import { language, type Learn } from './languages.ts';

type Voice = Pick<SpeechSynthesisVoice, 'name' | 'lang' | 'localService' | 'default' | 'voiceURI'>;

// Apple's novelty voices: fun, but useless for learning pronunciation.
const NOVELTY = new Set(['Albert', 'Bad News', 'Bahh', 'Bells', 'Boing', 'Bubbles', 'Cellos', 'Good News', 'Jester', 'Organ', 'Superstar', 'Trinoids', 'Whisper', 'Wobble', 'Zarvox']);

const first = (a: boolean, b: boolean) => Number(b) - Number(a);

/** The voices that speak this language: its preferred region first (US for English), offline before online. */
export function voicesFor<V extends Voice>(all: V[], lang: Learn): V[] {
  const { voiceCodes, speech } = language(lang);
  const speaks = (v: V) => voiceCodes.some((code) => v.lang.toLowerCase().startsWith(code));
  return all
    .filter((v) => speaks(v) && !NOVELTY.has(v.name))
    .sort((a, b) => first(a.lang === speech, b.lang === speech) || first(a.localService, b.localService) || a.name.localeCompare(b.name));
}

/** Tried in order; the first that finds a voice wins. `home` are the voices of the preferred region. */
const CHOICES: (<V extends Voice>(vs: V[], home: V[], uri: string, names: string[]) => V | undefined)[] = [
  (vs, _, uri) => (uri ? vs.find((v) => v.voiceURI === uri) : undefined), // the student's choice, if this device still has it
  (_, home, __, names) => names.map((n) => home.find((v) => v.name.startsWith(n))).find(Boolean), // the app's default
  (_, home) => home.find((v) => v.default), // the phone's own default (Android: Settings → Text-to-speech)
  (_, home) => home.find((v) => v.localService), // an offline voice (they report word boundaries)
  (vs) => vs[0],
];

/** The voice to speak with, from voicesFor's list and the saved choice ('' = automatic). */
export function chooseVoice<V extends Voice>(vs: V[], uri: string, lang: Learn): V | undefined {
  const { speech, voices } = language(lang);
  const home = vs.filter((v) => v.lang === speech);
  for (const choose of CHOICES) {
    const v = choose(vs, home, uri, voices);
    if (v) return v;
  }
  return undefined;
}

/** Whether the device can read a language aloud. Some report their voices late: none at all yet is not a no. */
export const canSpeak = (hasSpeech: boolean, allVoices: number, forLanguage: number) => hasSpeech && (forLanguage > 0 || allVoices === 0);
