import type { APIRoute } from 'astro';
import { env } from 'cloudflare:workers';
import { isTheme } from '../../lib/prefs.ts';
import { json } from '../../lib/http.ts';

// Light or dim, changed from the reader: POST {theme}. The other settings stay on /account.
export const POST: APIRoute = async ({ request, locals }) => {
  const body = (await request.json().catch(() => null)) as { theme?: unknown } | null;
  const theme = body?.theme;
  if (!isTheme(theme)) return json({ error: 'unknown theme' }, 400);
  await env.DB.prepare('UPDATE users SET theme = ? WHERE id = ?').bind(theme, locals.user!.id).run();
  return json({ ok: true });
};
