# Plan: highlighting, shadowing and reading aloud (2.3)

Status, 2026-12-30: **A's highlighting and B are built, not released.** Written 2026-12-29 from the code at 2.2.0.

| | Built | Still open |
|---|---|---|
| Updates | security updates of the packages | `npm audit` still lists 6 (4 moderate, 2 high) in what Astro uses to optimise SVG files; no fix without going back to an old Astro. The app never gives it files from users |
| A | word times (`texts.words`), highlighting, `scripts/word_times.py` | the times themselves for each recording, checked by ear |
| B | recording and "hear both" in sentence mode, checked in Chrome on a computer | a real iPhone and a cheap Android (section 4) |
| C | model tried on a computer (section 5), test page ready | the test with 5 students on their phones |

**Goal:** students also speak, not only read and listen. A feature ships only if it does its job properly.

## 1. What is in it

| | Feature | Decision |
|---|---|---|
| A | **Better sync** of recordings with their text, and **word-by-word highlighting** | Build first |
| B | **Shadowing:** hear a sentence, repeat it, compare your own voice | Build second |
| C | **Read the sentence aloud:** the app shows which words it heard | Test first (section 5). Built only if it passes |

2.3 is complete with A and B. C joins only if it passes.

**Left out:** saying single words, on flashcards or in games. Speech recognition is weaker on them, and wrapping the word in a phrase does not fix that well enough. No pronunciation score either: the model tells which words it heard, not how well they were said.

**Maybe later:** turning a teacher's recording into a draft text with timings.

## 2. The speech model

