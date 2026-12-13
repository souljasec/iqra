import type { APIRoute } from 'astro';
import { googleConfig } from '../../../lib/accounts.ts';
import { randomToken } from '../../../lib/crypto.ts';
import { authUrl } from '../../../lib/google.ts';

export const GET: APIRoute = ({ cookies, url, redirect }) => {
  const g = googleConfig();
  if (!g) return redirect('/login');
  const state = randomToken();
  // Lax: the cookie must come back with Google's redirect, which is a top-level GET.
  cookies.set('gstate', state, { path: '/auth/google', httpOnly: true, sameSite: 'lax', secure: url.protocol === 'https:', maxAge: 600 });
  return redirect(authUrl(g.id, `${url.origin}/auth/google/callback`, state));
};
