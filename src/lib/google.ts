// Sign in with Google (OpenID Connect, authorization code flow): the decisions, with no I/O.

const AUTH_URL = 'https://accounts.google.com/o/oauth2/v2/auth';
export const TOKEN_URL = 'https://oauth2.googleapis.com/token';

export type GoogleProfile = { email: string; name: string };

export const authUrl = (clientId: string, redirectUri: string, state: string) =>
  `${AUTH_URL}?${new URLSearchParams({ client_id: clientId, redirect_uri: redirectUri, state, response_type: 'code', scope: 'openid email profile', prompt: 'select_account' })}`;

/** Google's real token address, unless a test points at a server on this same machine. */
export const tokenUrl = (override?: string) =>
  override && /^http:\/\/(127\.0\.0\.1|localhost):\d+\//.test(override) ? override : TOKEN_URL;

type Claims = { iss?: string; aud?: string; exp?: number; email?: string; email_verified?: boolean; hd?: string; name?: string };

function claims(idToken: string): Claims | null {
  try {
    const part = idToken.split('.')[1].replace(/-/g, '+').replace(/_/g, '/');
    return JSON.parse(new TextDecoder().decode(Uint8Array.from(atob(part), (c) => c.charCodeAt(0))));
  } catch {
    return null;
  }
}

const ours = (c: Claims, clientId: string, now: number) =>
  /^(https:\/\/)?accounts\.google\.com$/.test(c.iss ?? '') && c.aud === clientId && (c.exp ?? 0) > now;

/** Google only vouches for an address it hosts itself: Gmail, or a Google Workspace domain. */
const vouched = (c: Claims, email: string) => c.email_verified === true && (email.endsWith('@gmail.com') || !!c.hd);

/**
 * Who Google says this is, or null. The token must come straight from Google's token address over
 * HTTPS: that is what makes checking its signature unnecessary. Never pass it one from a browser.
 */
export function googleProfile(idToken: string, clientId: string, now: number): GoogleProfile | null {
  const c = claims(idToken);
  if (!c || !ours(c, clientId, now)) return null;
  const email = (c.email ?? '').trim().toLowerCase();
  if (!vouched(c, email)) return null;
  return { email, name: (c.name ?? '').trim().slice(0, 80) || email.split('@')[0] };
}

/** Google refuses to sign in inside the built-in browser of chat apps. */
export const isInAppBrowser = (userAgent: string) => /Zalo|FBAN|FBAV|FB_IAB|Messenger|Instagram|Line\/|MicroMessenger/i.test(userAgent);
