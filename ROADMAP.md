# Roadmap

What comes next, in order. Small fixes and the items in "Known gaps" in [docs/development.md](docs/development.md) are not repeated here.

## 1. After version 2.3

2.2 brought the new reader, player, flashcards and library ([what was built](docs/version-2/READER-PLAN.md)). Still open from [docs/version-2/PLAN.md](docs/version-2/PLAN.md): word notes, a word list for a text, "% new words" on the library's cards, a statistics page, reverse flashcards, an easy-reading font, printing, and sharing to the app on Android.

2.3 brought Everyday Stories (60 stories in 12 languages, with English recordings), word-by-word highlighting, playing from any sentence, and the clean-up of pasted texts.

### Next: reading aloud

The student reads a sentence aloud and the app shows which words it heard, with a small speech model (TinyASR) on their own phone. First a test with 5 students on real phones; it is built only if it passes: [the plan](docs/version-2/SPEAKING-PLAN.md), section 5.

### Next: a voice for the other languages

Everyday Stories have recordings in English only. The other languages follow once native speakers have read them: [the plan](docs/version-2/STORIES-PLAN.md).

### Next: translations and examples that stay free

The stories already bring their own translations. Still to do: fix the example sentences outside English, and move to an official free translation service, enough for 100 active students a day: [the plan](docs/version-2/LOOKUP-PLAN.md).

## 2. More languages

A student picks the language they are learning, and texts, words, flashcards and games are kept per language. XP, the daily goal, the streak and the leaderboard are shared. To add a language: an entry in `src/lib/languages.ts` (letters, abbreviations, voices, Tatoeba code), its name (`lang.xx`) in each dictionary in `src/lib/i18n.ts`, unit tests, and its texts.

### Languages, in order

| Group | Languages | Work per language |
|---|---|---|
| **1. Almost free** | Spanish, French, German, Portuguese, Italian, Dutch, Turkish, Malay, Russian, Ukrainian | words are space-separated, left to right: add the alphabet's letters and common abbreviations, check the device voices. Good speech on all devices, many Tatoeba examples |
| **2. A little work** | Korean, Hindi | space-separated, but Korean attaches particles to words: reading works, saved words are less precise |
| **3. Right to left** | Arabic (in 2.0), then Hebrew, Persian, Urdu | `dir="rtl"` for the reader, the panel and selection, done once for Arabic; the others then cost little. Arabic: texts with diacritics are pronounced better; speech synthesis is for learning texts, not Quran recitation (it does not follow tajwid) |
| **4. No spaces** | Chinese (Mandarin), Japanese, Thai | word splitting with `Intl.Segmenter` (built into browsers and Workers); pinyin for Chinese and furigana for Japanese would help learners; word highlighting during speech may not line up exactly |

**Speech** uses the device's own voices (Web Speech API), so quality depends on the phone or computer. Arabic, Russian, Chinese and the group-1 languages are built into iPhone/iPad/Mac and Android, and into Windows with the language pack; desktop Chrome's own online voices cover most of group 1, Russian and Chinese, but not Arabic. Check each language on a real iPhone, Android phone and Windows before release; some voices need a one-time download in the device's settings.

### Texts

Only texts that are free to publish go into this repo (no copyrighted texts, see `CLAUDE.md`). A copy's own texts go in through scripts, not migrations.
