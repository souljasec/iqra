import { env } from 'cloudflare:workers';
import { randomToken } from './crypto.ts';
import { TOKEN_URL, googleProfile, tokenUrl, type GoogleProfile } from './google.ts';
import { firstStudy } from './prefs.ts';
import type { AstroCookies } from 'astro';
import { isLang, type Lang } from './i18n.ts';

export async function registrationOpen(): Promise<boolean> {
  const row = await env.DB.prepare("SELECT value FROM settings WHERE name = 'registration'").first<{ value: string }>();
  return row?.value !== 'closed';
}

export async function setRegistration(open: boolean) {
  await env.DB.prepare("INSERT INTO settings (name, value) VALUES ('registration', ?1) ON CONFLICT (name) DO UPDATE SET value = ?1")
    .bind(open ? 'open' : 'closed')
    .run();
}

/** The Google sign-in settings, or null when this copy has none (then the button is hidden). */
export function googleConfig() {
  const { GOOGLE_CLIENT_ID: id, GOOGLE_CLIENT_SECRET: secret, GOOGLE_TOKEN_URL: override } = env;
  return id && secret ? { id, secret, tokenUrl: override ? tokenUrl(override) : TOKEN_URL } : null;
}

/** A copy with Google sign-in set up uses nothing else. Without it (a class on local Wi-Fi), email and password. */
export const passwordsOn = () => googleConfig() === null;

/** Trades the code Google sent back for the person's verified address. */
export async function exchangeCode(code: string, redirectUri: string): Promise<GoogleProfile | null> {
  const g = googleConfig();
  if (!g || !code) return null;
  const res = await fetch(g.tokenUrl, {
    method: 'POST',
    body: new URLSearchParams({ code, client_id: g.id, client_secret: g.secret, redirect_uri: redirectUri, grant_type: 'authorization_code' }),
  });
  if (!res.ok) return null;
  const { id_token } = (await res.json()) as { id_token?: string };
  return googleProfile(id_token ?? '', g.id, Math.floor(Date.now() / 1000));
}

const byEmail = (email: string) => env.DB.prepare('SELECT id FROM users WHERE email = ?').bind(email).first<{ id: number }>();

/** The account with this address, made now if registration is open. Null = closed. */
export async function googleAccount(p: GoogleProfile, lang: Lang): Promise<number | null> {
  const found = await byEmail(p.email);
  if (found) return found.id;
  if (!(await registrationOpen())) return null;
  const study = firstStudy('en', lang);
  // '!' is not a password hash, so no password ever matches it. An admin can set one.
  await env.DB.prepare('INSERT OR IGNORE INTO users (email, name, password_hash, ui_lang, learning, meaning) VALUES (?, ?, ?, ?, ?, ?)')
    .bind(p.email, p.name, `!${randomToken()}`, lang, study.learning, study.meaning)
    .run();
  return (await byEmail(p.email))!.id;
}

/** A language picked on the sign-in page becomes the account's, so it stays after signing in. */
export async function keepPickedLang(cookies: AstroCookies, userId: number) {
  const lang = cookies.get('lang')?.value;
  if (!cookies.get('picked') || !isLang(lang)) return;
  cookies.delete('picked', { path: '/' });
  await env.DB.prepare('UPDATE users SET ui_lang = ? WHERE id = ?').bind(lang, userId).run();
}
