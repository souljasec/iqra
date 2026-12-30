# How it works, and how to change it

For developers. Back to the [README](../README.md).

**Stack:** Astro 7 (server output) on Cloudflare Workers, D1 (SQLite), plain TypeScript. No UI framework.

## How it works

```
Phone (installed web app)
  │ HTTPS
  ▼
Cloudflare Worker (Astro server)
  ├─ pages: login, library, reader, my words, settings, admin
  ├─ /api/translate  D1 cache → Google (unofficial) → MyMemory
  ├─ /api/words      set a word's status / remove it
  ├─ /api/progress   finished / not finished
  └─ D1 database
From the phone directly: Tatoeba (examples), device speech (voice), translation fallback
```

### Text parsing (`src/lib/tokenize.ts`)

Ported from Lute v3's `SpaceDelimitedParser` (MIT), with one set of rules per language in `src/lib/languages.ts`. For English, Lute's settings:

1. Character substitutions first: `´ ` ’ ‘` → `'`, `...` → `…`.
2. Each line is a paragraph.
3. Abbreviations (`Mr.`, `Mrs.`, `Dr.`, `U.S.`, `a.m.`, `p.m.`, `St.`, single initials like `J.` …) are matched before ordinary words, so they stay one word and don't end a sentence.
4. A gap containing `.`, `!` or `?` ends a sentence.

Differences from Lute, on purpose: `in.` and `No.` are not abbreviations ("Come in.", "No."); contractions (*didn't*, *it's*) stay one word; Vietnamese letters (`Ạ-ỹ`) count as letters so names like *Bác Hồ* are whole words; numbers are not words.

Recordings: put MP3 files in `public/recordings/` (only signed-in users can fetch them, at `/audio/...`) and set the text's `audio` (`/audio/name.mp3`) and `cues` (a JSON array: the second at which each line of the body starts). There is no upload page. To mark each word as it is heard, also set `words`: `scripts/word_times.py` makes it from the text, the cues and a speech recogniser's word list with times, and lists the words it could not match. Editing a text in the app clears `words`, so make them again then. Arabic words are saved without vowel marks. The English Everyday Stories come with recordings by an AI voice (`public/recordings/stories/en`, migration `0049`).

Other languages: Indonesian keeps hyphenated words whole (*anak-anak*); Vietnamese words of several syllables (*học sinh*) are listed in `src/lib/compounds.ts` and shown as one word. Pasted text is normalised (NFC), so accents typed as separate characters don't split words.

Saved multi-word terms are found in each sentence longest-first without overlap (`findPhrases`), like Lute's multiword matching.

### Translation

Google's dictionary endpoint and MyMemory both refuse Cloudflare's shared IP addresses (HTTP 429). So:

1. The server answers from the shared `meanings` cache when it can (words and phrases of up to 3 words), one entry per pair of languages. English meanings looked up before 2.0 are still read from `translation_cache`.
2. Otherwise it tries Google, then MyMemory, and caches the result.
3. If both refuse, **the phone asks them directly** (its own IP). Phone results are *not* written to the shared cache, so nobody can put a wrong meaning in front of everyone.

A saved word shows the student's own translation first, as in Lute.

Each student chooses the language of meanings in Settings; `translateTo` in `src/brand/locale.ts` is only the default. It is never the language of the text: then English is used, or the default for English texts (`meaningLang` in `src/lib/languages.ts`). Meanings already saved stay as they are.

### Data (D1)

`users` · `sessions` (SHA-256 of the cookie token, never the token) · `classes` · `class_members` · `texts` (visibility `all` / `classes` / `private`) · `text_classes` · `progress` · `words` (language, term, translation, status 1–5 / 98 ignored / 99 known) · `meanings` · `saved_words` and `translation_cache` (from before 2.0, kept as they were) · `password_resets`. Migrations are in `migrations/`.

**Visibility rule** (one SQL fragment in `src/lib/texts.ts`, used by every text query): a user may read a text if it is for everyone, linked to one of their classes, or their own. Admins read every school text but not students' private ones.

### Security

Full threat model, controls and the tests that check them: **[THREATS.md](../THREATS.md)**.


