# Plan: reader, player and flashcards (2.2)

Status: **choices confirmed 2026-12-14; all 6 steps built, for release 2.2.0.** Written 2026-12-14 from ten LingQ App Store screenshots and the code at 2.1.0.

**Goal:** the reader feels like a finished phone app on iPhone and Android: full screen, swipes that follow the finger, a player without gaps or jumps.

We copy layout, spacing and behaviour. Name, logo, icons, pictures and texts stay ours, and so does our blue where LingQ uses green.

## 1. What we take from each screenshot

| Screenshot | Use |
|---|---|
| 1 Reader, dark | Frame, word colours in the dim theme |
| 2 Library | Search, topic chips, sideways rows (step 5) |
| 3 Word lookup | **Main reference:** top bar, title block, word bubble, word panel |
| 5 Flashcards | Whole screen |
| 9 Language choice | Already built (welcome screens) |
| 4 AI, 7 Import, 8 Community, 10 Advert | Skipped |
| 6 Statistics | Skipped for now; only its gold goal ring is used |

**The screenshots do not show LingQ's audio player.** Ours is designed in the same style (section 4).

## 2. What is wrong today

| Problem | Cause in the code |
|---|---|
| Gap between sentences | Each sentence is sent to the device voice only after the last one ends, after a `cancel()` (`scripts/voice.ts`) |
| Page jumps while listening | Every sentence is scrolled to the centre, even if it is already visible, and while the reader is scrolling |
| Highlight is late, sentence mode runs into the next line | A recording's position is checked only on `timeupdate`, about 4 times a second |
| Slow start and seeking | The recording is sent without cache headers, and the server loads the whole file for every part requested |
| Speed change feels broken | With the device voice it applies only from the next sentence, and it is forgotten on leaving |
| Any tap on the text stops the sound | Also a tap on empty space (`scripts/player.ts`) |
| Play and pause can look like emoji | They are text characters (▶ ❚❚), not icons |
| Little room for text | Title shown twice, legend, A−/A+, player and tab bar all stay on screen |
| Panel covers half the text for every word | There is no small first step; the grip looks draggable but is not |

## 3. Reader

```
┌──────────────────────────┐
│ (⇤)  ──●────────  (Aa ◔) │  round white buttons, soft shadow
│ ┌────┐ Title             │
│ │ ▒▒ │ Topic · level     │  first page only
│ └────┘                   │
│ Text   (1  meaning  ›)   │  bubble above the tapped word
│ Miguel [se levanta] a    │
│ las seis                 │
│                          │
│ ☰     ‹   ( ▶ )   ›   1× │  player, no tab bar
└──────────────────────────┘
```

- **Top bar:** exit, position line with a draggable dot, then `Aa` and today's XP as a gold ring. The ring fills when XP is earned.
- **Full screen:** the tab bar is hidden in the reader. Legend and A−/A+ move into `Aa`.
- **Pages on phones:** swipe left or right to turn, following the finger. Built on the browser's own scrolling with snap points, so it stays smooth on both systems. The last page is "Finish".
- **Computers:** scrolling text and the panel on the right stay. They get the new top bar, player and panel style.
- **`Aa` sheet:** text size, light/dim, pages/scroll, word colour legend, Edit (if allowed).
- **Position:** remembered by sentence, so it survives a change of text size or mode. Old saved positions still work.

### Word bubble and panel
1. **Tap a word:** it is spoken, gets a thin outline in its own colour, and a white bubble shows level, meaning and `›`. A new word shows `+`; tapping that saves it at level 1.
2. **Tap the bubble or swipe it up:** the panel opens.
   - Large word on the left, round speaker button on the right, thin line below.
   - "Meanings": the current one in a grey field. Other meanings are listed below; a tap chooses one. Own text can be typed.
   - Levels in one row: ignore, 1–5, ✓. The chosen one is a yellow circle.
   - Base word as chips with `+`, in the place where LingQ has tags. Then sentence translation and examples.
3. **Pull down** closes the panel; it follows the finger. Tapping another word switches straight to it.

We keep **five levels** (LingQ has four): flashcard timing and saved words depend on them.

## 4. Player