[TinyASR](https://github.com/dkaraush/tinyasr) turns speech into text. Apache 2.0 since 2026-12-29 (GPL before: use that commit or a later one), first published November 2026. It has models for all 12 of our languages.

| Feature | Where the model runs | What students download |
|---|---|---|
| A | once, on the computer of whoever prepares the text, if it turns out to be the best tool (section 3) | nothing |
| B | not used | nothing |
| C | **on the student's phone**, in the browser | about 32 MB for English, once |

For C this means no cost per use, and the voice never leaves the phone.

## 3. A: better sync and word-by-word highlighting

### How it works today
- A text stores one time per line: when it **starts** in the recording (`texts.cues`). The reader highlights the whole line and does not know where each word is.
- The times are prepared outside the app: a speech model writes down words with times, and these are matched to the text.

### Why it can be off
| Cause | What the student notices |
|---|---|
| The first word of a line was misheard, so its start is guessed from a later word | the line lights up a little early or late |
| A whole line was not recognised, so it is spaced evenly between its neighbours | the line can be clearly wrong |
| The recording says something the text does not (title, "Questions") | the line before it stays lit too long |
| Only line starts are kept | no word can be marked |

### What we do
1. **Measure first.** Pick 10 recordings in different languages, including the weakest matches, and note by ear how far off the lines are.
2. **Reuse existing word times** where a recording already has them. No new recognition is needed for those.
3. **Compare on the same 10:** the existing times, TinyASR's, and a forced aligner (a tool that is given the text and only finds *when* each word is said). It is not known yet that TinyASR times words better. The most exact one wins.
4. **Script** in `scripts/`, run in a container: recording + text in, the start of every word and corrected line starts out. Our text stays the truth. Guessed times are **listed for checking**, not hidden.
5. **Database:** a new migration adds `texts.words` (JSON, empty by default). Texts without it work as today.
6. **Player:** a pure `wordAt()` in `src/lib/player.ts`; `Recording` in `src/scripts/sound.ts` reports the word through the existing `word()`, which already marks words for the device voice.
7. **Fix by hand** what is on the list. Where words stay uncertain, a text keeps line highlighting only: no word marked is better than the wrong one.

Done when: in the texts checked by ear, lines and words light up within about 0.2 seconds of the sound, at every speed, after a jump and in sentence mode; and every guessed time has been checked. Only texts with a recording gain from this.

## 4. B: shadowing

In sentence mode: **listen → record → hear both**, as often as wanted.

- The original stops before recording starts, so it is not recorded too.
- The recording stays in memory and is gone on leaving the sentence. It is never saved or sent.
- The microphone is asked for only on the first tap, and released after each recording.
- Refused or missing microphone: a short message, and the reader works as before.
- iPhone and Android record in different formats; use what the device offers.
- No XP at first, because nothing can check that the student spoke.

Done when: it works on a real iPhone and a cheap Android, including after a phone call and with headphones.

## 5. C: reading aloud

### The test comes first
A small page outside the app. English, 5 students, 20 sentences each, on their own phones, one of them a cheap Android. Before it, agree who takes part; for children, ask a parent. Note only the results, keep no voices.

| It passes if | |
|---|---|
| Correctly read words are accepted | at least 95 of 100 |
| Skipped or clearly wrong words are caught | at least 8 of 10 |
| The result appears | within 2 seconds |
| The page crashes or is reloaded by the phone | never |

**First try, 2026-12-30, on a computer with computer voices** (145 lines of three stories): right words accepted 98 of 100, and 99.7 when the model is given the sentence as a hint; skipped words caught 99 of 100; changed words 96 to 100 of 100; well under a second per line. Good enough to go on to the phones, but it says little about learners: accents, children, hesitation and cheap microphones were not in it. The model gives word times but no certainty per word, and cannot be told to check one sentence. The download is 36 MB, not 32.

In TinyASR's own English tests it gets about 8 to 14 words in 100 wrong. We know the sentence in advance, which should help, but accents and children may be harder. **If it fails, C is dropped**, not shipped as "beta".

### If it passes
1. The student taps the microphone in sentence mode. The first time: "Download the speech model, 32 MB?"
2. They read the sentence. Words that were heard turn green; the others can be tapped to hear them, then tried again.
3. The wording is always "I heard these words", never "wrong". A miss never costs XP. Any XP for reading aloud has a daily limit, as games do.
4. A phone that cannot run it does not show the microphone for C.

Comparing the sentence with what was heard is a pure function in `src/lib/` (capitals, punctuation, numbers, "I'm" / "I am"). English first; each other language needs its own test.

### Technical points
- **File size:** Cloudflare allows 25 MiB per static file and the English model is larger, so it is split into parts (or kept in R2). It comes from the host's own site, not from another company's.
- **Checked:** pin one TinyASR version and check the file's SHA-256 after download.
- **Storage:** `public/sw.js` deletes every cache but its own when it updates. The model needs an exception there, or IndexedDB. The browser may still delete it when space is short; then it is downloaded again, after asking.
- **Speed:** recognition runs in a Web Worker, so the page does not freeze. Start with the single-thread build; the faster one needs special security headers on the whole app.
- **Repository:** the model is not committed. A script fetches it, so a host who does not want C has nothing extra.

## 6. Where it works

| Where | A | B and C |
|---|---|---|
| Online (`https://`) | yes | yes |
| On the computer that runs it (`localhost`) | yes | yes |
| Phones on the class Wi-Fi (`http://192.168…`) | yes | **no**: browsers block the microphone without HTTPS |

There the buttons are hidden, and `docs/hosting.md` explains why. The app itself still needs a connection to open pages.

**Fonts:** none of this changes them. Latin-script languages, with Vietnamese, use the fonts shipped with the app. Russian, Ukrainian and Arabic use the phone's own. While testing on Androids, look at these too; if Arabic looks poor on one, ship an Arabic font.

## 7. Steps

| # | Step | Done when |
|---|---|---|
| 0 | Dependency security updates, released separately as 2.2.1 | `npm audit` looked at, all tests pass |
| 1 | A: measure the sync, choose the tool, word times and highlighting | section 3 |
| 2 | B: shadowing | section 4 |
| 3 | C: test page and test on phones | pass or fail is written down here |
| 4 | C in the reader, only after a pass | section 5 |
| 5 | Guide, privacy page, `THREATS.md` (microphone), third-party notices, hosting, screenshots | they match the app |
| 6 | Release 2.3.0 | checks in `CLAUDE.md` pass, and the release is approved |

Step 3 does not depend on 1 and 2 and can be done at any time.

## 8. To decide when we start

1. Which language's recordings are fixed first?
2. Who are the 5 testers, and who has a cheap Android?
3. If C passes: how much XP, and what daily limit?
