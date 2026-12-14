// Recordings (files in public/recordings) are for signed-in students only: the middleware checks
// the session before this runs, and src/worker.ts refuses direct requests. Safari plays audio only
// when parts of a file can be asked for, so Range is answered here.
import type { APIRoute } from 'astro';
import { env } from 'cloudflare:workers';
import { byteRange, cut } from '../../lib/player.ts';

export const GET: APIRoute = async ({ request, url, params }) => {
  const res = await env.ASSETS.fetch(new Request(new URL(`/recordings/${params.file}`, url)));
  if (!res.ok) return new Response('Not found', { status: 404, headers: { 'cache-control': 'no-store' } });
  const { body, size } = await sized(res);
  // "private": kept by the student's own device, never by a shared cache.
  const headers: Record<string, string> = { 'content-type': 'audio/mpeg', 'accept-ranges': 'bytes', 'cache-control': 'private, max-age=2592000' };
  const range = byteRange(request.headers.get('range'), size);
  if (!range) return new Response(body, { headers: { ...headers, 'content-length': String(size) } });
  const [from, to] = range;
  headers['content-range'] = `bytes ${from}-${to}/${size}`;
  headers['content-length'] = String(to - from + 1);
  return new Response(body.pipeThrough(cut(from, to)), { status: 206, headers });
};

/** The file and its size; only when the size is not given must the file be read to learn it. */
async function sized(res: Response): Promise<{ body: ReadableStream<Uint8Array>; size: number }> {
  const size = Number(res.headers.get('content-length'));
  if (size) return { body: res.body as ReadableStream<Uint8Array>, size };
  const data = await res.arrayBuffer();
  return { body: new Response(data).body as ReadableStream<Uint8Array>, size: data.byteLength };
}
