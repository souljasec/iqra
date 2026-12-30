import { test } from 'node:test';
import assert from 'node:assert/strict';
import { hashPassword, verifyPassword, randomToken, sha256, joinCode } from '../src/lib/crypto.ts';
import type { Learn } from '../src/lib/languages.ts';
import { authUrl, googleProfile, isInAppBrowser, tokenUrl, TOKEN_URL } from '../src/lib/google.ts';
import { parse, parseParagraph, wordsOf, findPhrases, gapSplit } from '../src/lib/tokenize.ts';

test('password hash verifies only the right password', async () => {
  const h = await hashPassword('correct horse');
  assert.match(h, /^pbkdf2\$100000\$/);
  assert.equal(await verifyPassword('correct horse', h), true);
  assert.equal(await verifyPassword('wrong horse', h), false);
  assert.notEqual(h, await hashPassword('correct horse'), 'salted');
  assert.equal(await verifyPassword('x', 'garbage'), false);
});

test('tokens and codes', async () => {
  assert.equal(randomToken().length, 43);
  assert.notEqual(randomToken(), randomToken());
  assert.equal((await sha256('abc')).slice(0, 8), 'ba7816bf');
  assert.match(joinCode(), /^[A-HJKMNP-Z2-9]{6}$/);
});

const words = (text: string, lang: Learn = 'en') => wordsOf(parse(text, lang));
const sentences = (text: string, lang: Learn = 'en') => parseParagraph(text, lang).map((s) => s.map((t) => t.w).join('').trim());

test('words: Vietnamese names, contractions, curly apostrophes', () => {
  assert.deepEqual(words("Bác Hồ didn’t stop. It's 1945!"), ['bác', 'hồ', "didn't", 'stop', "it's"]);
});

test('sentences split like Lute, abbreviations stay inside', () => {
  assert.deepEqual(sentences('Mr. Smith lives in the U.S. at 9 a.m. with Dr. J. Brown. He is happy! Is he?'), [
    'Mr. Smith lives in the U.S. at 9 a.m. with Dr. J. Brown.',
    'He is happy!',
    'Is he?',
  ]);
  assert.deepEqual(words('Mr. Smith, U.S.'), ['mr.', 'smith', 'u.s.']);
  assert.deepEqual(sentences('Come in. No, thanks.'), ['Come in.', 'No, thanks.']);
  assert.deepEqual(words('Items.'), ['items']);
});

test('paragraphs are lines; text round-trips', () => {
  const text = 'Hi, you...\n\n  Second line.\nThird';
  const p = parse(text, 'en');
  assert.equal(p.length, 3);
  assert.equal(p[0].flat().map((t) => t.w).join(''), 'Hi, you…');
});

test('saved phrases are found longest-first without overlap', () => {
  const [s] = parseParagraph('A long time ago, King Le Loi got a magic sword.', 'en');
  const got = findPhrases(s, new Set(['long time ago', 'time ago', 'magic sword', 'king le loi']));
  assert.deepEqual(got.map(([a, b]) => s.slice(a, b + 1).map((t) => t.w).join('')), ['long time ago', 'King Le Loi', 'magic sword']);
});

import { baseForms } from '../src/lib/lemma.ts';
import { review, dueFor, INTERVAL } from '../src/lib/srs.ts';

test('base-form suggestions', () => {
  const bases = (w: string) => baseForms(w, 'en');
  const first = (w: string) => bases(w)[0];
  assert.equal(first('went'), 'go');
  assert.equal(first('children'), 'child');
  assert.equal(first('better'), 'good');
  assert.equal(first('cities'), 'city');
  assert.equal(first('studied'), 'study');
  assert.equal(first('boxes'), 'box');
  assert.equal(first('cats'), 'cat');
  assert.equal(first('running'), 'run');
  assert.equal(first('stopped'), 'stop');
  assert.equal(first('walked'), 'walk');
  assert.ok(bases('making').includes('make'));
  assert.ok(bases('liked').includes('like'));
  assert.ok(bases('agreed').includes('agree'));
  assert.equal(first("Tom's"), 'tom');
  assert.deepEqual(bases('this'), []);
  assert.deepEqual(bases('morning'), []);
  assert.deepEqual(bases('go'), []);
  assert.deepEqual(baseForms('cities', 'id'), [], 'the rules are English only');
});

test('flashcard scheduling', () => {
  const now = 1_000_000;
  assert.deepEqual(review(1, true, now), { status: 2, due: now + INTERVAL[2] });
  assert.deepEqual(review(5, true, now), { status: 99, due: 0 });
  assert.deepEqual(review(4, false, now), { status: 1, due: now + 600 });
  assert.equal(dueFor(1, now), now);
  assert.equal(dueFor(99, now), 0);
});

// xp.ts imports cloudflare:workers only inside functions that touch D1; the date helpers are pure.
test('School days, week start and streaks', async () => {
  const { localDay, weekStart, streakFrom, twoWeeks, TIME_ZONE } = await import('../src/lib/xp-dates.ts');
  const { locale } = await import('../src/brand/locale.ts');
  assert.equal(TIME_ZONE, `Etc/GMT${locale.utcOffset > 0 ? '-' : '+'}${Math.abs(locale.utcOffset)}`); // Etc/GMT signs are inverted
  const now = Date.UTC(2026, 9, 23, 18, 0); // Fri 23 Oct 18:00 UTC = Sat 24 Oct at UTC+6 to UTC+9
  assert.equal(localDay(0, now), '2026-10-24');
  assert.equal(localDay(1, now), '2026-10-23');
  assert.equal(weekStart(now), '2026-10-19'); // Monday
  const two = twoWeeks(now);
  assert.deepEqual([two.length, two[0], two[7], two[13]], [14, '2026-10-12', '2026-10-19', '2026-10-25']);
  const days = new Set(['2026-10-24', '2026-10-23', '2026-10-22', '2026-10-20']);
  assert.equal(streakFrom(days, now), 3);
  days.delete('2026-10-24'); // not active yet today: yesterday's streak is still alive
  assert.equal(streakFrom(days, now), 2);
  assert.equal(streakFrom(new Set(['2026-10-21']), now), 0);
});

test('gapSplit blanks the whole word only, keeping its capitals', () => {
  assert.deepEqual(gapSplit('Going home, I go slowly.', 'go'), ['Going home, I ', 'go', ' slowly.']);
  assert.deepEqual(gapSplit('Harbour lights.', 'harbour'), ['', 'Harbour', ' lights.']);
  assert.deepEqual(gapSplit("Well, it's up to you.", "it's up to you"), ['Well, ', "it's up to you", '.']);
  assert.equal(gapSplit('The cat sat.', 'a'), null);
  assert.deepEqual(gapSplit('Cost (a lot)?', 'lot)?'), ['Cost (a ', 'lot)?', ''], 'regex characters are literal');
});

import { KNOWN, IGNORED, LEARNING, isStatus, statusClass, statusSql } from '../src/lib/terms.ts';

test('word levels: valid statuses, reader colours, SQL conditions', () => {
  assert.deepEqual([...LEARNING, IGNORED, KNOWN].map(isStatus), [true, true, true, true, true, true, true]);
  assert.deepEqual([0, 6, 97, 100, '1', undefined].map(isStatus), [false, false, false, false, false, false]);
  assert.deepEqual([undefined, 1, 5, IGNORED, KNOWN].map(statusClass), ['st0', 'st1', 'st5', '', '']);
  const w = statusSql('w.status');
  assert.deepEqual([w.learning, w.known, w.notIgnored], ['w.status BETWEEN 1 AND 5', 'w.status = 99', 'w.status != 98']);
  assert.equal(statusSql().known, 'status = 99');
});

import { parsePrefs } from '../src/lib/prefs.ts';

test('settings form: only listed choices are accepted', () => {
  const form = (o: Record<string, string>) => new Map(Object.entries(o));
  const ok = { ui_lang: 'en', text_size: 'large', speech_rate: 'slow', daily_goal: '30', theme: 'dim' };
  const now = { learning: 'en', meaning: '' } as const;
  assert.deepEqual(parsePrefs(form(ok), now), { ...now, ui_lang: 'en', text_size: 'large', speech_rate: 0.7, daily_goal: 30, theme: 'dim' });
  for (const [k, bad] of [['ui_lang', 'xx'], ['text_size', 'huge'], ['speech_rate', '2'], ['speech_rate', 'toString'], ['daily_goal', '25'], ['theme', 'neon'], ['learning', 'xx'], ['meaning', 'toString']]) {
    assert.equal(parsePrefs(form({ ...ok, [k]: bad }), now), null, `${k}=${bad} refused`);
  }
  assert.equal(parsePrefs(form({}), now), null);
});

import { tryJoinCodes } from '../src/lib/crypto.ts';

test('join codes: retried on collision, given up after 5 tries', async () => {
  const seen: string[] = [];
  const got = await tryJoinCodes(async (code) => (seen.push(code) < 3 ? null : `class with ${code}`));
  assert.equal(seen.length, 3);
  assert.equal(got, `class with ${seen[2]}`);
  let tries = 0;
  assert.equal(await tryJoinCodes(async () => (tries++, null)), null);
  assert.equal(tries, 5);
});

import { cleanMeaning, otherMeanings } from '../src/lib/meanings.ts';

test('translation clean-up: markup, list dashes, final stops, accents', () => {
  assert.equal(cleanMeaning('<g id="1">thủ đô</g>'), 'thủ đô');
  assert.equal(cleanMeaning('- Anh đã bay.'), 'Anh đã bay');
  assert.equal(cleanMeaning('  bến   cảng  '), 'bến cảng');
  assert.equal(cleanMeaning('a > b'), 'a b', 'stray brackets go');
  const decomposed = 'cà phê'; // "cà" with a combining accent
  assert.equal(cleanMeaning(decomposed), 'cà phê', 'NFC: the same accents compare equal');
});

