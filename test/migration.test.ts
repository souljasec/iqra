// The update from 1.5 to 2.0 on an invented database: no student may lose a word, level or review date.
import { test } from 'node:test';
import assert from 'node:assert/strict';
import { existsSync, readFileSync, readdirSync } from 'node:fs';
import { DatabaseSync } from 'node:sqlite';
import { LEARN, type Learn } from '../src/lib/languages.ts';
import { asPublished, STORIES, storyLines, storyNumber } from '../src/lib/stories.ts';
import { parse } from '../src/lib/tokenize.ts';
import { parseCues, parseWords } from '../src/lib/player.ts';

const read = (path: string) => readFileSync(new URL(`../${path}`, import.meta.url), 'utf8');
const files = readdirSync(new URL('../migrations', import.meta.url)).filter((f) => f.endsWith('.sql')).sort();
const LANGUAGES = '0018_languages.sql';
const COLUMNS = 'user_id, term, translation, status, due_at, parent, sentence, created_at';

/** A version 1.5 database with two students and their words. */
function version15() {
  const db = new DatabaseSync(':memory:');
  db.exec('PRAGMA foreign_keys = ON');
  for (const f of files.filter((f) => f < LANGUAGES)) db.exec(read(`migrations/${f}`));
  db.exec(`INSERT INTO users (id, email, name, password_hash) VALUES (1, 'a@test.example', 'A', 'x'), (2, 'b@test.example', 'B', 'x');
    INSERT INTO classes (id, name, join_code) VALUES (1, 'Class', 'ABC234');
    INSERT INTO texts (title, body, owner_id, visibility) VALUES ('Mine', 'My text.', 1, 'private')`);
  const add = db.prepare(`INSERT INTO saved_words (${COLUMNS}) VALUES (?, ?, ?, ?, ?, ?, ?, ?)`);
  for (let i = 0; i < 300; i++) {
    add.run((i % 2) + 1, `word${i}`, i % 7 ? `nghĩa ${i}` : '', [1, 2, 3, 4, 5, 98, 99][i % 7], i * 1000, i % 5 ? '' : 'base', `Sentence ${i}.`, 1_700_000_000 + i);
  }
  return db;
}
const rows = (db: DatabaseSync, from: string) => db.prepare(`SELECT ${COLUMNS} FROM ${from} ORDER BY user_id, term`).all();
const english = (db: DatabaseSync) => rows(db, "words WHERE lang = 'en'");

test('update to 2.0: every word is copied as it was, and everything existing is English', () => {
  const db = version15();
  const before = rows(db, 'saved_words');
  const texts = db.prepare('SELECT count(*) AS n FROM texts').get()!.n;
  db.exec(read(`migrations/${LANGUAGES}`));
  assert.equal(before.length, 300);
  assert.deepEqual(english(db), before);
  assert.deepEqual(rows(db, 'saved_words'), before, 'the old table is untouched');
  assert.equal(db.prepare("SELECT count(*) AS n FROM texts WHERE lang = 'en'").get()!.n, texts);
  assert.equal(db.prepare('SELECT lang FROM classes').get()!.lang, 'en');
  assert.deepEqual({ ...db.prepare('SELECT learning, meaning FROM users WHERE id = 1').get() }, { learning: 'en', meaning: '' });
});

test('update to 2.0: words that 1.5 still saves, changes or removes afterwards arrive too', () => {
  const db = version15();
  db.exec(read(`migrations/${LANGUAGES}`));
  // The statements of 1.5's api/words.ts and api/review.ts.
  const save = db.prepare(`INSERT INTO saved_words (user_id, term, translation, status, due_at, parent, sentence) VALUES (?1, ?2, ?3, ?4, ?5, coalesce(?6, ''), ?7)
    ON CONFLICT (user_id, term) DO UPDATE SET
      translation = CASE WHEN ?3 = '' THEN saved_words.translation ELSE ?3 END,
      due_at = CASE WHEN saved_words.status = ?4 THEN saved_words.due_at ELSE ?5 END,
      status = ?4, parent = coalesce(?6, saved_words.parent),
      sentence = CASE WHEN saved_words.sentence = '' THEN ?7 ELSE saved_words.sentence END`);
  save.run(1, 'late', 'muộn', 1, 5, null, 'It is late.');
  save.run(1, 'word2', '', 4, 99, 'two', '');
  const link = db.prepare("INSERT OR IGNORE INTO saved_words (user_id, term, translation, status, due_at) VALUES (?, ?, '', ?, ?)");
  link.run(1, 'two', 4, 99);
  link.run(1, 'word4', 1, 0); // exists: ignored
  db.exec(`UPDATE saved_words SET status = 2, due_at = 77 WHERE user_id = 2 AND term = 'word1';
    DELETE FROM saved_words WHERE user_id = 2 AND term = 'word3'`);
  assert.deepEqual(english(db), rows(db, 'saved_words'));
  assert.equal(english(db).length, 301);
});

