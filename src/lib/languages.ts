// The languages a student can learn, and what the app must know about each (pure).
// To add one: an entry here, its names in i18n.ts ('lang.xx'), and its texts.
import { locale } from '../brand/locale.ts';

export type Language = {
  /** The language's own name. */
  name: string;
  /** Speech language, also the region preferred among the device's voices. */
  speech: string;
  /** How device voices may write this language's code (old Androids say "in" for Indonesian). */
  voiceCodes: string[];
  /** Voices preferred when the student has not chosen one, best first. */
  voices: string[];
  /** Spoken by the voice test in Settings; English uses the brand pack's welcome. */
  sample: string;
  /** Tatoeba's language code. */
  tatoeba: string;
  /** Abbreviations that stay one word and don't end a sentence; regex, dots are literal. No
      ordinary words that also end sentences (English "no.", Russian "им."). */
  abbreviations: string[];
  /** Abbreviations that often stand last in a sentence: they end it when a capital follows. */
  closing: string[];
  /** Nouns that follow a number with a full stop ("am 3. Mai"), where nouns have capitals. */
  ordinals?: RegExp;
  /** "Tom asked" after a closing quote, in languages that put no comma or dash there. */
  said?: RegExp;
  /** Hyphenated words are one word ("anak-anak"). */
  hyphens: boolean;
  /** Written right to left. */
  rtl?: boolean;
};

