// The Worker's entry. Astro's adapter hands out any file in public/ before the sign-in check, so
// direct requests for stored recordings are refused here; /audio/ serves them to signed-in users.
import { handle } from '@astrojs/cloudflare/handler';
import { isStoredRecording } from './lib/player.ts';

export default {
  async fetch(...args: Parameters<typeof handle>) {
    if (isStoredRecording(new URL(args[0].url).pathname)) return new Response('Not found', { status: 404 });
    return handle(...args);
  },
};