- **Controls:** sentence mode, previous, large round blue play button, next, speed. Drawn icons, 44 px or more. A thin line on top shows progress; with a recording it can be dragged.
- **No gaps:** the next sentence is queued before the current one ends.
- **No jumps:** the text moves only when the next sentence is off screen, by turning the page. If the reader moves the text, following stops until the next play or ‹ ›.
- **Exact highlight:** recordings are checked on every screen frame while playing.
- **Looking up a word** pauses. Play continues from the same place (recording) or the start of the sentence (device voice).
- **Speed:** 0.7, 0.85, 1, 1.15; applied at once and remembered on the device.
- **Recordings:** cached on the device, shown on the lock screen with play/pause and ‹ ›.
- **Screen stays on** while playing, where the phone allows it.
- **Sentence mode:** one large sentence, translate button, swipe for next or previous. In Arabic, swipes are mirrored.
- **No voice for the language:** a short message instead of a silent button.

## 5. Flashcards

- Top: ✕, progress line, `5/20`. Grey background, one large white card.
- Card: speaker, word, meaning, sentence in italics, level row at the bottom, pencil to change the meaning.
- Tap to flip. **Swipe right = knew it, left = again.** The card tilts with the finger and springs back if let go early. Round ✕ and ✓ buttons do the same.
- The next card shows at once; the answer is saved in the background. If saving fails, the card comes back.

## 6. Gestures

| Where | Gesture | Result | Button |
|---|---|---|---|
| Reader | swipe sideways | turn page | position line |
| Reader | **hold, then drag** | select a phrase | none (as today) |
| Sentence mode | swipe sideways | next / previous | ‹ › |
| Bubble | swipe up | open panel | `›` |
| Panels | pull down | close | ✕ |
| Flashcard | swipe right / left | knew it / again | ✓ ✕ |

**This changes one habit:** sweeping sideways over words selects a phrase today. That movement now turns the page, so a phrase needs a short hold first (0.35 s). Sweeping still works in scroll mode and with a mouse. The hint text explains it.

Motion: 0.2–0.35 s, only `transform` and `opacity`, so it stays smooth on cheaper Android phones. Nothing moves if the phone asks for less motion. The left edge stays free for the phone's back swipe.

## 7. Steps

Each step is usable on its own and gets its own commit.

| # | Step | Main files |
|---|---|---|
| 1 | **Player engine:** queue, exact highlight, calm following, speed, caching, lock screen | `lib/player.ts`, `scripts/player.ts`, `scripts/voice.ts`, `pages/audio/` |
| 2 | **Reader frame:** top bar, pages, `Aa`, new player bar, sentence mode | `read/[id].astro`, `layouts/App.astro`, new `lib/pages.ts`, `scripts/pages.ts` |
| 3 | **Word bubble and panel** | `scripts/reader.ts` (split up; 659 lines today), new `lib/gesture.ts`, `scripts/drag.ts` |
| 4 | **Flashcards** | `review.astro`, new `scripts/review.ts` |
| 5 | **Library:** search, topic chips, sideways rows with "All" | `index.astro`, new `lib/library.ts`, `scripts/library.ts` |
| 6 | Guide, screenshots, release 2.2.0 | `docs/`, `README.md` |

No database change and no new packages. New wording in Vietnamese, English and Indonesian.

## 8. Checks

- Decisions (next sentence, follow or not, page of a sentence, swipe or tap, snap back or not) are pure functions with unit tests, CRAP under 10.
- `npm test`, both e2e runs and `crapper src`, in Docker.
- Chrome at 360, 390 and 430 px and computer width; light and dim; an English and an Arabic text; the longest text we have.
- **You, on a real iPhone and Android phone, after steps 2, 3 and 4.** Chrome on a computer cannot prove that swipes and voices feel right.

## 9. Limits of a web app

- The **device voice** stops when the screen locks; recordings can continue. That is why the screen is kept on.
- iPhones give web apps no vibration; Android does.
- Some Android voices do not report single words, so there the whole sentence is highlighted.

## 10. Decided

1. **Pages with swipe are the default on phones**; hold, then drag selects a phrase.
2. **Our blue** stays instead of LingQ's green.
3. **The library (step 5) is included**, last.
