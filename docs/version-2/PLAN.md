# Plan: IQRA 2.0

Status: **2.0.0 (2026-12-13): steps 0, 1, 2 and 5 done, and from step 4 the player and sentence mode.** Left for later: step 3 (new library and language menu), the rest of step 4 (`Aa` sheet, swipes, full-screen reader), and step 6 (original texts). Screen transitions and the Arabic voice still need trying on real phones. Written 2026-12-13 against v1.5.0. Screen details and reasons are in `LingQ-deep-dive.md`.

## 1. Goal

One app where a student picks in Settings what they are learning (English, Vietnamese, Indonesian or Arabic), with a clean LingQ-like design that feels finished on a phone.

**Decided by you**

| Question | Decision |
|---|---|
| New name | **IQRA**, for the app and the repository (section 3, "New name"). |
| One app | **IQRA only.** The two school copies are left alone, on version 1.5 |
| Branding feature | **Legacy.** It stays in the code and keeps working as it does today, because it could be sold to other businesses later. No new work, design or testing for it |
| Arabic | Added as a fourth language (section 2, "Arabic") |
| Language menu | Flag plus the language's own name, never letters like `EN`. On a computer it is a small menu under the button, not a pop-up (section 3) |
| Texts | I draft about 20 original beginner texts each in Vietnamese, Indonesian and Arabic; a native speaker checks them |
| Look | One look: IQRA. The drafts still show the old logo |
| Cards | One drawn cover per topic, original artwork |

**Decided by me. Tell me if you disagree**

1. The first release is languages, design, library, reader with player, and sentence mode. Word lists, statistics and the rest follow in 2.1 and 2.2.
2. We copy LingQ's **layout and behaviour**, not its name, logo, icons, pictures, wording or texts.
3. Word colours become LingQ-like: blue = new, yellow = learning, fading from level 1 to 5, none = known. Today's learning colours go from salmon to teal, so current students will notice.
4. XP, daily goal, streak and leaderboard are shared across languages. Words, flashcards and texts are separate.
5. Arabic comes into 2.0 as its own step after the reader, for learning and for meanings. Menus in Arabic come later.
6. All four languages are always offered. No setting to limit them.

## 2. How languages work

Three settings. The first two offer all four languages; app language stays English, Vietnamese or Indonesian for now:

| Setting | Meaning | For current students |
|---|---|---|
| **I'm learning** | texts, words, flashcards, games, voice | English |
| **Meanings in** | language of translations | Vietnamese, as today |
| **App language** | menus and buttons | unchanged |

- "I'm learning" is also a chip at the top of the library (flag and ▾). Switching reloads the library and never deletes anything.
- Learning and meanings cannot be the same language. If they clash, meanings switch to English (or Vietnamese when learning English).
- Meanings already saved stay as they are when "Meanings in" changes.
- A class has one language. Its dashboard counts words in that language only.

### What each language needs

| | English | Vietnamese | Indonesian |
|---|---|---|---|
| Texts | 108 today | about 20 new | about 20 new |
| Splitting words | works | **main difficulty**, see below | keep hyphenated words whole (*anak-anak*) |
| Base word suggestions | works | not needed | off at first; linking by hand works |
| Device voice | good | iPhone and Android expected; some computers have none | same |
| Example sentences | Tatoeba | Tatoeba, fewer | Tatoeba, fewer |

**Vietnamese words often have two or more parts** (*học sinh* = student). Tapping only *sinh* gives a wrong meaning. Plan: a checked list of common compound words, starting with every one used in our texts, so a tap selects the whole word. In pasted texts, unknown compounds are selected by sweeping, as phrases are today.

### Arabic
- **Right to left:** text, word panel, progress line and sentence buttons are mirrored. The sentence swipe is mirrored too: swipe right for the next sentence.
- **Words:** Arabic joins small words to the next one (*and*, *the*, *with*), so a tapped word can be several words in one. First version: show the meaning of the whole written word, and link the base word by hand.
- **Vowel marks:** beginner texts are written with them. A word with and without marks counts as the same saved word.
- **Font:** our fonts have no Arabic letters, so one free Arabic font is added. Text is larger, with more line space.
- **Kind of Arabic:** Modern Standard Arabic. The device voice is for everyday texts, not for Quran recitation.
- **Voice:** expected on iPhone, Android and Mac; Windows may need a language pack. To be checked on real devices.

**No voice on the device:** show a short message with how to install one, and hide the play button. Reading still works.

## 3. Design

### Phone

