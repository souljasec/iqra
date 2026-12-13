// Recordings (files in public/audio) are for signed-in students only: wrangler.jsonc sends /audio/
// through the Worker, and the middleware checks the session first. Safari plays audio only when
// parts of a file can be asked for, so Range is answered here.
import type { APIRoute } from 'astro';
import { env } from 'cloudflare:workers';
import { byteRange } from '../../lib/player.ts';

export const GET: APIRoute = async ({ request, url }) => {
  const res = await env.ASSETS.fetch(new Request(url));
  if (!res.ok) return new Response('Not found', { status: 404 });
  const data = await res.arrayBuffer();
  const range = byteRange(request.headers.get('range'), data.byteLength);
  const headers: Record<string, string> = { 'content-type': 'audio/mpeg', 'accept-ranges': 'bytes' };
  if (!range) return new Response(data, { headers });
  const [from, to] = range;
  headers['content-range'] = `bytes ${from}-${to}/${data.byteLength}`;
  return new Response(data.slice(from, to + 1), { status: 206, headers });
};