test('other meanings: split lists, drop the main meaning, repeats, English echoes and non-words', () => {
  const alts = ['thủ đô, tiền vốn', 'Thủ đô', 'vốn; tiền vốn', 'He flew', '123', 'trung tâm/thủ phủ', 'a', 'b', 'c', 'd'];
  assert.deepEqual(otherMeanings(alts, 'thủ đô', 'he flew'), ['tiền vốn', 'vốn', 'trung tâm', 'thủ phủ', 'a', 'b']);
  assert.deepEqual(otherMeanings([], 'x', 'y'), []);
});

import { pickGameWords } from '../src/lib/games.ts';

test('game words: one answer per question, sized per game', () => {
  const row = (term: string, translation = `nghĩa ${term}`, sentence = '') => ({ term, translation, sentence });
  const rows = (n: number, f = (i: number) => row(`w${i}`)) => Array.from({ length: n }, (_, i) => f(i));
  // Shared terms or meanings are skipped; the first meaning is used, long ones are cut.
  const picked = pickGameWords([row('a', 'một; thứ nhất'), row('A', 'khác'), row('b', 'một'), row('c', 'x'.repeat(60)), row('d', '')], 'listen');
  assert.deepEqual(picked, [], 'fewer than 5 usable words: no listen game');
  const five = pickGameWords([row('a', 'một; thứ nhất'), row('A', 'khác'), row('b', 'một'), row('c', 'x'.repeat(60)), row('d', ''), ...rows(3)], 'listen');
  assert.deepEqual(five.map((w) => w.t), ['a', 'c', 'w0', 'w1', 'w2']);
  assert.equal(five[0].m, 'một');
  assert.equal(five[1].m, 'x'.repeat(47) + '…');
  // match: a multiple of 5, at most 15. listen: at most 15.
  assert.equal(pickGameWords(rows(14), 'match').length, 10);
  assert.equal(pickGameWords(rows(40), 'match').length, 15);
  assert.equal(pickGameWords(rows(4), 'match').length, 0);
  assert.equal(pickGameWords(rows(40), 'listen').length, 15);
  // fill: words found in their sentence come first (up to 10 questions, at least 5), then wrong choices.
  const withSentence = (i: number) => row(`s${i}`, '', `I see s${i} here.`);
  assert.deepEqual(pickGameWords([...rows(10), ...rows(4, withSentence)], 'fill'), [], 'fewer than 5 questions');
  const fill = pickGameWords([...rows(10), ...rows(12, withSentence)], 'fill');
  assert.equal(fill.length, 15);
  assert.ok(fill.slice(0, 10).every((w) => w.s), 'questions first');
  assert.deepEqual(fill[0].s, ['I see ', 's0', ' here.']);
  assert.ok(fill.slice(10).every((w) => !w.s), 'then wrong choices');
});

import { canEdit, ownerFor, parseTextForm, textError, visibilityOptions } from '../src/lib/text-policy.ts';

const student = { id: 7, role: 'student' as const };
const teacher = { id: 1, role: 'admin' as const };

test('who may edit a text', () => {
  assert.equal(canEdit(student, { owner_id: 7, visibility: 'private' }), true, 'own text');
  assert.equal(canEdit(student, { owner_id: null, visibility: 'all' }), false, 'school text');
  assert.equal(canEdit(student, { owner_id: 8, visibility: 'classes' }), false, "a classmate's text");
  assert.equal(canEdit(teacher, { owner_id: null, visibility: 'all' }), true, 'admin: school text');
  assert.equal(canEdit(teacher, { owner_id: 8, visibility: 'classes' }), true, "admin: a student's class-shared text");
  assert.equal(canEdit(teacher, { owner_id: 8, visibility: 'private' }), false, "admin: never a student's private text");
});

test('text form: bounded fields, allowed audience only', () => {
  const form = (pairs: [string, string][]) => new URLSearchParams(pairs);
  const base: [string, string][] = [['title', '  T  '], ['body', 'a\r\nb  '], ['category', ' Kids '], ['level', '9']];
  const asStudent = { visibility: visibilityOptions(false), classIds: new Set([3, 4]), foreign: false, isNew: false, current: { visibility: 'private', classIds: [], lang: 'en' as const } };
  const v = parseTextForm(form([...base, ['visibility', 'all'], ['class', '3'], ['class', '99']]), asStudent);
  assert.deepEqual(v, { title: 'T', body: 'a\nb', visibility: 'private', classIds: [3], category: 'Kids', level: 3, lang: 'en', original: '', removed: {} });
  assert.equal(parseTextForm(form([...base, ['lang', 'vi']]), asStudent).lang, 'vi');
  assert.equal(parseTextForm(form([...base, ['lang', 'xx']]), asStudent).lang, 'en', 'an unknown language changes nothing');
  assert.equal(parseTextForm(form([['title', 'x'.repeat(300)], ...base.slice(1)]), asStudent).title.length, 200);
  assert.equal(parseTextForm(form([...base.slice(0, 3), ['level', 'abc']]), asStudent).level, 0);
  // An admin moderating a student's text changes only the content, never owner or audience.
  const moderating = { ...asStudent, visibility: visibilityOptions(true), foreign: true, current: { visibility: 'classes', classIds: [4], lang: 'en' as const } };
  const m = parseTextForm(form([...base, ['visibility', 'all'], ['class', '3']]), moderating);
  assert.deepEqual([m.visibility, m.classIds], ['classes', [4]]);
  assert.equal(parseTextForm(form([...base, ['visibility', 'classes']]), asStudent).visibility, 'classes', 'an allowed choice is kept');
  assert.deepEqual(parseTextForm(form([]), asStudent), { title: '', body: '', visibility: 'private', classIds: [], category: '', level: 0, lang: 'en', original: '', removed: {} }, 'empty form');
  assert.deepEqual(visibilityOptions(true), ['all', 'classes', 'private']);
  assert.deepEqual(visibilityOptions(false), ['private', 'classes']);
});

test('text checks, in order', () => {
  const ok = { title: 'T', body: 'B', visibility: 'private', classIds: [] as number[] };
  const none = { isNew: false, isAdmin: false, ownTexts: 0 };
  assert.equal(textError(ok, none), null);
  assert.equal(textError({ ...ok, title: '' , body: '' }, none), 'texts.errTitle');
  assert.equal(textError({ ...ok, body: '' }, none), 'texts.errBody');
  assert.equal(textError({ ...ok, body: 'x'.repeat(20_001) }, none), 'texts.errLong');
  assert.equal(textError({ ...ok, body: 'x'.repeat(20_000) }, none), null);
  assert.equal(textError({ ...ok, visibility: 'classes' }, none), 'texts.errClasses');
  assert.equal(textError(ok, { isNew: true, isAdmin: false, ownTexts: 200 }), 'texts.errTooMany');
  assert.equal(textError(ok, { isNew: true, isAdmin: false, ownTexts: 199 }), null);
  assert.equal(textError(ok, { isNew: true, isAdmin: true, ownTexts: 500 }), null, 'no limit for admins');
  assert.equal(textError(ok, { isNew: false, isAdmin: false, ownTexts: 200 }), null, 'editing is always allowed');
});

test('who owns a saved text', () => {
  assert.equal(ownerFor(student, 'classes', null), 7);
  assert.equal(ownerFor(teacher, 'all', null), null, 'school texts have no owner');
  assert.equal(ownerFor(teacher, 'classes', null), null);
  assert.equal(ownerFor(teacher, 'private', null), 1, "an admin's private text is theirs");
  assert.equal(ownerFor(teacher, 'classes', 8), 8, 'moderating keeps the student as owner');
});

import { summarizeClass } from '../src/lib/class-summary.ts';

test('class dashboard: streaks, daily chart, inactive students, order and totals', () => {
  const now = Date.UTC(2026, 9, 23, 18, 0); // Sat 24 Oct, school time
  const nowS = now / 1000;
  const days = ['2026-10-12', '2026-10-13', '2026-10-24']; // a short chart for the test
  const s = (id: number, name: string, xp_week: number, last_active_at: number | null) =>
    ({ id, name, last_active_at, known: 1, learning: 2, finished: 0, xp_week, words_week: 3, finished_week: id });
  const out = summarizeClass(
    [s(1, 'Binh', 10, nowS - 3600), s(2, 'An', 10, nowS - 8 * 86_400), s(3, 'Chi', 25, null)],
    [
      { user_id: 1, day: '2026-10-24', xp: 6 }, { user_id: 1, day: '2026-10-23', xp: 4 },
      { user_id: 3, day: '2026-10-12', xp: 25 },
    ],
    days,
    now,
  );
  assert.deepEqual(out.students.map((x) => x.name), ['Chi', 'An', 'Binh'], 'most XP first, ties by name');
  const binh = out.students[2];
  assert.equal(binh.streak, 2);
  assert.deepEqual(binh.daily, [0, 0, 6]);
  assert.equal(binh.inactive, false);
  assert.equal(out.students[1].inactive, true, '8 days without activity');
  assert.equal(out.students[0].inactive, true, 'never active');
  assert.deepEqual(out.students[0].daily, [25, 0, 0]);
  assert.deepEqual(out.totals, { students: 3, active: 3, xp: 45, words: 9, texts: 6 });
  assert.deepEqual(summarizeClass([], [], days, now).totals, { students: 0, active: 0, xp: 0, words: 0, texts: 0 });
});

import { cleanTerm, parseTermInput } from '../src/lib/terms.ts';

