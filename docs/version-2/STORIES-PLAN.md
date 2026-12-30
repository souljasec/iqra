# Plan: Everyday Stories, and a voice for them

Status, 2026-12-30: **texts done; announcements written, not published yet; English recorded, cast 1 (Cliff + Jess) chosen, not published.** No version is released with them yet.

## 1. Done

| | |
|---|---|
| 60 stories in each of the 12 languages, line for line the same | done, migrations `0023`–`0034` |
| Every line of the 11 translations proofread against the English by a second AI pass | done |
| Unit test: 60 per language, same lines, right order | done |
| Vietnamese compound words from the stories | done |
| **Announcements:** each of the three parts now begins with a line that says what comes: what the story is about, who tells it again, the questions. All 12 languages | done, migrations `0035`–`0046`; they leave alone a story that a copy has changed |
| Corrections in stories 8, 14, 24, 37, 47 and 54, all languages; the changed English lines recorded again | done, migration `0048` |
| Voice test in English | done |
| English, all 60, in two casts to choose from (section 5), with line and word times | done; kept outside the repository (section 4) |

**Keep this structure** when a story is rewritten or added: text and recording both announce every part.

## 2. Next

| # | Step | Done when |
|---|---|---|
| 1 | Native speakers read the texts, Arabic and Vietnamese first | corrections are in a **new** migration; `0023`–`0034` are not edited, because copies may have run them |
| 2 | **Ask Deepgram about sharing the audio** (section 4) | a written answer |
| 3 | Listen to all of the English recordings (cast 1, chosen 2026-12-30) | heard on a phone |
| 4 | Decide where the files live (section 6), then add them | they play in the app, online and on the class Wi-Fi |
| 5 | Other languages, one at a time, each after its native check | checks in section 5 pass |
| 6 | Arabic: another service, or it stays with the device's voice | decided |
| 7 | Release a version | approved separately |

## 3. The service: Deepgram

Read on its own pages on 2026-12-30; check again before starting, prices and voices change.

- **Model:** Flux TTS, its newest, meant also for audio made in advance. The older Aura-2 is cheaper but covers only English, Spanish, French, German and Italian of ours.
- **Languages:** Flux has **11 of our 12**: English, Spanish, French, German, Italian, Portuguese (Brazil), Turkish, Russian, Ukrainian, Indonesian, Vietnamese (northern and southern). **Not Arabic.**
- **Turkish, Ukrainian, Indonesian and Vietnamese** are in early access: numbers must be written as words.
- **Price:** $0.045 per 1,000 characters. A new account gets $200 free credit.

| | Characters | Cost, one full run |
|---|---|---|
| English | 139,000 | about $6 |
| All 11 languages | 1,620,000 | about $73 |

Tests and corrections come on top; only changed lines are made again.

## 4. To clear up first: may others share the audio?

Deepgram's terms say it does not claim ownership of the audio. But they also:
- allow the audio to be used only within their terms, for example not to train models or build a competing product;
- require saying that the voice is artificial, and forbid passing it off as a human;
- forbid removing watermarks.

Our repository is free for any use, so the audio cannot simply be put under the same licence. Ask Deepgram whether the files may be published in an open-source project, and under which notice. **Until then no audio goes into the public repository.** The app says "AI voice" next to these recordings in any case.

## 5. How it is made

1. A script in `scripts/`, run in a container, reads the stories from the migrations.
2. **One request per line**, then the lines are joined with short pauses that we choose. So the start of every line is known exactly, and the highlighting is right without any guessing. If single lines sound disconnected in the voice test, try a paragraph at a time and find the line starts afterwards.
3. Normal speed. The player already slows it down.
4. **Voices.** One voice announces, tells part 1 and asks the questions; a second one answers. Part 2 is told by whoever tells it in the text: a man gets a man's voice.

   | Cast | Announcements, part 1, questions | Answers, and part 2 told by a woman or child | Part 2 told by a man |
   |---|---|---|---|
   | 1 | Cliff | Jess | Jordan |
   | 2 | Jordan | Sienna | Cole |
5. Results are kept by the hash of voice + text, so a corrected line costs one line, not a story.
6. A new migration fills `texts.audio` and `texts.cues`, only for stories whose text has not been changed in that copy.

**Checks:** every story has a file; every line has a start time, in order; a speech recogniser writes down each line and differences from the text are listed; loud sounds that it heard no word in are listed too (the voice sometimes adds a syllable, most often in lines that begin with a quote mark: send those without it); somebody listens to all of the English and to 5 stories in each other language.

**The API key** is never in the repository, in a file the script writes, or in its output. It is handed to that one container only, and only while the script runs.

**Word by word:** `SPEAKING-PLAN.md` section 3 can add word times later. Starting with exact lines makes that easier.

## 6. Where the files live

One story is about 3 to 4 minutes, around 1.3 MB as MP3. Estimated: English 75 MB, 11 languages about 850 MB. Cloudflare's limit is 25 MiB per file, so single stories fit.

| | Good | Bad |
|---|---|---|
| In git | simplest, works at once | every clone gets everything, forever; too big beyond English |
| **Attached to a GitHub release, fetched by a script (suggested)** | small repository; a host takes only the languages they want | one more step for hosts |

The migration with the addresses must go with the files: a copy without them would show a player that cannot play, instead of the device's voice.