- Passwords: PBKDF2-SHA256, 100,000 iterations (the Workers maximum), random salt per user.
- Sessions: 32-byte random token in an `HttpOnly; Secure; SameSite=Lax` cookie, 30-day sliding expiry.
- Forged cross-site form posts are blocked (Astro origin check).
- **Login lockout per account:** 10 wrong passwords lock that account for 15 minutes; an admin password reset unlocks it. It is per account, not per IP, because a whole class shares one school Wi-Fi address. (Cloudflare's IP rate limiter is approximate and per data centre, so it is only a best-effort extra on sign-up.)
- Expired sessions are deleted when the user next logs in.
- Text from users and outside services is always rendered as text, never as HTML.

### Design

Colours, corner sizes and both themes come from the brand pack (`src/brand/tokens.css`); a unit test keeps text contrast at 4.5:1 or better. Fonts: Be Vietnam Pro (headings; Outfit has no Vietnamese tone marks) and Plus Jakarta Sans (body). Line icons are in `src/lib/icons.ts`.

- **Covers:** one drawn scene per topic in `src/lib/covers.ts`, varied by text. Topics without a scene get an open book.
- **Navigation:** tabs at the bottom on phones, a side bar from 768 px.
- **Reader:** full screen. Pages are the browser's own sideways scrolling with snap points (`src/scripts/pages.ts`); what a gesture means is decided in `src/lib/gesture.ts`.
- **Library:** every text is on the page once, in its topic's row (`src/lib/library.ts`). Search and filters only show and hide; a topic or a search turns the rows into a list with CSS.
- **Screen transitions:** the browser's own page-to-page transitions, in plain CSS. `src/lib/motion.ts` decides the direction. Browsers without them simply change the page, and nothing moves when the device asks for less motion.

## Develop

```sh
npm install
npm run db:migrate:local   # create/upgrade the local database
npm run dev                # http://localhost:4330, also on your Wi-Fi IP for phones
npm test                   # unit: passwords, tokens, parser, phrases, scheduling, dates
npm run test:e2e           # security suite against the running dev server (see THREATS.md)
npx tsc --noEmit -p .      # type check
```

Make yourself admin locally:

```sh
npx wrangler d1 execute DB --local --command "UPDATE users SET role='admin' WHERE email='you@example.com'"
```

Interface text lives in `src/lib/i18n.ts` (Vietnamese, Indonesian and English). To add an interface language, add it to `LANGS` and `INTL` and add a dictionary with the same keys (TypeScript checks that none are missing). To add a language to learn, add it to `src/lib/languages.ts` and its name (`lang.xx`) to each dictionary.

Starter texts are generated by the scripts in `scripts/` into `migrations/`.

### Releases

Versions follow [semver](https://semver.org): **patch** for fixes, **minor** for new features, **major** for changes that need action from people hosting a copy (for example a breaking config change). To release:

```sh
npm version minor          # bumps package.json, commits "1.1.0", tags v1.1.0
git push --follow-tags     # CI runs; when it passes, a GitHub release is published
```

The release notes list the commits since the previous version, so write commit subjects for readers. Self-hosters update by pulling the new tag (see [Updating safely](hosting.md#updating-safely-students-keep-everything)).

## Content

Starter texts ship as migrations, are original, and are shared under the same open spirit as the code. Add your own from the admin screen.


| Category | Texts | Level | Source |
|---|---|---|---|
| Kids | 36 (family, pets, school, food, weather; numbers 1–100, days, months, time, seasons, colours, shapes, body, clothes, house, in/on/under, opposites, fruit, transport, Tết, Mid-Autumn, hobbies) | Beginner | Original (`scripts/kids_texts.py`, `scripts/more_texts.py`, `scripts/kids_more.py`) |
| World | 15 (North Vietnam 1–7, Bác Hồ, Different Cultures, Russia 1–4, Japan, Brazil) | Elementary–intermediate | Original (`scripts/seed_texts.py`, `scripts/more_texts.py`); the old *Vietnam* category was merged into *World* |
| Art, Sport, Politics | 6 / 7 / 4 | Beginner–intermediate | Original (`scripts/more_texts.py`). Politics is neutral and international (rules, government, UN, ASEAN) |
| Travel, Daily Life, Jobs, Science, Tech, Food, People, Legends | 5 each | 2 beginner, 2 elementary, 1 intermediate | Original (`scripts/interest_texts.py`). Legends: Aesop and Vietnamese folk legends retold |
| Everyday Stories | 60 in each of the 12 languages: a short story, the same story told by someone else, then questions with answers. Built from the most common words; every language has the same story on the same line | 20 beginner, 20 elementary, 20 intermediate | Original, written and proofread with AI, not yet read by native speakers: corrections are welcome (`migrations/0023`–`0034`) |

The other starter texts use only *to be*, present simple, past simple and future simple (*will*). Facts were written from memory: check dates before relying on them.

## Known gaps / next

- Forgot-password emails: needs a domain verified with an email provider (e.g. Resend).
- Official translation API (see [Hosting](hosting.md#translation-move-to-an-official-api-to-do)).
- Not yet ported from Lute: "where else did I see this word", Anki export.
- The rest of version 2.0 ([plan](version-2/PLAN.md)), then more languages: [ROADMAP.md](../ROADMAP.md).
