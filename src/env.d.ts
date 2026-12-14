/// <reference types="astro/client" />
import type { D1Database } from '@cloudflare/workers-types/index.ts';

declare global {
  type User = {
    id: number;
    email: string;
    name: string;
    role: 'student' | 'admin';
    ui_lang: string;
    text_size: import('./lib/prefs.ts').Size;
    speech_rate: number;
    theme: import('./lib/prefs.ts').Theme;
    learning: import('./lib/languages.ts').Learn;
    meaning: import('./lib/prefs.ts').Study['meaning'];
    welcomed: 0 | 1; // 0 = the first-time setup (/welcome) is not finished
  };

  // Bindings from wrangler.jsonc, read via `import { env } from 'cloudflare:workers'`.
  interface Env {
    DB: D1Database;
    ASSETS: { fetch(request: Request): Promise<Response> };
    GOOGLE_CLIENT_ID?: string;
    GOOGLE_CLIENT_SECRET?: string;
    GOOGLE_TOKEN_URL?: string; // tests only, and only a server on this machine
    AUTH_LIMIT?: { limit(opts: { key: string }): Promise<{ success: boolean }> };
  }

  namespace App {
    interface Locals {
      user: User | null;
      lang: import('./lib/i18n.ts').Lang;
      t: import('./lib/i18n.ts').Translate;
    }
  }
}
