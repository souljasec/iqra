// The Worker's entry. Astro's adapter hands out any file in public/ before the sign-in check, so
// direct requests for stored recordings are refused here; /audio/ serves them to signed-in users.
import { handle } from '@astrojs/cloudflare/handler';
import { isStoredRecording } from './lib/player.ts';

export default {
  async fetch(...args: Parameters<typeof handle>) {
    const { pathname } = new URL(args[0].url);
    if (isStoredRecording(pathname)) return new Response('Not found', { status: 404 });
    // The dev server's own script files reach the Worker too (run_worker_first), and the adapter hands
    // out public/ only in a build.
    if (import.meta.env.DEV && /^\/(@|brand\/)|\.(astro|ts|js|mjs|css)$/.test(pathname)) return args[1].ASSETS.fetch(args[0] as unknown as Request);
    return handle(...args);
  },
};