test('term input: cleaned and bounded, invalid input refused', () => {
  assert.equal(cleanTerm('  Hello\n  World '), 'hello world');
  assert.equal(cleanTerm(undefined), '');
  assert.equal(cleanTerm('x'.repeat(300)).length, 200);
  assert.deepEqual(parseTermInput({ term: ' Went ', translation: ' đi ', status: 3, parent: 'Go', sentence: ' We  went\nhome. ' }),
    { lang: 'en', term: 'went', translation: 'đi', status: 3, parent: 'go', sentence: 'We went home.' });
  assert.deepEqual(parseTermInput({ term: 'cat' }), { lang: 'en', term: 'cat', translation: '', status: 1, parent: null, sentence: '' }, 'defaults: level 1, parent left as is');
  assert.equal(parseTermInput({ term: 'cat', parent: '' })?.parent, '', 'empty parent unlinks');
  assert.equal(parseTermInput({ term: 'cat', status: '3' })?.status, 3, 'a level sent as text is read as a number');
  assert.equal(parseTermInput({ term: 'x', translation: 'y'.repeat(600) })?.translation.length, 500);
  assert.equal(parseTermInput({ term: 'x', sentence: 'y'.repeat(400) })?.sentence.length, 300);
  for (const bad of [{}, { term: '  ' }, { term: 'cat', status: 7 }, { term: 'cat', parent: 'Cat' }, { term: 'cat', lang: 'xx' }, null, 'cat']) {
    assert.equal(parseTermInput(bad), null, JSON.stringify(bad));
  }
});

import { isTooLong, paysNewWordXp } from '../src/lib/terms.ts';

test('phrase length and new-word XP', () => {
  assert.equal(isTooLong('one two three four five'), false);
  assert.equal(isTooLong('one two three four five six'), true);
  assert.equal(paysNewWordXp(false, 1), true, 'a new word');
  assert.equal(paysNewWordXp(true, 1), false, 'already saved');
  assert.equal(paysNewWordXp(false, IGNORED), false, 'ignoring is not learning');
});

import { translationQuery, googleText, myMemoryResult, mainMeaning } from '../src/lib/meanings.ts';

const query = (q: string, lang = 'en') => translationQuery(new URLSearchParams({ q, lang }));

test('translation query: trimmed, bounded, short ones cacheable', () => {
  assert.equal(query('   '), null);
  assert.equal(translationQuery(new URLSearchParams()), null);
  assert.deepEqual(query('  Long Time Ago '), { q: 'Long Time Ago', key: 'long time ago', cacheable: true, lang: 'en' });
  assert.equal(query('one two three four')?.cacheable, false, 'sentences are not cached (may be private)');
  assert.equal(query('x'.repeat(600))?.q.length, 500);
  assert.equal(translationQuery(new URLSearchParams({ q: 'cat' }))?.lang, 'en', 'pages opened before 2.0 send no language');
  assert.equal(query('mèo', 'vi')?.lang, 'vi');
  assert.equal(query('cat', 'xx'), null);
});

test('service replies: Google text, MyMemory main and alternatives, Google preferred', () => {
  assert.equal(googleText([['bến cảng', 'harbour']]), 'bến cảng');
  assert.equal(googleText(['bến cảng']), 'bến cảng');
  const alts = [' a ', 'a', 'b', 'c', 'd', 'e', 'f'].map((translation) => ({ translation }));
  assert.deepEqual(myMemoryResult({ responseData: { translatedText: 'chính' }, matches: alts }), { main: 'chính', alts: ['a', 'b', 'c', 'd', 'e'] });
  assert.deepEqual(myMemoryResult({}), { main: '', alts: [] });
  assert.equal(mainMeaning('- Bến cảng.', 'cảng'), 'Bến cảng');
  assert.equal(mainMeaning('', 'cảng'), 'cảng', 'MyMemory when Google gave nothing');
  assert.equal(mainMeaning(undefined, undefined), '');
});

import { translationAnswer } from '../src/lib/meanings.ts';

test('translation answer: other meanings only for short queries', () => {
  const word = query('capital')!;
  const sentence = query('the capital is big')!;
  const mm = { main: 'vốn', alts: ['thủ đô, tiền vốn'] };
  assert.deepEqual(translationAnswer(word, 'thủ đô', mm), { vi: 'thủ đô', alts: ['tiền vốn'] });
  assert.deepEqual(translationAnswer(sentence, 'thủ đô lớn', mm), { vi: 'thủ đô lớn', alts: [] });
  assert.deepEqual(translationAnswer(word, undefined, undefined), { vi: '', alts: [] });
});

import { parseReviewInput } from '../src/lib/srs.ts';

test('flashcard answer input', () => {
  assert.deepEqual(parseReviewInput({ term: ' Harbour ', correct: true, translation: ' bến cảng ' }), { lang: 'en', term: 'harbour', correct: true, translation: 'bến cảng' });
  assert.deepEqual(parseReviewInput({ term: 'x', correct: 'yes' }), { lang: 'en', term: 'x', correct: true, translation: '' }, 'any truthy answer counts as correct');
  assert.deepEqual(parseReviewInput(null), { lang: 'en', term: '', correct: false, translation: '' });
  assert.equal(parseReviewInput({ term: 'x', translation: 'y'.repeat(600) }).translation.length, 500);
});

import { toTerm, chunks, missingParents } from '../src/lib/terms.ts';

test('loading terms: row shape, chunked lookups, parents still to load', () => {
  assert.deepEqual(toTerm({ term: 'went', translation: 'đi', status: 3, parent: 'go' }), { t: 'đi', s: 3, p: 'go' });
  assert.deepEqual(toTerm({ term: 'go', translation: 'đi', status: 3, parent: '' }), { t: 'đi', s: 3 }, 'no parent key when unlinked');
  assert.deepEqual(chunks([1, 2, 3, 4, 5], 2), [[1, 2], [3, 4], [5]]);
  assert.deepEqual(chunks([], 2), []);
  assert.equal(chunks(Array.from({ length: 181 }, (_, i) => i)).length, 3, '90 per lookup by default');
  const terms = { went: { t: '', s: 3 as const, p: 'go' }, gone: { t: '', s: 1 as const, p: 'go' }, ran: { t: '', s: 1 as const, p: 'run' }, run: { t: '', s: 2 as const } };
  assert.deepEqual(missingParents(terms), ['go'], 'once each, and not when already loaded');
});

import { isShortQuery, tatoebaExamples, exampleBold } from '../src/lib/meanings.ts';

test('short queries: up to 3 words get examples, other meanings and the cache', () => {
  assert.equal(isShortQuery('long time ago'), true);
  assert.equal(isShortQuery('  long   time ago '), true, 'spacing does not count');
  assert.equal(isShortQuery('once upon a time'), false);
});

test('Tatoeba examples: translated into our language, at least 4 words, at most 3', () => {
  const s = (text: string, tr?: { lang: string; text: string }) => ({ text, translations: tr ? [[tr]] : [] });
  const data = [
    s('Too short.', { lang: 'vie', text: 'Ngắn.' }),
    s('I have no translation here.'),
    s('The harbour is very busy.', { lang: 'ind', text: 'Pelabuhan sibuk.' }),
    s('We walked to the harbour.', { lang: 'vie', text: 'Chúng tôi đi bộ ra bến cảng.' }),
    s('The harbour lights are on.', { lang: 'vie', text: 'Đèn bến cảng đã bật.' }),
    s('Ships leave the harbour early.', { lang: 'vie', text: 'Tàu rời cảng sớm.' }),
    s('A fourth good example sentence.', { lang: 'vie', text: 'Câu thứ tư.' }),
  ];
  assert.deepEqual(tatoebaExamples(data, 'vi').map((x) => x.text), ['We walked to the harbour.', 'The harbour lights are on.', 'Ships leave the harbour early.']);
  assert.equal(tatoebaExamples(data, 'vi')[0].tr, 'Chúng tôi đi bộ ra bến cảng.');
  assert.deepEqual(tatoebaExamples(data, 'id').map((x) => x.tr), ['Pelabuhan sibuk.']);
  assert.deepEqual(tatoebaExamples(undefined, 'vi'), []);
});

test('example highlighting: the looked-up words, ignoring capitals and punctuation', () => {
  const bold = exampleBold('Harbour lights');
  assert.deepEqual(['harbour.', 'Lights,', 'the', "harbour's"].map(bold), [true, true, false, false]);
});

import { sourceSentence, savedTerm, parentChoice, newParent } from '../src/lib/sheet.ts';

test('reader panel: saving a term keeps what the panel knows', () => {
  assert.equal(sourceSentence('harbour', 'The harbour is busy.'), 'The harbour is busy.');
  assert.equal(sourceSentence('the harbour is busy.', 'The harbour is busy.'), '', 'a whole sentence is not its own example');
  const went = { t: 'đi', s: 2 as const, p: 'go' };
  assert.deepEqual(savedTerm(went, '', 4), { t: 'đi', s: 4, p: 'go' }, 'a new level keeps the meaning and the base word');
  assert.deepEqual(savedTerm(went, 'đã đi', 4), { t: 'đã đi', s: 4, p: 'go' }, 'the meaning shown wins');
  assert.deepEqual(savedTerm(undefined, '', 1), { t: '', s: 1 });
  assert.deepEqual(savedTerm(went, '', 2, ''), { t: 'đi', s: 2 }, "'' unlinks");
  assert.deepEqual(savedTerm(went, '', 2, 'leave'), { t: 'đi', s: 2, p: 'leave' });
});

test('reader panel: choosing a base word', () => {
  assert.equal(parentChoice('went', '  Go '), 'go');
  assert.equal(parentChoice('went', null), '', 'unlink');
  assert.equal(parentChoice('went', 'Went'), null, 'never itself');
  const terms = { went: { t: '', s: 2 as const } };
  assert.deepEqual(newParent('go', { t: '', s: 2 }, terms), { t: '', s: 2 }, 'a base word the panel did not have');
  assert.equal(newParent('went', { t: '', s: 2 }, terms), null, 'already known');
  assert.equal(newParent('', null, terms), null, 'unlinking adds nothing');
});

import { voicesFor, chooseVoice } from '../src/lib/voices.ts';

