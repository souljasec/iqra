import type { APIRoute } from 'astro';
import { exchangeCode, googleAccount, keepPickedLang } from '../../../lib/accounts.ts';
import { createSession } from '../../../lib/auth.ts';

export const GET: APIRoute = async ({ cookies, url, redirect, locals }) => {
  const state = cookies.get('gstate')?.value;
  cookies.delete('gstate', { path: '/auth/google' });
  // The state proves this browser started the sign-in (no one can log a student into another account).
  if (!state || url.searchParams.get('state') !== state) return redirect('/login?error=google');
  const profile = await exchangeCode(url.searchParams.get('code') ?? '', `${url.origin}/auth/google/callback`);
  if (!profile) return redirect('/login?error=google');
  const id = await googleAccount(profile, locals.lang);
  if (!id) return redirect('/login?error=closed');
  await keepPickedLang(cookies, id);
  await createSession(cookies, id, url.protocol === 'https:');
  return redirect('/');
};