test('2.0 keeps languages apart, and deleting a student deletes all their words', () => {
  const db = version15();
  db.exec(read(`migrations/${LANGUAGES}`));
  db.exec(`INSERT INTO words (user_id, lang, term, translation) VALUES (1, 'id', 'word0', 'nol'), (1, 'vi', 'word0', 'không');
    DELETE FROM saved_words WHERE user_id = 1 AND term = 'word0'`);
  assert.equal(db.prepare("SELECT count(*) AS n FROM words WHERE term = 'word0'").get()!.n, 2, 'only the English one went');
  db.exec('DELETE FROM users WHERE id = 1');
  assert.equal(db.prepare('SELECT count(*) AS n FROM words WHERE user_id = 1').get()!.n, 0);
  assert.equal(db.prepare('SELECT count(*) AS n FROM words').get()!.n, 150, 'the other student keeps theirs');
});

test('going back to 1.5: English words from 2.0 return to the old table, other languages stay put', () => {
  const db = version15();
  db.exec(read(`migrations/${LANGUAGES}`));
  db.exec(`INSERT INTO words (user_id, lang, term, translation, status) VALUES (1, 'en', 'new', 'mới', 3), (1, 'id', 'baru', 'new', 2);
    UPDATE words SET status = 99, due_at = 0 WHERE user_id = 1 AND lang = 'en' AND term = 'word2'`);
  const want = english(db);
  db.exec(read('scripts/back-to-1.5.sql'));
  assert.deepEqual(rows(db, 'saved_words'), want);
  assert.deepEqual(english(db), want, 'and the new table is unchanged');
  assert.equal(db.prepare("SELECT count(*) AS n FROM words WHERE lang = 'id'").get()!.n, 1);
});

test('Everyday Stories: the same 60 in every language, line for line, story 1 first', () => {
  const db = new DatabaseSync(':memory:');
  for (const f of files) db.exec(read(`migrations/${f}`));
  const stories = (lang: string) =>
    db.prepare("SELECT title, body, level FROM texts WHERE category = 'Everyday Stories' AND lang = ? ORDER BY id DESC").all(lang) as { title: string; body: string; level: number }[];
  const shape = (body: string) => body.split('\n').map((line) => (line.trim() ? 'x' : '-')).join('');
  const english = stories('en');
  for (const lang of LEARN) {
    const list = stories(lang);
    assert.equal(list.length, 60, lang);
    list.forEach((s, i) => {
      assert.ok(s.title.startsWith(`${i + 1}. `), `${lang} ${s.title}`);
      assert.equal(shape(s.body), shape(english[i].body), `${lang} ${s.title}`);
      assert.equal(s.level, Math.floor(i / 20) + 1);
      assert.equal(s.body, s.body.normalize('NFC'), `${lang} ${s.title}`);
    });
  }
});

test('Everyday Stories: each part is announced, and a story that a school has edited stays as it is', () => {
  const db = new DatabaseSync(':memory:');
  const announce = files.filter((f) => f.includes('_story_announcements_'));
  assert.equal(announce.length, LEARN.length);
  for (const f of files.filter((f) => f < announce[0])) db.exec(read(`migrations/${f}`));
  const one = (n: number) => db.prepare("SELECT body FROM texts WHERE category = 'Everyday Stories' AND lang = 'en' AND title LIKE ?").get(`${n}. %`)!.body as string;
  const bodies = () => db.prepare("SELECT lang, title, body FROM texts WHERE category = 'Everyday Stories' ORDER BY id").all() as { lang: string; title: string; body: string }[];
  db.exec("UPDATE texts SET body = 'Edited. ' || body WHERE category = 'Everyday Stories' AND lang = 'en' AND title LIKE '2. %'");
  const [edited, before] = [one(2), bodies()];
  for (const f of announce) db.exec(read(`migrations/${f}`));
  assert.equal(one(2), edited);
  assert.match(one(1), /^This is a story about Lena .*\nLena has [^]*\n\nNow the same story, told by Leo\.\nI have [^]*\n\nNow some questions about the story\. .*\nDoes Lena /);
  bodies().forEach((s, i) => {
    if (s.lang === 'en' && s.title.startsWith('2. ')) return;
    const parts = s.body.split('\n\n').map((p) => p.split('\n'));
    assert.equal(parts.length, 3, `${s.lang} ${s.title}`);
    const rest = parts.map((p) => p.slice(1).join('\n')).join('\n\n');
    assert.equal(rest, before[i].body.replace('Я порадив йому', 'Я порадила йому'), `${s.lang} ${s.title}: nothing else changed`);
  });
});