```
 Library                        Reader
┌────────────────────────┐     ┌────────────────────────┐
│ logo      ◔ 15/20  🇺🇸 ▾│     │ ✕  ━━━━━───────  Aa  ☰*│
│ [ Search texts      ⌕ ]│     │                        │
│ Continue studying      │     │ text, large, calm,     │
│ ┌────────────────────┐ │     │ generous line spacing  │
│ │ cover              │ │     │                        │
│ │ title · level      │ │     │ ▓ current sentence ▓   │
│ │ ━━━━━━──── progress│ │     │                        │
│ └────────────────────┘ │     │ text…                  │
│ 5 words to review   ›  │     │                        │
│ Kids          See all ›│     ├────────────────────────┤
│ [card][card][card]→    │     │ ▶  4/12  0.9×   ▤ mode │
│ Travel        See all ›│     └────────────────────────┘
├────────────────────────┤       * word list: from 2.1
│ Library  Words Settings│
└────────────────────────┘
```

- **Library:** search, continue card, review card, then one sideways row per topic. "See all" opens a list with the level filter.
- **Reader:** full screen, without the tab bar. Progress line on top; play, sentence position, speed and mode at the bottom.
- **Word panel:** stays a bottom sheet. Level buttons stay visible while it scrolls. It covers the player while open.
- **Sentence mode:** one sentence near the top, large ‹ › buttons, translate, play. Play reads that sentence and stops.
- **`Aa` sheet:** text size, light/dim theme, word colour (yellow or green), font (standard or serif), and page width on computers. It replaces A− / A+.
- **Settings:** groups Learning, Reading, Account. Learning comes first.

### Language menu
| Flag | Name shown |
|---|---|
| United States | English |
| Vietnam | Tiếng Việt |
| Indonesia | Bahasa Indonesia |
| Arab League (suggestion) | العربية |

- **Button:** the flag of the current language and a small arrow, no letters.
- **Computer:** a click opens a small menu right under the button. No dimmed page, no pop-up in the middle. One click chooses and closes it; Esc or a click outside closes it.
- **Easy to understand, like the pop-up was:** the menu is about 320 px wide with the heading "I'm learning". Each row is at least 56 px high, with a large flag, the language's name, the number of texts and words being learned, and a tick on the current one.
- **Decided: menu, not pop-up, on computers.** Four languages fit at a glance, and the menu opens where the person clicked without covering the page.
- **Phone:** the same list in the sheet from the bottom, which is easier to reach with a thumb.
- Settings uses the same flags and names.
- Flags are small drawn SVG files, because Windows does not show flag emoji. The name is always next to the flag in the list, and screen readers hear the name.
- Arabic belongs to many countries, so the Arab League flag is suggested instead of one country's.
- The drafts still show `EN` and a pop-up. This plan replaces that.

### Computer
Narrow icon bar on the left instead of bottom tabs; library in 2–3 columns; reader with the word panel on the right, as today; player under the text only.

### Style
- White background, light grey surfaces, rounded cards, soft borders, normal-case buttons (today: uppercase, 4 px corners, cream).
- The brand blue is used for buttons, progress and the active tab. Dim theme redrawn to match.
- Fonts stay: both already support Vietnamese.
- 13 topic covers as small SVG files, plus one plain cover for custom topics and students' own texts. They use our colours.
- Quality bar: 44 px touch areas, text contrast at least 4.5:1, visible keyboard focus, loading and empty states, no movement when the device asks for less motion.

### Gestures and motion
Every gesture also has a button, so nothing depends on swiping.

| Where | Gesture | Result |
|---|---|---|
| Sentence mode | swipe left / right | next / previous sentence |
| Flashcards | tap, then swipe right / left | flip, then "I knew it" / "Again" |
| My words | swipe a word right | marks it known, with Undo |
| Word panel and other sheets | pull down | closes |

- **Motion:** screens slide forward and back, the cover moves from the card into the text, word colours and the progress line change smoothly, buttons react to a press. 0.15–0.4 seconds each.
- **Rules:** the left screen edge stays free for the phone's own back swipe. No movement when the device asks for less. Where the browser lacks screen transitions, pages simply change.
- **No animation package.** Plain CSS and browser features. The real app has separate pages, so screen transitions use the browser's page-to-page version; this must be tried on a real iPhone and Android phone in step 2.

### New name
| | |
|---|---|
| Brand and logo | IQRA |
| Title in browsers and app stores | IQRA: Learn Languages |
| Description | A reading app for learning languages |
| Tagline | Learn languages through reading |
| Meaning | Arabic for "read!". The app is not a religious app. The name carries the intention behind it: people everywhere can learn and benefit from languages |