test('voices: English only, US first, offline first; the saved choice, else the school default', () => {
  const v = (name: string, lang = 'en-US', localService = true, isDefault = false) => ({ name, lang, localService, default: isDefault, voiceURI: `uri:${name}` });
  const all = [v('Zed', 'en-GB'), v('Bells'), v('Online', 'en-US', false), v('Linh', 'vi-VN'), v('Alex'), v('Kate', 'en-gb')];
  assert.deepEqual(voicesFor(all, 'en').map((x) => x.name), ['Alex', 'Online', 'Kate', 'Zed'], 'no novelty or non-English voices');
  const us = [v('Alex'), v('Samantha (Enhanced)'), v('Phone', 'en-US', true, true), v('Online', 'en-US', false)];
  assert.equal(chooseVoice(us, 'uri:Alex', 'en')?.name, 'Alex', 'the saved choice');
  assert.equal(chooseVoice(us, 'uri:gone', 'en')?.name, 'Samantha (Enhanced)', 'saved voice missing: school default');
  assert.equal(chooseVoice([v('Online', 'en-US', false), v('Phone', 'en-US', false, true)], '', 'en')?.name, 'Phone', "then the phone's default US voice");
  assert.equal(chooseVoice([v('Online', 'en-US', false), v('Alex')], '', 'en')?.name, 'Alex', 'then an offline US voice');
  assert.equal(chooseVoice([v('Kate', 'en-GB', false)], '', 'en')?.name, 'Kate', 'then any English voice');
  assert.equal(chooseVoice([], '', 'en'), undefined);
  const phone = [v('Samantha'), v('Linh', 'vi-VN'), v('Damayanti', 'id-ID'), v('Old Android', 'in_ID'), v('Anh', 'vi-VN')];
  assert.deepEqual(voicesFor(phone, 'vi').map((x) => x.name), ['Anh', 'Linh']);
  assert.equal(chooseVoice(voicesFor(phone, 'vi'), '', 'vi')?.name, 'Linh', "the language's own default");
  assert.deepEqual(voicesFor(phone, 'id').map((x) => x.name), ['Damayanti', 'Old Android'], 'also the old code for Indonesian');
  assert.equal(chooseVoice(voicesFor([v('Samantha')], 'vi'), '', 'vi'), undefined, 'never another language');
});

import { wordParts, spokenAt, scrollFor } from '../src/lib/sheet.ts';

test('speech highlighting: word positions and the word being spoken', () => {
  assert.deepEqual(wordParts('Hi  there!'), [
    { text: 'Hi', start: 0, word: true }, { text: '  ', start: 2, word: false }, { text: 'there!', start: 4, word: true },
  ]);
  assert.deepEqual(wordParts(''), []);
  const starts = [0, 4, 10];
  assert.deepEqual([0, 3, 4, 9, 10, 99].map((i) => spokenAt(starts, i)), [0, 0, 1, 1, 2, 2]);
  assert.equal(spokenAt([5], 2), -1, 'before the first word');
});

test('keeping the selection visible: scroll up past the panel, or down from under the header', () => {
  // top/bottom of the selection, header bottom, lowest visible line above the panel
  assert.equal(scrollFor(300, 340, 60, 500), 0, 'already visible');
  assert.equal(scrollFor(600, 640, 60, 500), 140, 'hidden by the panel: scroll it above');
  assert.equal(scrollFor(200, 900, 60, 500), 124, 'never scroll its top under the header');
  assert.equal(scrollFor(50, 90, 60, 500), -26, 'under the header: scroll back');
});

import { LEARN, isLearn, language, langOr, meaningLang, requestLang } from '../src/lib/languages.ts';
import { compoundsOf } from '../src/lib/compounds.ts';
import { firstStudy, parseStudy } from '../src/lib/prefs.ts';
import { googleUrl, myMemoryUrl, tatoebaUrl } from '../src/lib/meanings.ts';
import { LANGS, translator, type Lang } from '../src/lib/i18n.ts';
import { locale } from '../src/brand/locale.ts';

test('languages: known codes only; requests without one are English', () => {
  assert.deepEqual(['en', 'vi', 'id', 'ar', 'ru', 'uk', 'xx', 'toString', null].map(isLearn), [true, true, true, true, true, true, false, false, false]);
  assert.deepEqual([undefined, null, 'vi', 'xx', ''].map(requestLang), ['en', 'en', 'vi', null, null]);
  assert.deepEqual([langOr('vi', 'en'), langOr('xx', 'en'), langOr(null, 'id')], ['vi', 'en', 'id']);
});

test('meanings are never in the language being learned', () => {
  assert.equal(meaningLang('en', ''), locale.translateTo, "this copy's default, as in 1.5");
  assert.equal(meaningLang('en', 'id'), 'id');
  assert.equal(meaningLang('vi', 'vi'), 'en');
  assert.equal(meaningLang('en', 'en'), locale.translateTo);
  for (const learning of LEARN) for (const chosen of ['', ...LEARN]) assert.notEqual(meaningLang(learning, chosen), learning);
});

test('study languages: from the settings form and at sign-up', () => {
  const form = (o: Record<string, string>) => new URLSearchParams(o);
  const now = { learning: 'en', meaning: '' } as const;
  assert.deepEqual(parseStudy(form({}), now), now, 'a form without them changes nothing');
  assert.deepEqual(parseStudy(form({ learning: 'vi' }), now), { learning: 'vi', meaning: '' });
  assert.deepEqual(parseStudy(form({ learning: 'id', meaning: 'vi' }), now), { learning: 'id', meaning: 'vi' });
  assert.deepEqual(parseStudy(form({ learning: 'vi', meaning: 'vi' }), now), { learning: 'vi', meaning: 'en' }, 'a clash is resolved');
  assert.equal(parseStudy(form({ learning: 'vi', meaning: '' }), now), null);
  assert.deepEqual(firstStudy('en', 'vi'), { learning: 'en', meaning: 'vi' });
  assert.deepEqual(firstStudy('vi', 'vi'), { learning: 'vi', meaning: '' });
});

test('Indonesian: hyphenated words are whole, abbreviations do not end a sentence', () => {
  assert.deepEqual(words('Anak-anak bermain - di taman.', 'id'), ['anak-anak', 'bermain', 'di', 'taman']);
  assert.deepEqual(words('A well-known man.'), ['a', 'well', 'known', 'man'], 'English still splits them');
  assert.deepEqual(sentences('Rumah Bpk. Budi di Jl. Merdeka. Besar sekali!', 'id'), ['Rumah Bpk. Budi di Jl. Merdeka.', 'Besar sekali!']);
});

test('Vietnamese: loose accents are joined, compounds are found as one word', () => {
  assert.deepEqual(words('Tôi là người Việt.'.normalize('NFD'), 'vi'), ['tôi', 'là', 'người', 'việt']);
  assert.equal(cleanTerm('Việt'.normalize('NFD')), 'việt'.normalize('NFC'));
  assert.deepEqual(sentences('GS. Nam sống ở TP. Huế. Anh ấy vui.', 'vi'), ['GS. Nam sống ở TP. Huế.', 'Anh ấy vui.']);
  const [s] = parseParagraph('Học sinh đi xe đạp, học. Sinh', 'vi');
  const found = findPhrases(s, new Set(compoundsOf('vi'))).map(([a, b]) => s.slice(a, b + 1).map((t) => t.w).join(''));
  assert.deepEqual(found, ['Học sinh', 'xe đạp']);
});

test('compound list: clean, at least two parts, no repeats; only Vietnamese has one', () => {
  const vi = [...compoundsOf('vi')];
  assert.ok(vi.length > 100);
  for (const w of vi) {
    assert.equal(w, cleanTerm(w), w);
    assert.ok(!isTooLong(w), w);
    assert.ok(parse(w, 'vi').flat(2).filter((t) => t.word).length >= 2, w);
  }
  assert.equal(compoundsOf('en').size, 0);
});

test('service addresses carry both languages and an escaped query', () => {
  assert.match(googleUrl('a&b', 'id', 'en'), /sl=id&tl=en&q=a%26b$/);
  assert.match(myMemoryUrl('học sinh', 'vi', 'en'), /langpair=vi\|en&q=h%E1%BB%8Dc%20sinh$/);
  assert.match(tatoebaUrl('rumah', 'id', 'vi'), /lang=ind&.*trans:lang=vie&q=rumah$/);
});

test('interface strings: placeholders filled, the same ones in every language', () => {
  assert.equal(translator('en')('settings.voiceNone', { lang: 'Vietnamese' }), 'This device has no Vietnamese voice yet.');
  assert.match(translator('en')('settings.voiceNone'), /\{lang\}/, 'left visible when not given');
  for (const ui of Object.keys(LANGS) as Lang[]) {
    for (const key of ['settings.voiceHint', 'settings.voiceNone', 'games.matchHelp'] as const) assert.match(translator(ui)(key), /\{lang\}/, `${ui} ${key}`);
    for (const l of LEARN) assert.ok(translator(ui)(`lang.${l}`), `${ui} names ${l}`);
  }
  for (const l of LEARN) assert.ok(language(l).name);
});

test('Cyrillic and Turkish words are whole', () => {
  assert.deepEqual(words('Михаил пьёт кофе.', 'ru'), ['михаил', 'пьёт', 'кофе']);
  assert.deepEqual(words('Михайло п’є каву.', 'uk'), ['михайло', "п'є", 'каву']);
  assert.deepEqual(words('İşe arabasıyla gider.', 'tr'), ['işe', 'arabasıyla', 'gider']);
});

import { readFileSync } from 'node:fs';
import { cover } from '../src/lib/covers.ts';
import { cameFrom, leftText, navKind } from '../src/lib/motion.ts';

test('screen transitions: deeper slides forward, shallower back, tabs fade', () => {
  assert.equal(navKind('/', '/read/5'), 'fwd');
  assert.equal(navKind('/read/5', '/'), 'back');
  assert.equal(navKind('/words', '/account'), 'fade');
  assert.equal(navKind('/admin/', '/admin/classes/3'), 'fwd');
  assert.equal(navKind('/admin/students/7', '/admin/students'), 'back');
  assert.equal(navKind('/login', '/signup'), 'fade');
  assert.equal(navKind('/welcome', '/welcome/learning'), 'fwd');
  assert.equal(navKind('/welcome/goal', '/welcome/meaning'), 'back');
  assert.equal(navKind('/welcome/goal', '/'), 'fwd');
});

