# Plan: translations and examples that stay free

Status, 2026-12-30: **step 2 built, the rest planned.** Goal: 100 active students a day at no cost, without depending on a service that can stop without notice.

## Today

| | Source | Problem |
|---|---|---|
| Meanings | Google's address for its Chrome extension, then MyMemory | not official: Google can block it any day. MyMemory allows about 5,000 characters a day without an account |
| Words and short phrases | kept in our database for everyone after the first lookup | works well |
| Sentences | asked again every time | uses the most characters |
| Examples | Tatoeba, free | works for all 12 languages, but often shows nothing outside English: the 20 sentences we ask for are the shortest ones, and the app drops those under 4 words |

## Steps

1. **Examples:** add `word_count=4-` to `tatoebaUrl()`. Tried on 11 lookups, one at a time: "casa", "дом", "ev" and "Haus" go from none or few to 19-20 usable sentences. Ukrainian to Vietnamese stays empty, because Tatoeba has too few. Later: show an English translation when the student's language has none. Tatoeba answers slowly or with errors when asked quickly many times, so keep the found examples of words, as meanings are kept.
2. **Everyday Stories need no translation service (built):** "Translate this line" shows the same line in the student's language (`src/lib/stories.ts`). All 2,996 lines were compared with English in each of the 11 other languages, and 72 corrected (migration 0050). It is an AI check, not one by native speakers. A story someone has edited, and the one play on words (story 39), still go to the translation service. After a migration that changes a story, run `node scripts/story-prints.mjs`.
3. **Keep the translation of sentences from public texts** for everyone. Sentences from students' own texts are still never kept.
4. **Microsoft Translator, free tier F0, first; today's sources as fallback.** 2 million characters a month, and it stops instead of billing. Needs an Azure account with a card. Steps: [hosting](../hosting.md#translation-move-to-an-official-api-to-do).
5. **Measure the database reads** (below) before inviting 100 students, and reduce them if needed.

1 and 3 need no account and no money.

## Is it enough for 100 active students a day?

Estimates, not measurements.

| Free limit | 100 students need | |
|---|---|---|
| Cloudflare: 100,000 requests a day | about 20,000 | fine |
| Database: 100,000 rows written a day | about 3,000, more with indexes | fine |
| Database: **5 million rows read a day** | about 3 million (30 pages each, 1,000 rows a page), growing with every saved word | **tight.** Since 2026-09-01 the database refuses all requests until midnight UTC when it is passed |
| Microsoft: 2 million characters a month | at most 4.5 million if every lookup were a new sentence (50 a day, 30 characters); far less after steps 2 and 3 | probably fine |

What reads the most rows: the library reads every text of the language each time it opens, and counts all the student's saved words; the reader goes through all saved words to find phrases. If it is not enough: keep the counts instead of counting again, index phrases, or the $5 a month plan (25 billion rows a month).