**What changes**
- `src/brand/brand.ts`, `src/brand/logo.svg` and `public/brand/`: name, new logo, app icons, manifest, offline page.
- `src/lib/i18n.ts` (credit line), `src/pages/about.astro`, `README.md`, `CLAUDE.md`, `package.json`, `wrangler.jsonc`.
- A short "Why IQRA?" on the About page, in all three app languages, saying that it is for everyone.
- Last, with a separate OK: rename the GitHub repository. GitHub forwards the old address, but links in the code are updated too.

**What stays:** the Lute v3 credit and licence notices. Its code is still used, and the licence requires it.

**Good to know**
- **The name is crowded.** A quick search on 2026-12-13 found several apps called Iqra, nearly all for reading the Quran. In Indonesia and Malaysia, *Iqro* is the well-known six-book course for learning to read it. People there may expect that kind of app, and IQRA alone would be hard to find. That is why the title says "IQRA: Learn Languages".
- **Trademarks are not checked.** No web address is needed: the app is free and open source, and people host it themselves.
- **Not used:** "Learning Using Texts". It is what the name Lute stands for, so it could look like an official Lute product.

**Branding files:** `src/brand/` and `public/brand/` stay where they are. We change only our own name, logo and colours there and add no new branding options.

## 4. Work for 2.0

S = up to a day, M = a few days, L = a week or more. Rough estimates.

| # | Step | Size | Done when |
|---|---|---|---|
| 0 | **Design check.** Clickable drafts of library, reader, word panel, sentence mode and settings: phone and computer, light and dim | M | **you approve the look** |
| 1 | **Languages in the database and code** | L | all current tests pass; an English student sees no difference |
| 2 | **New name, shared style and motion:** IQRA name and logo, theme file, buttons, cards, sheets, navigation, covers, screen transitions | M | every page uses it, also login and teacher pages |
| 3 | **Library and Settings:** new home, search, topic rows, language menu with flags | M | switching language works on a phone without help |
| 4 | **Reader and flashcards:** new frame, `Aa`, player with sentence highlight, sentence mode, swipes | L | a whole text plays, and every swipe works, on a real iPhone and Android phone |
| 5 | **Arabic:** right-to-left reader and panel, words, font, voice | L | an Arabic text reads, plays and swipes correctly on a real iPhone and Android phone |
| 6 | **Texts:** 20 Vietnamese, 20 Indonesian, 20 Arabic, compound word list | M + checker's time | a native speaker has approved each text |
| 7 | **Checks and release** | M | section 6 complete |

Step 6 can run alongside steps 1–5. Languages come before the reader, because player, voice and translation all need to know the language.

### Step 1 in detail

| Table | Change |
|---|---|
| `texts`, `classes` | new `lang`, default `en` |
| `users` | new `learning` (default `en`) and `meaning` (default: Vietnamese, from `locale.ts`) |
| `words` (new) | replaces `saved_words`, with the language in the key. Same data, plus `note` for 2.1 |
| `meanings` (new) | translation cache per pair of languages. The old cache is still read for English |

- **Why a new words table:** one spelling can be a word in two languages, and the database cannot change a table's key in place. Copying keeps the rule in `docs/hosting.md`: never drop or rewrite student data. `saved_words` stays untouched as a safety copy and is removed in a later release.
- **During the update** the old version runs for a few minutes after the copy is made. Temporary database triggers pass on any words saved in that time.
- **Going back to 1.5** needs a small tested script that copies new English words back.

| Files | Change |
|---|---|
| `src/lib/languages.ts` (new, pure) | per language: letters, abbreviations, voice, Tatoeba code, hyphen and compound rules; rule for clashing languages |
| `src/lib/tokenize.ts`, `voices.ts`, `lemma.ts` | take the language as a value; normalise pasted Vietnamese accents |
| `src/pages/api/translate.ts`, `src/scripts/reader.ts` | translate between any two of the four |
| `src/lib/texts.ts`, `insights.ts`, `admin.ts`, `api/words.ts`, `api/review.ts`, `words.astro`, `review.astro`, `play/[game].astro` | every word query includes the language |
| `src/lib/i18n.ts`, `prefs.ts`, `src/brand/locale.ts` | all three app languages everywhere; texts that say "English" use the learned language's name |
| `signup.astro`, `account.astro`, `texts/edit.astro`, `admin/classes/[id].astro` | language choice; joining a class sets the student's language to the class's |

