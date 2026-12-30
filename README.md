# IQRA

**Learn languages through reading.** Tap a word you don't know, see its meaning, hear it, and keep it until you know it.

<p align="center">
  <img src="docs/screenshots/library-en.png" width="19%" alt="Library: search, topics, daily goal and the text to continue">
  <img src="docs/screenshots/reader-en.png" width="19%" alt="Reader: a bubble above the tapped word with its level and meaning">
  <img src="docs/screenshots/words-en.png" width="19%" alt="My words, with flashcards and games">
  <img src="docs/screenshots/review-en.png" width="19%" alt="Flashcard with the sentence the word came from">
  <img src="docs/screenshots/game-en.png" width="19%" alt="Word matching game">
</p>
<p align="center">
  <img src="docs/screenshots/reader-computer-en.png" width="97%" alt="Reader on a computer in the dim theme, with the word panel on the right">
</p>

## Philosophy

> ٱلَّذِى عَلَّمَ بِٱلْقَلَمِ ﴿٤﴾ عَلَّمَ ٱلْإِنسَـٰنَ مَا لَمْ يَعْلَمْ ﴿٥﴾
>
> “Who taught by the pen — Taught man that which he knew not.” (Quran 96:4–5, Sahih International)

*Iqra* is Arabic for "read!". This is not a religious app, and it is for everyone. The name carries the intention: that people everywhere can learn languages and benefit from them.

- **Reading comes first.** You learn a language by meeting its words again and again in texts you understand and enjoy, not by memorising lists.
- **Knowledge is free.** It grows when you give it away. No ads, no selling of data, open code.
- **Every school counts.** A small school far from the city should have the same tools as a rich one, and one computer is enough to run this.
- **Students keep their privacy.** Teachers follow progress in numbers, not what a student looks up or saves.

## How it works

1. **Read** a text at your level, or paste your own. New words are blue.
2. **Tap** a word for its meaning, its sound and example sentences.
3. **Keep** it with a level from 1 to 5. Its yellow fades as you learn it.
4. **Meet it again** in the next text, on a flashcard or in a game.

Learn **English, Vietnamese, Indonesian, Arabic, Spanish, French, German, Italian, Portuguese, Turkish, Russian or Ukrainian**. Every text can be played, sentence by sentence, with a recording or the device's own voice. The library has 60 short stories in every one of them, more texts in English, and you can add your own.

## Run it

With [Node.js](https://nodejs.org) 22 or newer, one computer can serve a whole class over Wi-Fi:

```sh
git clone https://github.com/souljasec/iqra.git
cd iqra
npm install
npm start          # http://localhost:8787
```

Or put it online on Cloudflare's free plan: see [Hosting](docs/hosting.md).

For everyday use in a class, take the latest [release](https://github.com/souljasec/iqra/releases).

## Read more

[Guide for students and teachers](docs/guide.md) · [Hosting](docs/hosting.md) · [Development](docs/development.md) · [Security](THREATS.md) · [Roadmap](ROADMAP.md) · [Glossary](GLOSSARY.md)

## Licence and credits

[AGPL-3.0-or-later](LICENSE), © 2026 [souljasec](https://github.com/souljasec). Use it, host it, change it and share it for free. If you give a changed version to others, or run one for them online, share its source code under the same licence. Always keep the copyright notice. There is no warranty.

The reading model follows [Lute v3](https://github.com/LuteOrg/lute-v3) (MIT); IQRA is independent and not affiliated with it. Example sentences come from [Tatoeba](https://tatoeba.org) (CC BY 2.0 FR). The story recordings are AI voices generated using [Deepgram](https://deepgram.com). See [third-party notices](THIRD_PARTY_NOTICES.md).