test('the page the user came from: this site only', () => {
  assert.equal(cameFrom('https://a.test/read/5?x=1', 'https://a.test'), '/read/5');
  for (const other of [null, '', 'not a url', 'https://b.test/read/5']) assert.equal(cameFrom(other, 'https://a.test'), '');
  assert.equal(leftText('/read/12'), 12);
  for (const other of ['', '/', '/read/', '/read/12/x']) assert.equal(leftText(other), 0);
});

test('covers: every library topic has its own scene, anything else gets the book', () => {
  const topics = ['Kids', 'World', 'Art', 'Sport', 'Politics', 'Travel', 'Daily Life', 'Jobs', 'Science', 'Tech', 'Food', 'People', 'Legends'];
  const own = cover('', 4);
  assert.equal(new Set([own, ...topics.map((c) => cover(c, 4))]).size, topics.length + 1);
  assert.equal(cover(' kids ', 4), cover('Kids', 4));
  for (const odd of ['My diary', 'toString', '<script>']) assert.equal(cover(odd, 4), own);
  assert.equal(new Set([0, 1, 2, 3].map((id) => cover('Kids', id))).size, 4, 'texts of one topic differ');
});

test('theme colours: text contrast is at least 4.5:1 in both themes', () => {
  const css = readFileSync(new URL('../src/brand/tokens.css', import.meta.url), 'utf8');
  const read = (block: string) => Object.fromEntries([...block.matchAll(/--([\w-]+):\s*(#[0-9a-f]{6})/g)].map((m) => [m[1], m[2]]));
  const [light, dim] = css.split(":root[data-theme='dim']").map(read);
  const lum = (hex: string) => {
    const [r, g, b] = [1, 3, 5].map((i) => parseInt(hex.slice(i, i + 2), 16) / 255).map((c) => (c <= 0.04045 ? c / 12.92 : ((c + 0.055) / 1.055) ** 2.4));
    return 0.2126 * r + 0.7152 * g + 0.0722 * b;
  };
  const ratio = (a: string, b: string) => (Math.max(lum(a), lum(b)) + 0.05) / (Math.min(lum(a), lum(b)) + 0.05);
  const pages = ['paper', 'surface', 'paper-warm'];
  const pairs = [
    ...['ink', 'ink-soft', 'ink-mute', 'accent', 'indigo', 'lv1', 'lv2', 'lv3', 'streak', 'vermillion'].flatMap((c) => pages.map((p) => [c, p])),
    ...['st0', 'st1', 'st2', 'st3', 'st4', 'st5'].map((s) => ['ink', s]),
    ['paper', 'accent'], ['paper', 'accent-pressed'], ['paper', 'ink'], ['on-saffron', 'saffron'], ['error-ink', 'error-bg'], ['warn-ink', 'warn-bg'], ['warn-ink', 'warn-chip'],
  ];
  for (const [name, theme] of Object.entries({ light, dim: { ...light, ...dim } }))
    for (const [text, back] of pairs) assert.ok(ratio(theme[text], theme[back]) >= 4.5, `${name}: ${text} on ${back} is ${ratio(theme[text], theme[back]).toFixed(2)}`);
});

const idToken = (claims: object) => `x.${Buffer.from(JSON.stringify(claims)).toString('base64url')}.x`;
const good = { iss: 'https://accounts.google.com', aud: 'me', exp: 2000, email: 'An@Gmail.com', email_verified: true, name: 'Nguyễn An' };

test('Google sign-in accepts only a current token for this app with an address Google hosts', () => {
  assert.deepEqual(googleProfile(idToken(good), 'me', 1000), { email: 'an@gmail.com', name: 'Nguyễn An' });
  assert.equal(googleProfile(idToken({ ...good, name: undefined }), 'me', 1000)?.name, 'an');
  assert.equal(googleProfile(idToken({ ...good, email: 'a@school.vn', hd: 'school.vn' }), 'me', 1000)?.email, 'a@school.vn');
  for (const bad of [{ aud: 'other' }, { iss: 'https://evil.example' }, { exp: 999 }, { email_verified: false }, { email: 'a@outlook.com' }, { email: undefined }])
    assert.equal(googleProfile(idToken({ ...good, ...bad }), 'me', 1000), null, JSON.stringify(bad));
  assert.equal(googleProfile('garbage', 'me', 1000), null);
});

test('Google addresses and in-app browsers', () => {
  assert.match(authUrl('me', 'https://a.example/auth/google/callback', 's1'), /client_id=me&redirect_uri=https%3A%2F%2Fa\.example.*&state=s1/);
  assert.equal(tokenUrl('http://127.0.0.1:4999/token'), 'http://127.0.0.1:4999/token');
  for (const u of [undefined, 'https://evil.example/token', 'http://127.0.0.1.evil.example:80/']) assert.equal(tokenUrl(u), TOKEN_URL);
  for (const ua of ['Mozilla/5.0 Zalo iOS/1', 'Mozilla/5.0 [FBAN/MessengerForiOS;]', 'Mozilla/5.0 [FB_IAB/Orca-Android;]']) assert.equal(isInAppBrowser(ua), true, ua);
  assert.equal(isInAppBrowser('Mozilla/5.0 (iPhone) Version/18.0 Mobile Safari/604.1'), false);
});

import { keyOf, parseParagraph as arabic, gapSplit as gap } from '../src/lib/tokenize.ts';
import { byteRange, cut, followBy, isStoredRecording, lineAt, lineEnd, lineStep, nextSpeed, parseCues, playFrom, resumeAt, savedSpeed, toQueue, parseWords, wordAt } from '../src/lib/player.ts';
import { canSpeak } from '../src/lib/voices.ts';

test('Arabic: words are split, and vowel marks do not make a different word', () => {
  const [first, second] = arabic('هَلْ هُوَ هُنَا؟ نَعَمْ.', 'ar');
  assert.deepEqual(first.filter((t) => t.word).map((t) => keyOf(t.w)), ['هل', 'هو', 'هنا']);
  assert.ok(second);
  assert.equal(gap('هُوَ هُنَا', 'هنا')![1], 'هُنَا');
});

test('player: the line being heard, and where it ends', () => {
  assert.deepEqual([0, 2, 9, 99].map((t) => lineAt([1, 4, 9], t)), [0, 0, 2, 2]);
  assert.deepEqual([lineEnd([1, 4], 0), lineEnd([1, 4], 1)], [4, Infinity]);
  assert.deepEqual([parseCues('[0,1.5]'), parseCues(''), parseCues('["a"]'), parseCues('{}')], [[0, 1.5], [], [], []]);
});

test('player: the word being heard, and word times that do not fit the text', () => {
  assert.deepEqual(parseWords('[[0,1,5,2],[]]', 2), [[0, 1, 5, 2], []]);
  for (const bad of ['', '{}', 'null', '[[0,1]]', '[[0,1],[0]]', '[[0,1],["0",1]]', '[[0,1],5]']) assert.deepEqual(parseWords(bad, 2), [], bad);
  assert.deepEqual([0, 0.96, 1.5, 2, 3, 99].map((t) => wordAt([0, 1, 5, 2, -1, 3], t)), [-1, 0, 0, 5, -1, -1]);
  assert.equal(wordAt([], 1), -1);
});

test('player: parts of a recording', () => {
  assert.deepEqual(['bytes=0-1', 'bytes=5-', 'bytes=-4', 'bytes=8-99'].map((h) => byteRange(h, 10)), [[0, 1], [5, 9], [6, 9], [8, 9]]);
  assert.deepEqual([null, 'bytes=-', 'bytes=20-', 'items=1-2'].map((h) => byteRange(h, 10)), [null, null, null, null]);
});

test('player: part of a file, whatever pieces it arrives in', async () => {
  const bytes = Uint8Array.from({ length: 10 }, (_, i) => i);
  for (const size of [1, 3, 10]) {
    const pieces = Array.from({ length: Math.ceil(10 / size) }, (_, i) => bytes.subarray(i * size, (i + 1) * size));
    for (const [from, to] of [[0, 1], [2, 7], [9, 9], [0, 9]]) {
      const got = await new Response(ReadableStream.from(pieces).pipeThrough(cut(from, to) as any) as any).arrayBuffer();
      assert.deepEqual([...new Uint8Array(got)], [...bytes.subarray(from, to + 1)], `${size}: ${from}-${to}`);
    }
  }
});

test('player: what a recording does next', () => {
  const cues = [1, 4, 9];
  assert.deepEqual([lineStep(cues, 0, 5, false), lineStep(cues, 2, 99, false)], [1, 2], 'runs on into the next line');
  assert.deepEqual([lineStep(cues, 0, 3.9, true), lineStep(cues, 0, 3.95, true), lineStep(cues, 2, 99, true)], [0, null, 2], 'sentence mode stops at the end of its line');
  assert.equal(resumeAt(cues, 1, 6), 6, 'goes on where it was');
  assert.deepEqual([resumeAt(cues, 1, 2), resumeAt(cues, 0, 3.95), resumeAt(cues, 2, Infinity), resumeAt([], 0, Infinity)], [4, 1, 9, 0], 'else from the start of the line');
});

test('player: which lines are played and queued', () => {
  assert.deepEqual([playFrom(7, true, false), playFrom(7, true, true), playFrom(7, false, false)], [0, 7, 7]);
  assert.deepEqual([toQueue(0, 3, false), toQueue(2, 3, false), toQueue(0, 3, true)], [[0, 1], [2], [0]]);
});

test('player: speed', () => {
  assert.deepEqual([1, 1.15, 0.7, 0.85, 3].map(nextSpeed), [1.15, 0.7, 0.85, 1, 1]);
  assert.deepEqual(['0.85', '2', null, 'x'].map(savedSpeed), [0.85, 1, 1, 1]);
});

test('player: the text moves only when the line is off screen', () => {
  const view = { top: 100, bottom: 500 };
  const line = (top: number, bottom: number) => followBy({ top, bottom }, view);
  assert.deepEqual([line(100, 130), line(470, 500)], [0, 0], 'visible');
  assert.deepEqual([line(480, 510), line(40, 70)], [380, -60], 'partly below, above');
  assert.deepEqual([line(120, 900), line(400, 1200)], [0, 300], 'taller than the screen');
});

test('device voice: none for the language', () => {
  assert.deepEqual([canSpeak(true, 5, 1), canSpeak(true, 5, 0), canSpeak(true, 0, 0), canSpeak(false, 0, 0)], [true, false, true, false]);
});

test('stored recordings cannot be asked for directly', () => {
  for (const p of ['/recordings/en/01.mp3', '/%72ecordings/a.mp3', '//Recordings/a.mp3', '/%']) assert.ok(isStoredRecording(p), p);
  for (const p of ['/audio/en/01.mp3', '/', '/read/3']) assert.ok(!isStoredRecording(p), p);
});

import { STEPS, answer, mustSetUp, offered, place, stepAt } from '../src/lib/welcome.ts';
import { FLAGS } from '../src/lib/flags.ts';

test('first-time setup: the steps and the way through them', () => {
  assert.deepEqual([undefined, 'learning', 'meaning', 'goal', 'app', 'xx'].map(stepAt), ['app', 'learning', 'meaning', 'goal', null, null]);
  assert.deepEqual(place('app'), { n: 1, back: undefined, next: '/welcome/learning' });
  assert.deepEqual(place('learning'), { n: 2, back: '/welcome', next: '/welcome/meaning' });
  assert.deepEqual(place('goal'), { n: STEPS.length, back: '/welcome/meaning', next: '/' });
});

test('first-time setup: languages on offer, the likely meanings first', () => {
  assert.deepEqual(offered('app', { learning: 'en', meaning: '' }), Object.keys(LANGS));
  assert.deepEqual(offered('learning', { learning: 'en', meaning: '' }), LEARN);
  assert.deepEqual(offered('goal', { learning: 'en', meaning: '' }), []);
  const meanings = offered('meaning', { learning: 'es', meaning: 'ru' });
  assert.equal(meanings[0], 'ru');
  assert.deepEqual([...meanings].sort(), LEARN.filter((l) => l !== 'es').sort());
});

test('first-time setup: only offered answers are stored', () => {
  const user = { ui_lang: 'en', learning: 'en', meaning: 'vi' } as const;
  assert.deepEqual(answer('app', 'id', user), { ui_lang: 'id' });
  assert.deepEqual(answer('learning', 'es', user), { learning: 'es', meaning: 'en' }, 'meanings follow the app');
  assert.deepEqual(answer('learning', 'en', user), { learning: 'en', meaning: '' });
  assert.deepEqual(answer('meaning', 'ru', user), { meaning: 'ru' });
  assert.deepEqual(answer('goal', '30', user), { daily_goal: 30, welcomed: 1 });
  for (const [step, bad] of [['app', 'es'], ['learning', 'toString'], ['learning', null], ['meaning', 'en'], ['meaning', 'xx'], ['goal', '25'], ['goal', null]] as const)
    assert.equal(answer(step, bad, user), null, `${step}=${bad} refused`);
});

test('first-time setup: every page leads to it until it is done', () => {
  const fresh = { welcomed: 0 };
  for (const path of ['/', '/words', '/read/5', '/account', '/admin', '/login', '/welcomes']) assert.equal(mustSetUp(fresh, path), true, path);
  for (const path of ['/welcome', '/welcome/goal', '/api/words', '/audio/a.mp3', '/logout', '/privacy', '/about']) assert.equal(mustSetUp(fresh, path), false, path);
  assert.equal(mustSetUp({ welcomed: 1 }, '/'), false);
  assert.equal(mustSetUp(null, '/'), false);
});

test('flags: one for every language', () => {
  assert.equal(new Set(LEARN.map((l) => FLAGS[l])).size, LEARN.length);
});

import { openAt, pageAt, savePlace, sentenceOn, viewFor } from '../src/lib/pages.ts';
import { axisOf, letGo, swipeStep } from '../src/lib/gesture.ts';
import { heard } from '../src/lib/player.ts';
import { isTheme } from '../src/lib/prefs.ts';

test('pages: phones turn pages unless scrolling was chosen; computers scroll', () => {
  assert.deepEqual([viewFor(false, null), viewFor(false, 'scroll'), viewFor(false, 'x'), viewFor(true, 'pages')], ['pages', 'scroll', 'pages', 'scroll']);
});

test('pages: which page, and which sentence stands for it', () => {
  assert.deepEqual([pageAt(0, 390), pageAt(389, 390), pageAt(389.6, 390), pageAt(-5, 390), pageAt(800, 390), pageAt(9, 0)], [0, 0, 1, 0, 2, 0]);
  // Sentence 3 is so long that nothing starts on page 2; page 4 is the finishing page.
  const pages = [0, 0, 1, 1, 3];
  assert.deepEqual([0, 1, 2, 3, 4].map((p) => sentenceOn(pages, p)), [0, 2, 3, 4, 4]);
  assert.equal(sentenceOn([], 0), 0);
});

test('pages: the place is kept as a sentence; old ones were a share of the text', () => {
  assert.equal(openAt(savePlace(7), 20), 7);
  assert.deepEqual(['0.5', '1', '0', null, 'x', 's99', 's-1'].map((r) => openAt(r, 21)), [10, 20, 0, 0, 0, 0, 0]);
  assert.equal(openAt('s1', 0), 0, 'a text without sentences');
});

test('gestures: direction, and what letting go does', () => {
  assert.deepEqual([axisOf(3, 4), axisOf(12, 4), axisOf(-4, 12)], [null, 'x', 'y']);
  assert.deepEqual([letGo(150, 0, 400), letGo(-150, 0, 400), letGo(50, 0, 400)], [1, -1, 0], 'far enough, or back');
  assert.deepEqual([letGo(20, 0.9, 400), letGo(-20, -0.9, 400), letGo(300, -0.9, 400)], [1, -1, 0], 'a flick, and one that takes it back');
  assert.deepEqual([swipeStep(-1, false), swipeStep(1, false), swipeStep(-1, true), swipeStep(0, false)], [1, -1, -1, 0]);
});

test('player: how far a recording is', () => {
  assert.deepEqual(heard([0, 4], 1, 6, 8), { whole: 0.75, line: 0.5 });
  assert.deepEqual(heard([0, 4], 0, 1, NaN), { whole: 0, line: 0 }, 'length not known yet');
});

test('only the two themes are stored', () => assert.deepEqual(['dim', 'light', 'x', null].map(isTheme), [true, true, false, false]));

import { bubbleAt, offers } from '../src/lib/sheet.ts';

test('bubble: above the word, inside the screen, below when there is no room', () => {
  const area = { left: 0, right: 360, top: 66, bottom: 640 };
  const at = (left: number, top: number) => bubbleAt({ left, right: left + 50, top, bottom: top + 30 }, { width: 120, height: 50 }, area);
  assert.deepEqual(at(150, 300), { left: 115, top: 244 });
  assert.deepEqual([at(0, 300).left, at(310, 300).left], [10, 230], 'kept off both edges');
  assert.equal(at(150, 100).top, 136, 'below a word right under the top bar');
});

test('meanings on offer: each once, without the chosen one, three at most', () => {
  assert.deepEqual(offers(['go', 'Đi', 'đi', 'chạy', ''], 'đi '), ['go', 'chạy']);
  assert.deepEqual(offers(['a', 'b', 'c', 'd'], 'x'), ['a', 'b', 'c']);
});

import { addAnswer, chosenWord } from '../src/lib/sheet.ts';

test('a chosen word: what it starts with and what the dictionary adds', () => {
  const c = chosenWord('Went', 'He went home.', false, '');
  assert.deepEqual([c.term, c.savable, c.meaning, c.found, c.state], ['went', true, '', [], 'asking']);
  addAnswer(c, { vi: 'đi', alts: ['rời'] });
  assert.deepEqual([c.meaning, c.found, c.state], ['đi', ['đi', 'rời'], 'done']);
  const own = chosenWord('went', '', false, 'đã đi');
  addAnswer(own, { vi: 'đi' });
  assert.deepEqual([own.meaning, own.found], ['đã đi', ['đã đi', 'đi']], 'the student’s own meaning stays');
  addAnswer(own, null);
  assert.equal(own.meaning, 'đã đi');
  assert.deepEqual([chosenWord('a b', '', true, '').savable, chosenWord('a b c d e f', '', false, '').savable], [false, false]);
});

import { around, baseLine, isSettled, lean, progress, putBack } from '../src/lib/cards.ts';

test('flashcards: the count, and a card whose answer was not saved comes next', () => {
  assert.deepEqual([progress(20, 20), progress(16, 20), progress(0, 20)], [{ at: 1, done: 0 }, { at: 5, done: 0.2 }, { at: 20, done: 1 }]);
  assert.equal(progress(0, 0).done, 1);
  assert.deepEqual(putBack(['b', 'c'], 'a'), ['b', 'a', 'c']);
  assert.deepEqual(putBack([], 'a'), ['a']);
  assert.deepEqual([200, 404, 409, 400, 401, 500].map(isSettled), [true, true, true, false, false, false]);
});

test('flashcards: the card leans with the finger', () => {
  assert.deepEqual(lean(0, 300), { angle: 0, sure: 0 });
  assert.deepEqual(lean(150, 300), { angle: 6, sure: 1 });
  assert.deepEqual(lean(-900, 300), { angle: -12, sure: 1 });
  assert.equal(lean(-45, 300).sure, 0.5);
});

test('flashcards: the term in its sentence, and its base word', () => {
  assert.deepEqual(around('He Went home.', 'went'), ['He ', 'Went', ' home.']);
  assert.equal(around('He left.', 'went'), null);
  assert.deepEqual([baseLine({ parent: 'go', parent_t: 'đi' }), baseLine({ parent: 'go', parent_t: null }), baseLine({ parent: '', parent_t: null })], ['→ go: đi', '→ go', '']);
});

import { CLASS, comesBack, fold, isList, MINE, minutes, OTHER, shelfOf, shelves, stays, step, unfinished } from '../src/lib/library.ts';

const listed = (id: number, category: string, level = 1, owner_id: number | null = null, visibility = 'all') => ({ id, category, level, owner_id, visibility });

test('library: the row of a text', () => {
  assert.equal(shelfOf(listed(1, 'Kids', 1, 7, 'private'), 7), MINE);
  assert.equal(shelfOf(listed(1, 'Kids', 1, 8), 7), 'Kids', "someone else's shared text");
  assert.equal(shelfOf(listed(1, 'Kids', 1, null, 'classes'), 7), CLASS);
  assert.equal(shelfOf(listed(1, ''), 7), OTHER);
});

test('library: own and class texts first, then easy topics, texts without a topic last', () => {
  const rows = shelves([listed(9, ''), listed(8, 'World', 3), listed(7, 'Art', 1), listed(6, 'Art', 3), listed(5, 'Kids'), listed(4, 'World', 1), listed(3, 'Kids'), listed(2, '', 0, null, 'classes'), listed(1, 'Odd', 0), listed(0, 'x', 1, 7)], 7);
  assert.deepEqual(rows.map((r) => r.key), [MINE, CLASS, 'Kids', 'Art', 'World', 'Odd', OTHER], 'the easiest topic first, then by name');
  assert.deepEqual(rows[2].texts.map((x) => x.id), [5, 3], 'texts keep their order');
  assert.deepEqual(shelves([], 7), []);
  assert.deepEqual(shelves([listed(1, 'toString')], 7).map((r) => r.key), ['toString']);
});

test('library: continue reading, and the minutes', () => {
  const at = (opened_at: number | null, finished_at: number | null = null) => ({ opened_at, finished_at });
  assert.deepEqual(unfinished([at(null), at(5), at(9, 10), at(7)]), at(7));
  assert.equal(unfinished([at(null), at(9, 10)]), undefined);
  assert.deepEqual([0, 600, 6000].map(minutes), [1, 1, 10]);
});

test('library: search without capitals and accents, together with topic and level', () => {
  assert.equal(fold('Tết Đến'), 'tet den');
  assert.equal(fold(' <b>"It\'s"</b> '), 'b it s b', 'nothing left that HTML could read');
  assert.equal(fold('أَنَا'), fold('انا'), 'Arabic with or without marks');
  const card = { topic: 'Kids', level: '1', words: fold('Kids 34: Happy Tết! Kids') };
  const pick = (find = '', topic = '', level = '') => ({ find, topic, level });
  for (const yes of [pick(), pick('tet'), pick(' TẾT  happy '), pick('kid', 'Kids', '1')]) assert.ok(stays(card, yes), JSON.stringify(yes));
  for (const no of [pick('tet moon'), pick('', 'World'), pick('', '', '2')]) assert.ok(!stays(card, no), JSON.stringify(no));
  assert.deepEqual([pick(), pick('', '', '2'), pick('  '), pick('a'), pick('', 'Kids')].map(isList), [false, false, false, true, true]);
});

test('library: a list is one step deeper, and is kept when coming back', () => {
  assert.deepEqual([step(false, true, false), step(true, true, true), step(false, false, false)], ['in', 'none', 'none']);
  assert.deepEqual([step(true, false, true), step(true, false, false)], ['out', 'none'], 'never goes back past the library');
  assert.deepEqual([comesBack(true, 'navigate'), comesBack(false, 'reload'), comesBack(false, 'back_forward')], [true, true, true]);
  assert.deepEqual([comesBack(false, 'navigate'), comesBack(false)], [false, false]);
});

import { asPublished, print, storyLines, storyNumber } from '../src/lib/stories.ts';
import { PRINTS } from '../src/lib/story-prints.ts';

test('stories: a line is translated by the same line, only while both stories are as published', () => {
  assert.deepEqual([storyNumber('24. The Flat Tire', 'Everyday Stories'), storyNumber('24. The Flat Tire', 'Food'), storyNumber('Flat', 'Everyday Stories')], [24, 0, 0]);
  const story = (lang: 'en' | 'es', body: string, title = '1. X') => ({ title, body, category: 'Everyday Stories', lang });
  const [en, es] = [story('en', 'Hello.\n\nYes.\nBye  now.\nYes.'), story('es', 'Hola.\n\nSí.\nAdiós.\nClaro.')];
  const kept = [PRINTS.en[0], PRINTS.es[0]];
  assert.deepEqual([asPublished(en), storyLines(en, es)], [false, {}], 'edited');
  try {
    [PRINTS.en[0], PRINTS.es[0]] = [print(en.body), print(es.body)];
    assert.deepEqual(storyLines(en, es), { 'Hello.': 'Hola.', 'Bye now.': 'Adiós.' }, 'a line with two translations is left out');
    assert.deepEqual(storyLines(en, { ...es, body: `${es.body} ` }), {}, 'the other one edited');
    assert.deepEqual(storyLines(en, { ...es, title: '2. X' }), {}, 'another story');
    assert.deepEqual(storyLines(en, null), {});
  } finally {
    [PRINTS.en[0], PRINTS.es[0]] = kept;
  }
});

import { ownLine, sameWords } from '../src/lib/meanings.ts';
import { glideAt } from '../src/lib/player.ts';

test('stories: a line chosen in the text is found without its outer marks', () => {
  const lines = { 'He wants to ride to school.': 'Bé muốn đạp xe đến trường.', '"What did Coco say?" asked Mr. Silva.': 'A', 'Yes.': 'Vâng.', 'So he is here.': 'B', 'So he is here!': 'C', 'هُوَ يُرِيدُ أَنْ يَذْهَبَ.': 'D' };
  assert.equal(ownLine(lines, 'He wants to ride to school'), 'Bé muốn đạp xe đến trường.');
  assert.equal(ownLine(lines, 'What did Coco say?" asked Mr. Silva'), 'A');
  assert.equal(ownLine(lines, 'هُوَ يُرِيدُ أَنْ يَذْهَبَ'), 'D', 'the last vowel mark stays');
  assert.equal(ownLine(lines, 'Yes.'), 'Vâng.');
  assert.equal(ownLine(lines, 'Yes'), undefined, 'a word is looked up as a word');
  assert.equal(ownLine(lines, 'wants to ride to school'), undefined, 'only a part');
  assert.equal(ownLine(lines, 'So he is here'), undefined, 'two lines, two translations');
});

test('meanings: a sentence chosen without its full stop is still the whole sentence', () => {
  assert.ok(sameWords('He wants to go.', 'He wants to go'));
  assert.ok(!sameWords('He wants to go.', 'He wants'));
  assert.ok(!sameWords('', 'He wants'), 'no line: not in sentence mode');
});

test('player: the slider glides back to the start of the sentence', () => {
  assert.deepEqual([glideAt(0.5, 0.4, 0), glideAt(0.5, 0.4, 1)], [0.5, 0.4]);
  assert.ok(glideAt(0, 1, 0.5) > 0.5, 'quick at first');
});

import { besideLine } from '../src/lib/player.ts';

test('player: the space beside a sentence belongs to it, the text itself does not', () => {
  const box = (left: number, right: number, top: number) => ({ left, right, top, bottom: top + 26 });
  // Two sentences on one row, a third below (for a text with a recording, or an odd layout).
  const boxes = [box(20, 100, 100), box(106, 200, 100), box(20, 80, 160)];
  assert.equal(besideLine(boxes, 260, 110), 1, 'right of the row: its last sentence');
  assert.equal(besideLine(boxes, 5, 110), 0, 'left of it: its first');
  assert.equal(besideLine(boxes, 260, 165), 2);
  assert.equal(besideLine(boxes, 260, 140), 1, 'between rows: the nearer one');
  assert.equal(besideLine(boxes, 103, 110), -1, 'a gap in the text');
  assert.equal(besideLine(boxes, 50, 130), -1, 'just under a word');
  assert.equal(besideLine(boxes, 260, 300), -1, 'too far down');
  assert.equal(besideLine(boxes, 50, 300, true), 2, 'a sliding finger takes the nearest');
  assert.equal(besideLine([], 1, 1, true), -1);
  // The end of one sentence, then two that start on the same row.
  const row = [box(20, 60, 100), { ...box(66, 110, 100), starts: true }, { ...box(116, 200, 100), starts: true }];
  assert.equal(besideLine(row, 260, 110), 1, 'none that starts there is skipped');
  assert.equal(besideLine(row, 5, 110), 0);
  assert.equal(besideLine(row, 260, 110, true), 2, 'a sliding finger: still the nearest');
});

import { inPauses } from '../src/lib/player.ts';
import { nowLearning } from '../src/lib/sheet.ts';

test('player: lines start and stop in the silence between them', () => {
  const cues = inPauses([0.1, 4, 9], [[0, 0.1], [0, 4], [0, 9]]);
  assert.deepEqual(cues, [0, 3.75, 8.75]);
  assert.equal(lineStep(cues, 0, 3.7, true), null, 'stops 0.3 s before the next line is heard');
  assert.equal(resumeAt(cues, 1, 0), 3.75, 'starts before the first word');
  assert.deepEqual(inPauses([1, 4], []), [1, 4], 'pauses not known: as timed');
});

test('panel: a new word that was tapped is learned once its meaning shows', () => {
  const c = { ...chosenWord('bicycle', 'A red bicycle.', false, ''), meaning: 'xe đạp' };
  assert.ok(nowLearning(c, undefined, true));
  assert.ok(!nowLearning(c, 3, true), 'it has a level');
  assert.ok(!nowLearning({ ...c, meaning: '' }, undefined, true), 'no meaning was found');
  assert.ok(!nowLearning(c, undefined, false), 'a phrase that was dragged over');
  assert.ok(!nowLearning({ ...c, savable: false }, undefined, true));
});

import { readdirSync, readFileSync as readBytes } from 'node:fs';
import { framesOf, piece } from '../src/lib/mp3.ts';

test('mp3: every story recording can be cut into lines', () => {
  const dir = 'public/recordings/stories/en/';
  const files = readdirSync(dir).filter((f) => f.endsWith('.mp3'));
  assert.ok(files.length >= 60);
  for (const f of files) assert.ok(framesOf(new Uint8Array(readBytes(dir + f))), f);
  const b = new Uint8Array(readBytes(dir + files[0]));
  const frames = framesOf(b)!;
  assert.deepEqual([frames.size, frames.seconds], [288, 0.024]);
  const [from, to] = piece(frames, 10, 12.4);
  assert.deepEqual([(to - from) / 288, b[from], from % 288 === frames.from % 288], [100, 0xff, true], '2.4 seconds, from the start of a frame');
  assert.equal(piece(frames, 10, Infinity)[1], frames.from + frames.count * 288, 'the last line runs to the end');
  const odd = b.slice();
  odd[frames.from + 5 * 288 + 2] = 0x80; // a frame with another bitrate
  assert.equal(framesOf(odd), null);
  assert.equal(framesOf(new Uint8Array(100)), null, 'not an MP3');
  const frame = (...head: number[]) => framesOf(Uint8Array.from([0xff, ...head, ...Array(1000).fill(0)].slice(0, 384)));
  assert.deepEqual(frame(0xfb, 0x94), { from: 0, size: 384, seconds: 0.024, count: 1 }, 'MPEG-1, 128 kbps, 48 kHz');
  assert.deepEqual(frame(0xe3, 0x84)?.size, 384, 'MPEG-2.5, 64 kbps, 12 kHz');
  assert.equal(frame(0xfb, 0x90), null, '44.1 kHz: the frames are not all alike');
  assert.equal(frame(0xeb, 0x94), null, 'no such version');
});

test('sentences: a new one keeps its opening quote, bracket or dash', () => {
  const same = (list: string[], lang: Learn = 'en') => assert.deepEqual(sentences(list.join(' '), lang), list);
  same(['"The tortoise is slow," he thought.', '"I can sleep."', '(Really!)', 'Yes.']);
  same(['Hola.', '¿Qué tal?', '¡Muy bien!'], 'es');
  same(['„Hallo.“', '„Wie geht es?“'], 'de');
  same(['« Oui. »', '« Où vas-tu ? »', 'Il part.'], 'fr');
  same(['— Да.', '— Нет!', '— Почему?..', 'Не знаю.'], 'ru');
  same(['هل أنت بخير؟', '«نعم.»', 'ذهب۔', 'عاد.'], 'ar');
  same(['Great! 😊', 'Hanoi is old.[1]', 'It is big.']);
  assert.deepEqual(sentences('This is the end.The next one'), ['This is the end.', 'The next one'], 'a lost space');
  const text = '¿Sí? «No.» — 3.5 (¡ay!) ... "Fin."';
  assert.equal(parseParagraph(text, 'es').flat().map((t) => t.w).join(''), text, 'nothing is lost');
});

test('sentences: "he said" after a question stays with it', () => {
  const whole = (text: string, lang: Learn = 'en') => assert.deepEqual(sentences(text, lang), [text]);
  whole('"Where is he?" she asked.');
  whole('"Where is he?" I asked.');
  whole('"Can I use it?" Elena asks.');
  whole('“Cậu chắc chứ?” Noor hỏi.', 'vi');
  whole('„Wo bist du?“, fragte Anna.', 'de');
  whole('« Où vas-tu ? » demande-t-il.', 'fr');
  whole('—¿Qué? —preguntó Ana.', 'es');
  whole('«Где дом?» — спросил он.', 'ru');
  whole('— Що? — запитав він.', 'uk');
  whole('"Kim var orada?" diye sordu.', 'tr');
  assert.deepEqual(sentences('"Where?" Tom looked up.'), ['"Where?"', 'Tom looked up.']);
});

test('sentences: numbers, addresses and abbreviations do not end one', () => {
  const whole = (text: string, lang: Learn = 'en') => assert.deepEqual(sentences(text, lang), [text]);
  whole('It costs 3.50 euros at 9.30 today.');
  whole('1. Buy milk.');
  whole('See www.example.com for more.');
  whole('Prof. Lee likes fruit, e.g. apples, etc. and tea.');
  whole('Am 3. Mai, z. B. im 19. Jahrhundert, bzw. d. h. heute.', 'de');
  whole('А. С. Пушкин жил на ул. Мойка и т. д. и т.п. долго.', 'ru');
  whole('Він жив у м. Київ.', 'uk');
  whole('د. أحمد هنا.', 'ar');
  whole('Il sig. Rossi e la Dott.ssa Bianchi.', 'it');
  whole('Bugün 5. gün.', 'tr');
  whole('Ö. Kaya geldi.', 'tr');
  assert.deepEqual(sentences('I get up at 6 a.m. Then I eat.'), ['I get up at 6 a.m.', 'Then I eat.']);
  assert.deepEqual(sentences('Он умер в 1945 г. Потом был мир.', 'ru'), ['Он умер в 1945 г.', 'Потом был мир.']);
  assert.deepEqual(sentences('Er ist 12. Sie ist 10.', 'de'), ['Er ist 12.', 'Sie ist 10.']);
  assert.deepEqual(sentences('hello. how are you'), ['hello.', 'how are you'], 'typed without capitals');
  assert.deepEqual(sentences('Buy: 1. Milk. 2. Bread.').at(-1), '2. Bread.');
});

import { tidy } from '../src/lib/tidy.ts';

const BOOK = [
  'The old man lived in a small house near the river. Every morning he',
  'walked to the bridge and looked at the boats. One day a boy asked him',
  'why he came. "I am waiting for my brother," he said. The boy sat down',
  'beside him, and they waited together until at last the beauti-',
  'ful evening came.',
];

test('tidy: lines broken by the width of a page are joined', () => {
  const joined = BOOK.join(' ').replace('beauti- ful', 'beautiful');
  assert.equal(tidy(BOOK.join('\r\n'), 'en'), joined);
  const two = tidy(`Chapter 1\n\n${BOOK.join('\n')}\n\n\n\n- one\n- two\n\n${BOOK.join('\n')}`, 'en').split('\n').filter(Boolean);
  assert.deepEqual([two.length, two[0], two[2], two[3]], [5, 'Chapter 1', '- one', '- two'], 'headings and lists stay');
  const vi = 'Ngày xưa có một ông lão sống trong ngôi nhà nhỏ bên sông. Mỗi sáng\nông đi bộ ra cầu và nhìn những con thuyền. Một hôm có một cậu bé hỏi\nông vì sao ông đến đây. Ông nói rằng ông đang đợi em trai của mình ở\nchỗ này.';
  assert.equal(tidy(vi, 'vi'), vi.replaceAll('\n', ' '));
  const ar = 'كان الرجل العجوز يعيش في بيت صغير قرب النهر. وفي كل صباح كان\nيمشي إلى الجسر وينظر إلى القوارب. وفي يوم من الأيام سأله ولد\nلماذا يأتي إلى هنا كل يوم. قال إنه ينتظر أخاه الصغير منذ زمن\nطويل.';
  assert.equal(tidy(ar, 'ar'), ar.replaceAll('\n', ' '));
});

test('tidy: words divided at the end of a line', () => {
  const page = (a: string, b: string) => `Dies ist ein langer Satz, der hier steht. Und noch einer ist hier\nzu lesen, damit die Seite breit ist. Man sieht dann am Ende die ${a}\n${b} und so weiter.`;
  assert.ok(tidy(page('Kin-', 'der'), 'de').includes('die Kinder und'));
  assert.ok(tidy(page('Vor-', 'und Nachnamen'), 'de').includes('Vor- und Nachnamen'));
  assert.ok(tidy(page('anak-', 'anak'), 'id').includes('anak-anak'));
});

test('tidy: poems, songs, dialogues, lists and ordinary texts keep their lines', () => {
  const same = (text: string, lang: Learn = 'en') => assert.equal(tidy(text, lang), text);
  same('Twinkle, twinkle, little star,\nHow I wonder what you are!\n\nUp above the world so high,\nLike a diamond in the sky.');
  same("Shall I compare thee to a summer's day?\nThou art more lovely and more temperate:\nRough winds do shake the darling buds of May,\nAnd summer's lease hath all too short a date;");
  same('i walk alone along the long and empty road tonight\nand all the lights are shining on the water far below\nand every step i take is one step closer to the light\nand no one ever told me there was nowhere left to go'); // long, even lines, no capitals
  same('قفا نبك من ذكرى حبيب ومنزل بسقط اللوى بين الدخول فحومل\nفتوضح فالمقراة لم يعف رسمها لما نسجتها من جنوب وشمأل\nترى بعر الآرام في عرصاتها وقيعانها كأنه حب فلفل', 'ar');
  same('Tom: Where are you going today?\nAnna: To the market. Do you want to come with me?\nTom: Yes, please! I need some bread and milk.');
  same('You need:\n- two eggs\n- some milk from the shop\n1. Mix them.\n2. Wait.');
  same('My friend Linh likes reading. She reads a new book every week.\nHer brother likes football. He plays every day after school with his friends.');
  same('');
});

test('tidy: invisible and odd spaces', () => {
  assert.equal(tidy('\uFEFFOne\u00A0two\t three\u200B.\r\n\r\n\r\n\r\n  Fi\u00ADve \uFB01sh.  ', 'en'), 'One two three.\n\nFive fish.');
  assert.equal(tidy('«\u00A0Oui\u202F!\u00A0» dit-il', 'fr'), '«\u00A0Oui\u202F!\u00A0» dit-il', 'French keeps its hard spaces');
});

test('text form: only a new text is tidied', () => {
  const ctx = { visibility: visibilityOptions(false), classIds: new Set<number>(), foreign: false, current: { visibility: 'private', classIds: [], lang: 'en' as const } };
  const f = new URLSearchParams({ title: 'T', body: BOOK.join('\r\n') });
  assert.equal(parseTextForm(f, { ...ctx, isNew: true }).body.includes('\n'), false);
  assert.equal(parseTextForm(f, { ...ctx, isNew: false }).body, BOOK.join('\n'));
});
