// Writes src/lib/story-prints.ts: the fingerprints of the Everyday Stories as the migrations publish them.
// Run it after a migration that changes a story: node scripts/story-prints.mjs
import { readdirSync, readFileSync, writeFileSync } from 'node:fs';
import { DatabaseSync } from 'node:sqlite';

const root = new URL('../', import.meta.url);
const out = new URL('src/lib/story-prints.ts', root);
writeFileSync(out, 'export const PRINTS: Record<string, string[]> = {};\n'); // stories.ts needs it to load
const { print, STORIES } = await import(new URL('src/lib/stories.ts', root).href);

const db = new DatabaseSync(':memory:');
for (const f of readdirSync(new URL('migrations/', root)).filter((f) => f.endsWith('.sql')).sort()) db.exec(readFileSync(new URL(`migrations/${f}`, root), 'utf8'));
const prints = {};
for (const { lang, body } of db.prepare('SELECT lang, body FROM texts WHERE category = ? ORDER BY lang, CAST(title AS INTEGER)').all(STORIES)) (prints[lang] ??= []).push(print(body));
writeFileSync(out, `// Made by scripts/story-prints.mjs, do not edit: one fingerprint per story, 1 to 60.\nexport const PRINTS: Record<string, string[]> = {\n${Object.entries(prints).map(([l, p]) => `  ${l}: '${p.join(' ')}'.split(' '),\n`).join('')}};\n`);
