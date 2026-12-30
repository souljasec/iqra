# Hosting IQRA

Run it on one computer, or on Cloudflare for free. Back to the [README](../README.md).

## Run it on your own computer (no Cloudflare)

You don't need a Cloudflare account, a domain or a server: one computer at school (Windows, macOS or Linux) can host the app for a whole class. Students' phones and laptops on the same Wi-Fi open it in the browser. It runs the same code as the online version, in Cloudflare's open-source runtime (`workerd`) on your machine, and keeps everything in a local database file.

You need [Node.js](https://nodejs.org) 22 or newer, and internet access: meanings come from Google and MyMemory, example sentences from Tatoeba. Voices come from each device.

```sh
git clone https://github.com/souljasec/iqra.git
cd iqra
npm install
npm start          # creates/updates the local database, builds, serves on port 8787
```

Open **http://localhost:8787** on that computer. Other devices on the same Wi-Fi use the computer's address, for example `http://192.168.1.20:8787` (find it in the network settings, or with `ipconfig` on Windows, `ipconfig getifaddr en0` on macOS). Sign up, then make yourself admin:

```sh
npx wrangler d1 execute DB --local --command "UPDATE users SET role='admin' WHERE email='you@example.com'"
```

Good to know:

- Data lives in `.wrangler/state/` inside the project folder. Don't delete that folder: it holds every account, class and saved word. Back it up with `npm run db:backup:local` on macOS or Linux (writes a `.sql` file to `backups/`), or on any system stop the app and copy the whole `.wrangler/state/` folder. Backups hold students' personal data: keep them safe.
- To update: stop the app (Ctrl+C), `git pull`, `npm install`, `npm start`. Students keep everything; new migrations run automatically.
- Over plain `http://` on the Wi-Fi, phones can read, translate and listen, but can't *install* the app on the home screen (browsers allow that only on `https://` or `localhost`). Use the online version (below) if you need that.
- The app is only reachable while that computer is on and awake.
- For a projector lesson, the teacher can simply log in on the classroom laptop: click a word to see its meaning in the side panel, drag across words for a phrase or sentence.

## Deploy (host your own copy)

You need a free Cloudflare account.

```sh
npm install
npx wrangler login                       # or set CLOUDFLARE_API_TOKEN (Workers edit + D1 edit) in .env
npx wrangler d1 create iqra              # copy the database_id it prints into wrangler.jsonc
npm run db:migrate:remote                # create the tables and starter texts
npm run deploy                           # prints your app's URL
```

Sign up in the app, then make yourself admin:

```sh
npx wrangler d1 execute DB --remote --command "UPDATE users SET role='admin' WHERE email='you@example.com'"
```

**Updating from 1.5:** keep the `name`, `database_name` and `database_id` you already have in `wrangler.jsonc`. The app's new name is only for new installations: deploying under another `name` would create a second, empty-looking app next to yours.

Put your school's name, colours and logo in the brand pack (below). Never commit `.env` or the `backups/` folder.

### Updating safely (students keep everything)

Code and data are separate: `npm run deploy` replaces only the Worker code. The D1 database (accounts, sessions, classes, words, XP, streaks) is untouched, so students stay logged in and just get the new version on their next visit. Cloudflare switches versions instantly, and the service worker never caches pages.

Routine for every update:

```sh
npm run release   # with the dev server running (npm run dev)
```

`release` runs, and **stops at the first failure**: unit tests → security tests → backup of the live DB (→ `backups/`, git-ignored: personal data) → live migrations → deploy.

Migration rules: **only add** (new tables, new columns with defaults); never drop or rewrite student data; test locally first; apply migrations before deploying the code that needs them (old code ignores new columns). Recovery: restore a backup file, or D1 Time Travel (`npx wrangler d1 time-travel restore DB --timestamp=…`, last 7 days; 30 on the paid plan).

**From 1.5 to 2.0:** migration 0018 copies every saved word into the new `words` table, marked as English, and leaves `saved_words` as a safety copy. Words saved by 1.5 until the new code is live are passed on by database triggers. Copying counts as database writes (about four per saved word), so a site with many saved words should check its daily limit first. To go back to 1.5, run `scripts/back-to-1.5.sql` (instructions inside).

## Sign in with Google (optional)

Once both secrets below are set, Google is the **only** way in: no password login, sign-up or reset. A student's first sign-in creates the account (if sign-ups are open) and asks for their languages and daily goal (`/welcome`); they join a class in Settings. Students with existing accounts need the same address as their Google account. No domain or email service is needed.

Without the secrets the app uses email and password. Keep it that way for a class on local Wi-Fi: Google does not accept addresses like `http://192.168.1.20:8787`.

Make yourself admin after your first sign-in (the command above).

1. [Google Cloud console](https://console.cloud.google.com) → create a project.
2. **Google Auth Platform → Branding**: app name, support email. **Audience**: External, then **Publish app** (in "Testing" only listed test users can sign in). Scopes: only `openid`, `email`, `profile`, which need no review.
3. **Clients → Create client → Web application**. Authorised redirect URI, exactly: `https://<your-app>.<your-subdomain>.workers.dev/auth/google/callback` (for local tries also `http://localhost:4330/auth/google/callback`).
4. Save the secrets:

```sh
npx wrangler secret put GOOGLE_CLIENT_ID
npx wrangler secret put GOOGLE_CLIENT_SECRET
```

For local development put both in `.dev.vars`. To run the Google tests, run `npm run test:e2e` a second time with `GOOGLE_CLIENT_ID=test-client`, `GOOGLE_CLIENT_SECRET=test` and `GOOGLE_TOKEN_URL=http://127.0.0.1:4999/token` in `.dev.vars`.

Google refuses sign-in inside the browsers built into Zalo, Messenger and similar apps; the app shows a hint to open the page in Chrome or Safari.

## Closing registration

Admin → **Close sign-ups**. No new accounts can then be made, by password or Google; existing students are not affected.

## Brand pack

Everything that names or styles the app lives in two folders. The default brand is IQRA. To make it your school's, replace the files in these folders; no other file names the school.

| File | What it is |
|---|---|
| `src/brand/brand.ts` | Name, voice-test greeting, browser bar colours, prefix for settings saved on the device |
| `src/brand/locale.ts` | The default language of meanings and of the interface (`'vi'` or `'id'`; students can change both in Settings) and the school's UTC offset for days, streaks and the weekly reset |
| `src/brand/tokens.css` | Colour palette, light and dim themes |
| `src/brand/logo.svg` | Header lockup (inlined; uses `--logo-ink` / `--logo-accent`) |
| `src/brand/Decor.astro` | Artwork behind the login and sign-up screens (may render nothing) |
| `public/brand/` | `favicon.svg`, `favicon.ico`, `symbol.svg`, `logo.svg`, `icon-192.png`, `icon-512.png`, `icon-maskable-512.png`, `apple-touch-icon.png`, `manifest.webmanifest`, `offline.html` |

Keep `storagePrefix` once the app is in use: changing it resets students' saved zoom, filters, voice and reading positions. Database scripts use the binding name `DB`, so the D1 database can be called anything in `wrangler.jsonc`.

## Costs and limits (Cloudflare free plan)

- Static files (icons, styles, fonts) are free and unlimited.
- 100,000 requests/day and 100,000 database writes/day per account. Estimated about 200 requests and 30 writes per active student per day, so roughly **500 active students per day** by these two limits.
- 5 million database rows read/day. Since 2026-09-01 the database refuses requests until midnight UTC once this is passed. This is the limit reached first, estimated at 100 to 200 active students per day: see [the plan](version-2/LOOKUP-PLAN.md).
- CPU: pages and translations use 4–24 ms. Login and sign-up use 24–46 ms because of password hashing, above the free plan's 10 ms, but Cloudflare tolerates occasional overruns. If students see a Cloudflare "exceeded resources" error at login, move to **Workers Paid ($5/month)**. Don't weaken password hashing to avoid it.
- D1 Time Travel: the database can be rolled back to any point in the last 7 days (30 on the paid plan).

## Translation: move to an official API (to do)

Today's sources are **not official APIs**. `clients5.google.com/translate_a/t?client=dict-chrome-ex` is the internal endpoint of Google's Chrome dictionary extension, and MyMemory's anonymous tier has a small daily quota. Neither is meant for apps. Google can change or block the endpoint at any time without notice, and they already refuse Cloudflare's IPs, so in practice the **phones** call them from the school Wi-Fi, where 30 phones share one IP. If that IP gets rate-limited, untranslated words stop working for the whole class mid-lesson. Cached words keep working.

Plan: an official API first, today's chain as fallback.

| Option | Free per month | After that | Notes |
|---|---|---|---|
| **Microsoft Translator, tier F0** (recommended) | 2M characters | refuses requests; never bills on F0 | Azure account + card for verification. `/dictionary/lookup` returns alternative meanings, so it can replace MyMemory's "other meanings" too |
| Google Cloud Translation | 500k characters | ~$20 per 1M | Google Cloud account with billing |
| DeepL API Free | 500k characters | paid plan | Card for verification; check it's offered in Vietnam |
| Cloudflare Workers AI (`m2m100`) | inside the Workers AI daily allowance | very cheap | No sign-up, same account, but noticeably weaker translations |

Expected use: words and short phrases are cached once for everyone, so mostly sentences reach the API, roughly 30 students × 50 lookups × 30 characters ≈ 45k characters/day at most. Prices are as of 2026-10; check before signing up.

Steps (Microsoft):

1. Azure portal → create a **Translator** resource, pricing tier **F0**. Note the key and the region.
2. `npx wrangler secret put MS_TRANSLATOR_KEY` and `npx wrangler secret put MS_TRANSLATOR_REGION`; add both to `.dev.vars` for local dev.
3. In `src/pages/api/translate.ts`, add a source that tries first: `POST https://api.cognitive.microsofttranslator.com/translate?api-version=3.0&from=en&to=vi` (the language in `src/brand/locale.ts`) with headers `Ocp-Apim-Subscription-Key`, `Ocp-Apim-Subscription-Region` and body `[{"Text": q}]`. Keep Google and MyMemory as fallback.
4. Update `THREATS.md` (T2, T3) and the privacy policy (`src/pages/privacy.astro`): Microsoft becomes a recipient of looked-up words.

## If something breaks

| Symptom | Likely cause | What to do |
|---|---|---|
| Words show no translation / "unavailable" | Google or MyMemory refusing (HTTP 429) or the Google endpoint changed | `npx wrangler tail` and look for `translate source failed`. Long-term fix: the official API above. Short-term: pre-translate the starter texts into the cache |
| Cloudflare "exceeded resources" error, mostly at login | Free plan's 10 ms CPU limit (password hashing) | Switch to **Workers Paid ($5/month)**. Don't weaken password hashing |
| Site broken right after a deploy | Bad code | `npx wrangler rollback` returns to the previous version in seconds; then fix and `npm run release` |
| Data wrong or missing after a migration | Bad migration | Restore the latest file in `backups/`, or D1 Time Travel (`npx wrangler d1 time-travel restore DB --timestamp=…`) |
| Student forgot the password or is locked out | No reset emails yet; lockout is 15 min | Admin → Students → reset password (also unlocks right away) |
| Deploy token may have leaked | `.env` exposed | Cloudflare dashboard → My Profile → API Tokens → roll it, update `.env` |
| Everything down | Cloudflare outage | Check cloudflarestatus.com; nothing to do on our side |

Backups: `backups/` exists **only on the machine that ran the release** and holds students' personal data. Copy a recent dump somewhere else now and then, encrypted (e.g. `zip -e`), so a lost laptop doesn't mean lost backups.

Hand-over: whoever maintains this next needs access to the Cloudflare account, the GitHub repo, and these docs. The app has no other moving parts.