test('Everyday Stories: the corrections change six stories only, and not a line that a school has rewritten', () => {
  const db = new DatabaseSync(':memory:');
  const fix = files.find((f) => f.endsWith('_story_corrections.sql'))!;
  for (const f of files.filter((f) => f < fix)) db.exec(read(`migrations/${f}`));
  const bodies = () => db.prepare("SELECT lang, title, body, words FROM texts WHERE category = 'Everyday Stories' ORDER BY id").all() as { lang: string; title: string; body: string; words: string }[];
  db.exec("UPDATE texts SET words = '[[0,1]]' WHERE category = 'Everyday Stories'");
  db.exec("UPDATE texts SET body = replace(body, 'He arrived with dirty clothes and', 'He came with') WHERE lang = 'en' AND title LIKE '24. %'");
  const before = bodies();
  db.exec(read(`migrations/${fix}`));
  const changed = new Set<string>();
  bodies().forEach((s, i) => {
    assert.equal(s.words, s.body === before[i].body ? '[[0,1]]' : '', `${s.lang} ${s.title}: old word times go with the old text`);
    if (s.body !== before[i].body) changed.add(`${s.lang} ${s.title.split('.')[0]}`);
  });
  for (const lang of LEARN) for (const n of [8, 24, 37, 47, 54]) assert.equal(changed.has(`${lang} ${n}`), !(lang === 'en' && n === 24), `${lang} ${n}`);
  assert.ok([...changed].every((x) => [8, 14, 24, 37, 47, 54].includes(Number(x.split(' ')[1]))));
});

test('Everyday Stories: every English recording is there and fits its text; an edited story gets none', () => {
  const db = new DatabaseSync(':memory:');
  const audio = files.find((f) => f.endsWith('_story_audio_en.sql'))!;
  for (const f of files.filter((f) => f < audio)) db.exec(read(`migrations/${f}`));
  db.exec("UPDATE texts SET body = body || ' More.' WHERE lang = 'en' AND category = 'Everyday Stories' AND title LIKE '2. %'");
  db.exec("UPDATE texts SET audio = '/audio/own.mp3' WHERE lang = 'en' AND category = 'Everyday Stories' AND title LIKE '3. %'");
  db.exec(read(`migrations/${audio}`));
  const list = db.prepare("SELECT title, body, audio, cues, words FROM texts WHERE audio LIKE '/audio/stories/%'").all() as { title: string; body: string; audio: string; cues: string; words: string }[];
  assert.equal(list.length, 58);
  assert.ok(!list.some((s) => /^[23]\. /.test(s.title)));
  for (const s of list) {
    const lines = s.body.split('\n').filter((l) => l.trim()).length;
    const cues = parseCues(s.cues);
    assert.equal(s.audio, `/audio/stories/en/${s.title.split('.')[0].padStart(2, '0')}.mp3`);
    assert.ok(existsSync(new URL(`../public/recordings/${s.audio.slice('/audio/'.length)}`, import.meta.url)), s.audio);
    assert.equal(cues.length, lines, s.title);
    assert.ok(cues.every((c, i) => !i || c > cues[i - 1]), s.title);
    assert.equal(parseWords(s.words, lines).length, lines, s.title);
  }
});

test('Everyday Stories: every line has its own translation in every language, and is found by what the reader shows', () => {
  const db = new DatabaseSync(':memory:');
  for (const f of files) db.exec(read(`migrations/${f}`));
  const all = db.prepare('SELECT title, body, category, lang FROM texts WHERE category = ?').all(STORIES) as { title: string; body: string; category: string; lang: Learn }[];
  const at = new Map(all.map((s) => [`${s.lang} ${storyNumber(s.title, s.category)}`, s]));
  let [lines, found] = [0, 0];
  for (const s of all) {
    assert.ok(asPublished(s), `${s.lang} ${s.title}: run node scripts/story-prints.mjs`);
    // The same text the reader's buttons ask for.
    const shown = parse(s.body, s.lang).map((p) => p.flat().map((t) => t.w).join('').replace(/\s+/g, ' ').trim());
    for (const lang of LEARN) {
      if (lang === s.lang) continue;
      const to = at.get(`${lang} ${storyNumber(s.title, s.category)}`)!;
      const own = storyLines(s, to);
      const target = to.body.split('\n').filter((l) => l.trim());
      shown.forEach((line, i) => {
        lines++;
        if (!Object.hasOwn(own, line)) return;
        found++;
        assert.equal(own[line], target[i], `${s.lang} to ${lang} ${s.title}, line ${i + 1}`);
      });
    }
  }
  assert.ok(found / lines > 0.99, `${found} of ${lines}`);
  const joke = storyLines(at.get('en 39')!, at.get('de 39')!);
  assert.equal(joke['"He said it\'s cloudy," said Lucia quickly.'], undefined, 'a play on words is left to the translator');
  assert.ok(joke['Lucia almost dropped the tea.']);
});