**As built**
- The app offers English, Vietnamese and Indonesian. Arabic was added in step 5.
- Inside a text, the text's own language counts, not the one in Settings.
- Joining a class switches the student to its language, also when the teacher adds them. They can switch back.
- At sign-up, meanings start in the interface language (unless that is the one being learned).
- Class category limits apply only to the library of the class's language.
- With voices on the device but none for the language, nothing is spoken. The message with install steps comes in step 4.
- `src/lib/compounds.ts` holds a starter list of Vietnamese compounds. **A native speaker must check it** (step 6).
- Going back: `scripts/back-to-1.5.sql`. A word deleted in 2.0 comes back there.

### Step 2, as built
- **Logo:** a reader, drawn as a gold dot over an open book. The letters are drawn too, so no font is needed.
- **Theme:** all colours and corner sizes are in `src/brand/tokens.css`. A unit test checks text contrast (4.5:1) in both themes.
- **Covers:** `src/lib/covers.ts`, one scene per topic. Background, crop and direction vary by text, so a big topic like Kids does not look the same everywhere.
- **Screen transitions:** `src/lib/motion.ts` decides forward, back or fade. Plain CSS does the rest.
- **Computer:** the side bar replaces the tabs from 768 px.
- Saved device settings keep the old prefix `lutelingo`, so nobody loses them. The GitHub repository is renamed to `iqra` too; the old address forwards.
- Left for later steps: new home and language menu (3); reader frame, `Aa`, pull-down and swipes (4).
- **Still to do by you:** try the screen transitions on a real iPhone and Android phone.

### Step 4 in detail
As in `LingQ-deep-dive.md`, 4.1 and 4.2: `src/lib/player.ts` (pure, tested) holds the current sentence for both the player and sentence mode; `src/scripts/player.ts` runs the speech. One change: the reader hides the tab bar, so the player sits at the very bottom.

## 5. After 2.0

| Release | Contents |
|---|---|
| **2.1** | word notes; word list for a text; learning count and "% new words" on cards; statistics page with calendar |
| **2.2** | "What do you like to read?" and daily goal after sign-up; reverse flashcards and cards per review; page mode for long texts; easy-reading font; printing; share to the app on Android |
| **Later** | menus in Arabic; more languages (`ROADMAP.md`); real recordings; browser extension |

Not planned: forum, tutor marketplace, payments, AI chat. Speaking was on this list too; since 2026-12-29 it has its own plan for later, `SPEAKING-PLAN.md`.

## 6. Checks and release

**Tests**
- Unit tests for each language: words, sentences, voice choice, compounds, clashing settings, player states.
- e2e: a word saved in one language never shows in another; private texts stay private; old accounts keep every word, level and review date.
- Migration test on an invented 1.5 database: counts before and after must match, including words saved during the update.
- `npm test`, e2e, type check and `crapper src`, as in `CLAUDE.md`. Dev, build and tests run in Docker. No new packages are planned.
- Looked at in Chrome at phone and computer width; sound checked **by you on a real iPhone and Android phone**.

**Order.** Each line needs your separate OK.
1. Work on `main`.
2. Push and release 2.0.0 upstream.
3. No site of our own to update. `docs/hosting.md` explains how to host it and how to update from 1.5.

The school copies are not updated.

Also updated: `README.md` (including the part on what teachers see, which is out of date), `ROADMAP.md`, `THREATS.md`, privacy page, screenshots.

## 7. Risks

| Risk | What we do |
|---|---|
| LingQ's own stories | IQRA has none, and none may be added. |
| School copies get old | they receive nothing from 2.0. A serious security problem would still need a fix there; I would tell you first |
| Student data lost in the update | nothing deleted, backup first, counts compared |
| Free translation service refuses requests | more languages mean more new look-ups. Meanings for our own texts could be prepared in advance. Long term: the official service in `docs/hosting.md` |
| Daily write limit of the free plan | copying words counts as writes. Matters only where a site already has many saved words |
| Weak or missing voices | message with install steps; tested per language |
| Wrong Vietnamese word splitting | checked compound list; sweeping still works |
| Too big to finish | 2.0 stops at section 4. New ideas go to 2.1 or later |

## 8. Still open

Not needed to start the design check:

1. **Hosting: settled.** No site of our own. IQRA is free and open source; people run it locally or on their own Cloudflare account.
2. **Checkers:** who reads the Vietnamese, Indonesian and Arabic texts? Needed for step 6.
3. **Languages in class:** may students in an English class switch freely? I assume yes.
4. **Covers:** built as one picture per topic with variations. More pictures for Kids can be added later.
5. **Name check:** trademarks for IQRA are still not checked.
6. **Recorded audio:** 2.0 plays texts with the device's voice; real recordings are under "Later". Moving them into 2.0 needs a place to store files, a link from text to file, and sentence times for the highlight.
7. **Arabic texts:** none yet. Only original texts, or ones free to publish, can be used.