const LANGUAGES = {
  en: {
    name: 'English',
    speech: 'en-US',
    voiceCodes: ['en'],
    // iPhone/Mac, Windows Edge. Android has no fixed name, so it falls through to the phone's own
    // default voice. Not "Google US English": it is online-only on desktop Chrome and does not
    // report word boundaries (no highlighting).
    voices: ['Samantha', 'Microsoft Aria', 'Microsoft Jenny'],
    sample: '',
    tatoeba: 'eng',
    // Lute's English exceptions minus "in." and "No.", which end sentences far more often than
    // they abbreviate in learner texts ("Come in.", "No.").
    abbreviations: ['Mrs.', 'Mr.', 'Dr.', 'Vds.', 'Vd.', 'U.S.', 'St.', 'pp.', 'Jr.', 'Inc.', 'Gov.', 'Rep.', 'Ms.', 'Sen.', 'Co.', 'Prof.', 'Sr.', 'Mt.', 'vs.', 'e.g.', 'i.e.'],
    closing: ['a.m.', 'p.m.', 'etc.'],
    said: /^(?:(?:the|my|his|her) )?(?:\p{L}+ ){1,2}(?:says?|said|asks?|asked|cries|cried|shouts?|shouted|repl(?:y|ies|ied)|answers?|answered|whispers?|whispered|calls|called)(?!\p{L})/iu,
    hyphens: false,
  },
  vi: {
    name: 'Tiếng Việt',
    speech: 'vi-VN',
    voiceCodes: ['vi'],
    voices: ['Linh', 'Microsoft HoaiMy'],
    sample: 'Xin chào! Chúng ta cùng đọc tiếng Việt nhé.',
    tatoeba: 'vie',
    abbreviations: ['TP.', 'Tp.', 'PGS.', 'GS.', 'ThS.', 'TS.', 'BS.'],
    closing: ['v.v.'],
    said: /^(?:\p{L}+ ){1,2}(?:hỏi|nói|đáp|kêu|hét|reo|trả lời|thì thầm)(?!\p{L})/u,
    hyphens: false,
  },
  id: {
    name: 'Bahasa Indonesia',
    speech: 'id-ID',
    voiceCodes: ['id', 'in'],
    voices: ['Damayanti', 'Microsoft Gadis'],
    sample: 'Halo! Mari kita membaca dalam bahasa Indonesia.',
    tatoeba: 'ind',
    abbreviations: ['Bpk.', 'Sdr.', 'Dr.', 'dr.', 'Drs.', 'Prof.', 'Jl.', 'Ny.', 'Tn.', 'No.'],
    closing: ['dll.', 'dsb.', 'dst.'],
    hyphens: true,
  },
  ar: {
    name: 'العربية',
    speech: 'ar-SA',
    voiceCodes: ['ar'],
    voices: ['Majed', 'Microsoft Hamed', 'Microsoft Zariyah'],
    sample: 'مَرْحَبًا! هَيَّا نَقْرَأُ بِالْعَرَبِيَّةِ.',
    tatoeba: 'ara',
    abbreviations: ['د.', 'أ.'],
    closing: [],
    hyphens: false,
    rtl: true,
  },
  es: {
    name: 'Español',
    speech: 'es-ES',
    voiceCodes: ['es'],
    voices: ['Mónica', 'Paulina', 'Microsoft Elvira', 'Microsoft Dalia'],
    sample: '¡Hola! Vamos a leer en español.',
    tatoeba: 'spa',
    abbreviations: ['Sr.', 'Sra.', 'Srta.', 'Dr.', 'Dra.', 'Ud.', 'Uds.', 'Sres.', 'Prof.', 'Sta.', 'Sto.', 'Av.', 'Avda.', 'núm.', 'p.\\s?ej.'],
    closing: ['a.\\s?m.', 'p.\\s?m.', 'etc.'],
    hyphens: false,
  },
  fr: {
    name: 'Français',
    speech: 'fr-FR',
    voiceCodes: ['fr'],
    voices: ['Thomas', 'Amélie', 'Microsoft Denise'],
    sample: 'Bonjour ! Lisons ensemble en français.',
    tatoeba: 'fra',
    abbreviations: ['M.', 'Mme.', 'Mlle.', 'Dr.', 'MM.', 'St.', 'Ste.', 'av.', 'p.\\s?ex.'],
    closing: ['etc.'],
    hyphens: true,
  },
  de: {
    name: 'Deutsch',
    speech: 'de-DE',
    voiceCodes: ['de'],
    voices: ['Anna', 'Microsoft Katja'],
    sample: 'Hallo! Lesen wir zusammen auf Deutsch.',
    tatoeba: 'deu',
    abbreviations: ['Dr.', 'Prof.', 'Hr.', 'Fr.', 'Nr.', 'bzw.', 'Frl.', 'St.', 'Str.', 'z.\\s?B.', 'd.\\s?h.', 'u.\\s?a.', 'ca.', 'evtl.', 'ggf.', 'inkl.', 'vgl.'],
    closing: ['usw.', 'etc.', 'v.\\s?Chr.'],
    ordinals: /^(?:Januar|Februar|März|April|Mai|Juni|Juli|August|September|Oktober|November|Dezember|Jahrhundert|Klasse|Stock|Etage|Platz|Tag|Geburtstag|Weltkrieg)/,
    hyphens: true,
  },
  it: {
    name: 'Italiano',
    speech: 'it-IT',
    voiceCodes: ['it'],
    voices: ['Alice', 'Microsoft Elsa'],
    sample: 'Ciao! Leggiamo insieme in italiano.',
    tatoeba: 'ita',
    abbreviations: ['Sig.ra', 'Dott.ssa', 'Prof.ssa', 'sig.ra', 'dott.ssa', 'prof.ssa', 'Sig.', 'Dott.', 'Prof.', 'sig.', 'dott.', 'prof.', 'pag.'],
    closing: ['ecc.'],
    hyphens: false,
  },
  pt: {
    name: 'Português',
    speech: 'pt-BR',
    voiceCodes: ['pt'],
    voices: ['Luciana', 'Microsoft Francisca'],
    sample: 'Olá! Vamos ler em português.',
    tatoeba: 'por',
    abbreviations: ['Sr.', 'Sra.', 'Dr.', 'Dra.', 'Srs.', 'Srta.', 'Prof.', 'Profa.', 'Sto.', 'Sta.', 'Av.', 'p.\\s?ex.'],
    closing: ['etc.'],
    hyphens: true,
  },
  tr: {
    name: 'Türkçe',
    speech: 'tr-TR',
    voiceCodes: ['tr'],
    voices: ['Yelda', 'Microsoft Emel'],
    sample: 'Merhaba! Birlikte Türkçe okuyalım.',
    tatoeba: 'tur',
    abbreviations: ['Dr.', 'Prof.', 'Doç.', 'Sn.', 'Cad.', 'Sok.', 'Mah.', 'No.', 'örn.'],
    closing: ['vb.', 'vs.'],
    hyphens: false,
  },
  ru: {
    name: 'Русский',
    speech: 'ru-RU',
    voiceCodes: ['ru'],
    voices: ['Milena', 'Microsoft Svetlana'],
    sample: 'Привет! Давайте читать по-русски.',
    tatoeba: 'rus',
    abbreviations: ['т.\\s?е.', 'т.\\s?к.', 'ул.', 'просп.', 'пл.', 'стр.', 'проф.', 'св.'],
    closing: ['т.\\s?д.', 'т.\\s?п.', 'др.', 'г.', 'гг.', 'в.', 'руб.'],
    hyphens: true,
  },
  uk: {
    name: 'Українська',
    speech: 'uk-UA',
    voiceCodes: ['uk'],
    voices: ['Lesya', 'Microsoft Polina'],
    sample: 'Привіт! Читаймо українською.',
    tatoeba: 'ukr',
    abbreviations: ['вул.', 'просп.', 'пл.', 'стор.', 'проф.', 'св.', 'м.'],
    closing: ['т.\\s?д.', 'т.\\s?п.', 'ін.', 'р.', 'рр.', 'ст.', 'грн.'],
    hyphens: true,
  },
} satisfies Record<string, Language>;

export type Learn = keyof typeof LANGUAGES;
export const LEARN = Object.keys(LANGUAGES) as Learn[];
export const language = (lang: Learn): Language => LANGUAGES[lang];
export const isLearn = (v: unknown): v is Learn => typeof v === 'string' && Object.hasOwn(LANGUAGES, v);

/** The language of an API request: English when absent (pages opened before 2.0), null when unknown. */
export const requestLang = (v: unknown): Learn | null => {
  const lang = v ?? 'en';
  return isLearn(lang) ? lang : null;
};

/** A chosen language, or the one it had. */
export const langOr = (v: unknown, current: Learn): Learn => (isLearn(v) ? v : current);

/**
 * The language meanings are shown in for words of `lang`. `chosen` is the student's setting, '' =
 * this copy's default. It is never `lang` itself: then English, or the default for English words.
 * The setting itself stays as chosen, so switching back brings the old meanings language back.
 */
export function meaningLang(lang: Learn, chosen: string): Learn {
  const want = langOr(chosen, locale.translateTo);
  if (want !== lang) return want;
  return lang === 'en' ? locale.translateTo : 'en';
}
