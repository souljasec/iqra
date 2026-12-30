# Guide for students and teachers

What every part of the app does. Back to the [README](../README.md).

## For students

| Action | How |
|---|---|
| Translate a word | Tap it: it is read aloud, and a **bubble** above it shows its level and meaning. A new word is saved at level 1 as soon as its meaning shows (**Xoá**, Remove, in the panel takes it out again). A phrase you selected has a **+** to save it. Tap the bubble, or swipe it up, for the **panel**: other meanings (tap one to choose it, or type your own), levels, base word, sentence translation and examples. **Pull the panel down** or tap ✕ to close it; tapping another word switches to it |
| Translate a phrase or sentence | **Hold** the first word for a moment, then **drag** to the last one. They light up as you go, and lifting your finger translates and reads them aloud. When you read by scrolling, you can also sweep sideways without holding. On a computer, drag with the mouse |
| Phrase, two-step (Lute's way) | **Long-press** the first word, lift, then **tap** the last word |
| Translate the whole sentence | In the panel, tap **Dịch cả câu** (Translate sentence) |
| Turn the page | On phones, **swipe** left or right (in Arabic the other way round), or drag the dot on the line at the top. The last page is for finishing the text |
| Change how the text looks | **Aa** at the top: text size, light or dim, **pages or scrolling** (phones), what the word colours mean, and *Edit* for texts you may change |
| Hear it again | The speaker button next to the word. Each example sentence has its own. The word being spoken is highlighted |
| Set a word's level | In the panel: **1–5** (1 = just met, 5 = almost known), **✓** (known), **⊘** (ignore, e.g. names), **Xoá** (remove) |
| Finish a text | On the last page: **Đánh dấu đã đọc xong** (+XP once per text). Words stay as they are: mark known words with **✓** one by one |
| Find a text | Library: one **row per topic**, easiest topics first, newest texts first; swipe a row sideways, or tap **Tất cả** (All) to see the whole topic as a list. Your own texts (**Của tôi**) and your class's texts (**Lớp của bạn**) have their own rows at the top. The **search** looks at titles and topics and ignores accents (*tet* finds *Tết*). The **chips** under it go straight to a topic. The **filter button** beside them opens the levels: **Cơ bản** (beginner, green), **Sơ cấp** (elementary, blue), **Trung cấp** (intermediate, plum); the level is remembered on this device |
| Add your own text | Library → **+ Thêm** (Add). Paste any text (a song, a story, an article) and choose its language. Lines that a PDF or an email broke in the middle of a sentence are joined when a new text is saved; poems, songs and lists keep theirs. Subtitle times, page numbers, formatting codes, footnote numbers and lines that are only a link are taken out too; the app then shows you the result and what it removed before anything is saved, with a button to keep your original. Optional level and category. **Ai được đọc**: *Chỉ mình tôi* (default) or *Cả lớp của tôi* (your classmates can read it too; it shows under its category in their library). Only you can edit or delete it. See *Adding a song* below |
| Review words | **Từ của tôi** (My words): learning words by level, with pronunciation and base word |
| Flashcards | **Ôn tập** in **Từ của tôi** (My words), and in the library when words are due. A word becomes a flashcard once it has a level 1–5. The card shows the word, reads it aloud, and shows **the sentence it was saved from**. **Tap** to see the meaning. **Swipe right** or ✓ = knew it: up one level (level 5 → known). **Swipe left** or ✕ = not yet: back to level 1, again in 10 minutes. The level row sets a level yourself, and the pencil changes the meaning. Next review: level 1 today, 2 in 1 day, 3 in 3 days, 4 in a week, 5 in two weeks (`src/lib/srs.ts`). When nothing is due, My words shows when the next card is due |
| Base words (Lute "parent terms") | Tap *went*: the panel suggests **go** (irregular forms + -s/-es/-ies/-ed/-ing rules, `src/lib/lemma.ts`). One tap links them; the base word is created if needed and its meaning shown. **Từ khác…** to type one, **Bỏ liên kết** to unlink |
| XP, goal and streak | **XP:** +1 per word marked for the first time, +2 per correct flashcard (+1 for "not yet"), +10 for finishing a text (once per text). Changing levels back and forth earns nothing. **Daily goal** (Settings): 10 / 20 / 30 / 50 XP, shown as a gold ring in the library and the reader. **🔥 Streak:** days in a row with XP (Vietnam time); it stays alive until the end of today |
| Celebrations | "+N XP" toast; confetti + chime when the daily goal is reached, a text is finished, or a review session ends |
| Leaderboard | 🏆 in the library (students in a class): this week's XP per classmate, resets every Monday. Admins open it from a class page |
| Languages | Settings has three: **I'm learning** (English, Vietnamese, Indonesian, Arabic, Spanish, French, German, Italian, Portuguese, Turkish, Russian or Ukrainian: decides the texts, words, flashcards, games and voice), **Meanings in** (the language of translations) and the interface language. Words are kept separately per language; XP, goal, streak and leaderboard are shared. The library has texts in English only so far, but you can add your own in any of them |
| Player | Under every text: sentence mode, previous and next sentence, play, and speed (0.7 to 1.15, remembered on this device). The page turns by itself when the next sentence is on another page; turn it yourself and it stops following until you press play or ‹ › again. Looking up a word pauses. Each sentence starts on a line of its own (in a text with a recording, each paragraph does). To play from another sentence, tap or click the empty space beside it, or hold there and slide up or down to choose. **Sentence mode** shows one sentence at a time with a translate button; swipe for the next. A text with a recording plays it, also with the screen locked, and you can drag the line above the buttons: it settles on the start of the sentence where you let go. Others are read by the device's voice, which stops when the screen locks, so the screen stays on while it plays (where the phone allows it) |
| Settings | The three languages, **theme** (*Sáng* light / *Tối dịu* dim, saved per account), reading text size, speech speed, daily goal, **voice** |
| Phrases | Select up to **5 words within one sentence** to save a phrase (*it's up to you*). Longer selections, or ones crossing a sentence end, still show the translation but can't be saved: sentences make poor flashcards |
| Computer | On a wide screen with a mouse, the text scrolls on the left and the translation opens in a **panel on the right**; drag its left edge to resize it (300 px up to 60% of the window, remembered on this device). **Aa** changes the text size (80–200%, remembered on this device, also on phones) |
| Coming back | The button at the top left of a text returns to the library, to the list you came from. Each text remembers your place (on this device), also after a change of text size. Opening the app always starts at the library; its **Đọc tiếp** card goes back to the text read most recently |
| Accounts | Students register **themselves with their real email** (a parent's email for young kids) and the class code. When a domain is verified in Resend later, *forgot password* emails go to those addresses; nothing needs re-registering |
| Install as an app | Android (Chrome): ⋮ → *Add to Home screen*. iPhone (Safari): Share → *Add to Home Screen*. Opens full-screen, no browser bar |

### Word colours (Lute's levels)

| Colour | Meaning |
|---|---|
| Blue | New: never marked |
| Yellow, fading | Learning, levels 1 → 5 |
| No colour | Known ✓ or ignored |

Saved phrases are coloured as one block; tapping any word in a phrase opens the whole phrase.

### Example sentences

Examples come from **[Tatoeba](https://tatoeba.org)**, a free, volunteer-built collection of over 10 million sentences in hundreds of languages, many with **human** translations (licence CC BY 2.0 FR). The phone asks Tatoeba for sentences containing the word, in the text's language, that have a translation in the student's language of meanings, skips sentences shorter than 4 words, and shows up to 3. They're written by volunteers, not teachers: usually good, occasionally odd. Rare words may have no examples, and the section is then hidden.

### Voices

Speech is produced **by the device itself** (the browser's built-in speech), not by our server. That is why a laptop and an iPhone sound different: each uses its own installed voices.

- Settings → **Giọng đọc / Voice** lists *this* device's voices for the language being learned (Apple's novelty voices are hidden). Picking one plays a sample; **Nghe thử** replays it.
- The choice is saved **on that device** (browser storage), so each phone or laptop keeps its own favourite. A device without a voice for that language stays silent; reading still works. For English, **Tự động** (Automatic) picks, in order: **Samantha** (iPhone, iPad, Mac) → *Microsoft Aria/Jenny* (Windows Edge) → **the phone's own default US voice** (Android) → any offline US voice.
- Voices marked **ngoại tuyến (offline)** support word-by-word highlighting. Some online Chrome voices ("Google US English") don't move the highlight.
- **iPhone tip:** Settings → Accessibility → Spoken Content → Voices → English → download *Samantha (Enhanced)* or a *Siri* voice. It then appears in the app's list.
- **Android tip (once per phone):**
  1. Settings → **Text-to-speech** (under *Accessibility* or *General management*).
  2. Engine: **Speech Services by Google** (Samsung phones default to Samsung's engine; switch it).
  3. ⚙️ → **Install voice data → English (United States)** → download, then listen and pick the nicest voice.
  4. The app's **Tự động** now uses that voice. Not tested on a real Android yet: note which voice it picks.

---

### Adding a song (or any text)

1. Get the words: search **song name + "lyrics"**, or open the song on YouTube → **…** → **Show transcript**, and copy.
2. Subtitle files and video transcripts need no preparation: the app takes out their times. Other timestamps or odd characters in it? Paste into ChatGPT: *"Remove the timestamps, keep only the lyrics."* You can also ask ChatGPT for the lyrics directly, but check them against the original: it sometimes gets lines wrong.
3. In the app: **+ Thêm** → title → paste the text and choose its language → pick a level, category (e.g. *Music*) and who can read it → **Lưu bài đọc**.

Song lyrics are copyrighted: keep them to *Chỉ mình tôi* or your class, never post them publicly.

## For teachers (admin)

The **Quản lý / Manage** tab appears for admin accounts.

| Area | What you can do |
|---|---|
| **Class dashboard** | Open a class: **active this week** (x of y students), **XP this week**, **new words** and **texts finished** this week; a **daily XP heatmap** (one row per student, Monday last week → Sunday this week to match the weekly reset; darker square = more XP, bottom row = active students per day; tap a square for the numbers); **Cần chú ý** (needs attention): students inactive for 7+ days; every student with 🔥 streak, weekly XP, new words, known words, texts finished (sorted by weekly XP); the **most finished texts**; the 🏆 leaderboard. The class list shows active/total and weekly XP per class |
| **Join codes** | A class's code lets students join it themselves: at sign-up (*Mã lớp*) or later in **Cài đặt → Vào lớp bằng mã**. Joining puts them on your dashboard, gives them the class's texts, and adds them to its leaderboard. Make a new code any time (old code stops working) |
| **Classes** | Create a class, choose its language, and get a 6-letter **join code**. Students type it at sign-up (field *Mã lớp*) and join automatically. Make a new code, add or remove students by email, rename or delete the class |
| **Category spelling** | Typing a category in other capitals (*kids*) reuses the existing one (*Kids*), so class category limits keep matching |
| **Class categories** | On the class page, tick the categories the class may see (e.g. only *Kids* for a kids class). None ticked = everything. A student in several classes sees what any of them allows; texts posted to the class and students' own texts always show. It tidies the library; a direct link still opens other texts |
| **Students** | Per student, numbers only: XP and active days this week, streak, texts finished, known and learning words, last active (updated once a day). Never which texts they read or which words they saved. Add to a class, **reset password** (shows a temporary password once and logs out old sessions), make or remove admin, delete the account with all its data |
| **Texts** | Each text has a **category** (pick an existing one or type a new one) and a **level**. School texts for **everyone** or only **selected classes**, with how many students finished each one. Admins can edit school texts (**Aa** → *Edit* in the reader) |

Admins never see students' private texts (only that they exist, in counts). Texts a student shares with their class are visible to admins too, and admins can edit or delete them (**Aa** → *Edit* in the reader). Who can read it stays as the student set it.

**Forgot password:** until a domain is verified in Resend, students ask a teacher, who uses **Reset password**.
