// What a pasted text loses when it is first saved, and above all what it must keep.
import { test } from 'node:test';
import assert from 'node:assert/strict';
import { readFileSync, readdirSync } from 'node:fs';
import { DatabaseSync } from 'node:sqlite';
import { translator } from '../src/lib/i18n.ts';
import { cleanPaste, type Removed } from '../src/lib/junk.ts';
import { LEARN, type Learn } from '../src/lib/languages.ts';
import { withoutMarkup } from '../src/lib/markup.ts';
import { MAX_BODY, parseTextForm, removedList, visibilityOptions } from '../src/lib/text-policy.ts';
import { tidy } from '../src/lib/tidy.ts';

const cleans = (from: string, to: string, removed: Removed, lang: Learn = 'en') => assert.deepEqual(cleanPaste(from, lang), { text: to, removed });
const stays = (text: string, lang: Learn = 'en') => cleans(text, text, {}, lang);
const words = (text: string) => text.match(/[\p{L}\p{M}\p{N}]+/gu) ?? [];

/** The texts that come with the app. */
const TEXTS = (() => {
  const db = new DatabaseSync(':memory:');
  const dir = new URL('../migrations/', import.meta.url);
  for (const f of readdirSync(dir).filter((f) => f.endsWith('.sql')).sort()) db.exec(readFileSync(new URL(f, dir), 'utf8'));
  return db.prepare('SELECT title, body, lang FROM texts ORDER BY id').all() as { title: string; body: string; lang: Learn }[];
})();
const story = (lang: Learn, n: number) => TEXTS.find((t) => t.lang === lang && t.title.startsWith(`${n}. `))!.body;

test('junk: the texts that come with the app do not change at all', () => {
  assert.ok(TEXTS.length >= 800, `${TEXTS.length} texts`);
  for (const t of TEXTS) assert.deepEqual(cleanPaste(t.body, t.lang), { text: t.body, removed: {} }, `${t.lang} ${t.title}`);
});

// ---- Subtitles ----

test('subtitles: SRT becomes sentences, dialogue keeps its lines', () => {
  const srt = `1
00:00:01,000 --> 00:00:03,500
The old man lived in a house

2
00:00:03,600 --> 00:00:05,000
<i>near the</i>
river. He met Mr.

3
00:00:05,100 --> 00:00:07,000 X1:40 X2:600 Y1:20 Y2:50
Smith there.

4
00:00:08,000 --> 00:00:09,000
- Is it 1984?
- No, it is

5
00:00:09,000 --> 00:00:10,000
1985.

6
00:00:11,000 --> 00:00:12,000
[door slams]

7
00:00:12,000 --> 00:00:13,000
ANNA: Three...

8
00:00:13,000 --> 00:00:14,000
{\\an8}two, one!`;
  cleans(srt.replaceAll('\n', '\r\n'), 'The old man lived in a house near the river. He met Mr. Smith there.\n- Is it 1984?\n- No, it is 1985.\n[door slams]\nANNA: Three... two, one!', { code: 2, times: 8 });
});

test('subtitles: WebVTT with its header, notes and marks; who speaks stays', () => {
  const vtt = `WEBVTT - made by hand
Kind: captions
Language: en

NOTE
Checked twice

STYLE
::cue { color: red }

intro
00:01.000 --> 00:03.000 align:start position:0%
<v Anna>Hello <00:00:02.000><c>there.</c>

00:03.000 --> 00:05.000
NOTE the time. We have to leave the house in ten minutes, so please find your shoes.`;
  cleans(vtt, 'intro\n\nAnna: Hello there.\nNOTE the time. We have to leave the house in ten minutes, so please find your shoes.', { times: 2 });
});

test('subtitles: a countdown between cues without numbers stays', () => {
  cleans('00:01.000 --> 00:02.000\n3\n00:02.000 --> 00:03.000\n2\n00:03.000 --> 00:04.000\n1\n00:04.000 --> 00:05.000\nGo!', '3 2 1 Go!', { times: 4 });
  cleans('00:01.000 --> 00:02.000\nThe year was\n\n00:02.000 --> 00:03.000\n1984\n\n00:03.000 --> 00:04.000\nor so.', 'The year was 1984 or so.', { times: 3 });
});

test('subtitles: without full stops (a song, automatic subtitles) each cue keeps its line', () => {
  cleans('1\n00:00:01,000 --> 00:00:02,000\nTwinkle twinkle little star\n\n2\n00:00:03,000 --> 00:00:04,000\nHow I wonder what you are', 'Twinkle twinkle little star\nHow I wonder what you are', { times: 2 });
});

test('subtitles: other languages', () => {
  const srt = (...lines: string[]) => lines.map((l, i) => `${i + 1}\n00:00:0${i},000 --> 00:00:0${i},900\n${l}`).join('\n\n');
  cleans(srt('كان الرجل يعيش', 'في بيت صغير.', 'هل أنت هنا؟', 'نعم.'), 'كان الرجل يعيش في بيت صغير.\nهل أنت هنا؟\nنعم.', { times: 4 }, 'ar');
  cleans(srt('Der alte Mann wohnt im', 'Haus am Fluss.'), 'Der alte Mann wohnt im Haus am Fluss.', { times: 2 }, 'de');
  cleans(srt('Старик жил', 'у реки.', '— Кто там?'), 'Старик жил у реки.\n— Кто там?', { times: 3 }, 'ru');
});

test('subtitles: a video transcript loses the lines that are only a time', () => {
  const said = ['Hello and welcome to my', 'little kitchen in Rome.', 'Today we make bread together.', 'You need flour and some water', 'and a lot of time.', 'Are you ready to start?'];
  const at = ['0:00', '0:03', '0:07', '0:12', '0:16', '0:19'];
  cleans(said.map((s, i) => `${at[i]}\n${s}`).join('\n'), 'Hello and welcome to my little kitchen in Rome.\nToday we make bread together.\nYou need flour and some water and a lot of time.\nAre you ready to start?', { times: 6 });
});

test('times that belong to the text stay', () => {
  stays('The train leaves at 10:30.\n10:30\nWe wait.');
  stays('8:00\nMaths with Mrs. Brown in room 3\n9:00\nEnglish with Mr. Lee in room 4\n10:00\nA long break in the garden\n11:00\nMusic and singing for everybody\n12:00\nLunch in the big hall');
  stays('6:32\nI get up and wash my face.\n7:01\nI have breakfast with my sister.\n7:23\nWe walk to the bus together.\n7:48\nThe bus comes, always late.\n8:03\nSchool starts, and I sit down.');
  stays('10:30 Anna: hi\n10:31 Ben: hello!\n10:31 Anna: are you home?\n10:35 Ben: in 5 minutes');
  stays('0:41\nTom\n0:43\nAnna\n0:47\nBen\n0:52\nLucia\n0:58\nLeo'); // results of a race
  stays('0:03\nTom\n0:04\nAnna\n0:07\nBen\n0:11\nLucia\n0:13\nLeo');
  stays('10:30 --> 11:15\nMaths\n11:15 --> 12:00\nEnglish');
  stays('Paris 10:30 --> Lyon 12:28\nLyon 13:00 --> Nice 17:31');
  stays('Real Madrid 2:1 Barcelona\nRoma 0:0 Lazio\nBayern 3:2 Dortmund');
  stays('WEBVTT is a format for subtitles.\n\nNOTE\nIt is easy to read.');
});

// ---- Pages ----

const PAGES = [
  'The old man lived in a small house near the river. Every morning he\nwalked to the bridge and looked at the boats. One day a boy asked him\nwhy he came. "I am waiting for my brother," he said. The boy sat down\nbeside him, and they waited together until the evening came. Then the\nboy went home, but the old man did not. He stayed there because the',
  'night was warm and the stars were bright. In the morning the boy came\nback with some bread and tea. They ate it slowly. The river was quiet\nand a small boat came round the corner. A man stood in it and waved a\nred hat. The old man stood up. He could not say a word, he only waved\nwith both hands. It was his brother, who had been away for so many',
  'years. The boy smiled and took his basket. He knew that it was time to\ngo. On the way home he thought about his own brother, who was small\nand always wanted to play. He had been angry with him that morning. He\nwalked faster. When he opened the door, his brother was sitting on the\nfloor with a broken toy boat. The boy sat down and mended it for him.',
];
const WHOLE = PAGES.join(' ').replaceAll('\n', ' ');
const paged = (foot: (n: number) => string, first = 1, pages = PAGES) => pages.map((p, i) => `${p}\n${foot(i + first)}`).join('\n');

test('pages: numbers that cut sentences go, and the sentences are whole again', () => {
  for (const foot of [(n: number) => `${n}`, (n: number) => `\n${n}\n`, (n: number) => `- ${n} -`, (n: number) => `${n} / 14`, (n: number) => `Page ${n} of 14`]) cleans(paged(foot, 11), WHOLE, { pages: 3 });
  // Also where each paragraph is one long line.
  cleans(PAGES.map((p, i) => `${p.replaceAll('\n', ' ')}\n\n${i + 1}`).join('\n\n'), WHOLE, { pages: 3 });
});

test('pages: headers and footers beside the numbers go too, the title stays', () => {
  cleans(`The Old House\n\n${paged((n) => `${n}\nThe Old House`)}`, `The Old House\n\n${WHOLE}`, { pages: 3, headers: 3 });
  cleans(paged((n) => `\nThe Old House | ${n}\n`), WHOLE, { headers: 3 });
});

test('pages: "Page 3" says itself what it is, in every language', () => {
  const ended = PAGES.map((p) => `${p.slice(0, p.lastIndexOf('.'))}.`);
  const names: Record<Learn, string> = { en: 'Page', vi: 'Trang', id: 'Halaman', ar: 'صفحة', es: 'Página', fr: 'Page', de: 'Seite', it: 'Pagina', pt: 'Página', tr: 'Sayfa', ru: 'Страница', uk: 'Сторінка' };
  for (const lang of LEARN) assert.deepEqual(cleanPaste(paged((n) => `${names[lang]} ${n}`, 1, ended), lang).removed, { pages: 3 }, lang);
});

test('pages: Arabic, with Arabic numbers', () => {
  const page = ['كان الرجل العجوز يعيش في بيت صغير قرب النهر. وفي كل صباح كان', 'يمشي إلى الجسر وينظر إلى القوارب. وفي يوم من الأيام سأله ولد', 'لماذا يأتي إلى هنا كل يوم. قال إنه ينتظر أخاه الصغير منذ زمن', 'طويل. جلس الولد بجانبه وانتظرا معا حتى المساء. ثم عاد الولد', 'إلى بيته ولكن الرجل العجوز لم يذهب. بقي هناك لأن الليل كان'];
  const pages = ['ثم', 'وقد', 'لما'].map((w) => page.map((l) => `${w} ${l}`).join('\n'));
  const text = pages.map((p, i) => `${p}\n${'١٢٣'[i]}`).join('\n');
  cleans(text, pages.join(' ').replaceAll('\n', ' '), { pages: 3 }, 'ar');
});

test('numbers that belong to the text stay', () => {
  const ended = PAGES.map((p) => `${p.replaceAll('\n', ' ')} end.`);
  stays(ended.map((p, i) => `${i + 1}\n\n${p}`).join('\n\n')); // chapters with only a number
  stays(ended.map((p, i) => `Chapter ${i + 1}\n\n${p}`).join('\n\n'));
  stays(ended.map((p, i) => `${1984 + i}\n${p}`).join('\n'));
  stays(ended.map((p, i) => `${i + 3} / 12\n${p}`).join('\n')); // a diary
  stays('It was the year\n1984\nand nobody knew.');
  stays('3\n2\n1\nGo!');
  stays('3 / 2 / 1');
  stays('1\nthe rain falls down on the empty street and i\n\n2\nwalk alone with the lights of the town and you\n\n3\nare far away in a house by the sea and we\n\n4\nsleep');
  stays('1\nIn the beginning God created the heaven and the earth.\n2\nAnd the earth was without form, and void; and darkness was upon the\n3\nface of the deep.');
  stays('1. Buy milk.\n2. Call Tom.\n3. Sleep.');
  stays('Question 1\nWho is she?\n\nQuestion 2\nWhere is he?\n\nQuestion 3\nWhy?');
  stays('One little duck\n1 little duck went out one day\n2 little ducks went out one day\n3 little ducks went out one day');
  stays('2 eggs\n200 g flour\n1/2 cup of milk\n3 / 4 cup of sugar\n180 °C, 25 minutes');
  stays('Contents\nPage 1\nPage 2\nPage 3\nPage 4');
  stays('12 Garden Street\nLondon N1 9GU\n020 555 0100');
  stays('١\nبسم الله الرحمن الرحيم\n٢\nالحمد لله رب العالمين\n٣\nالرحمن الرحيم', 'ar');
});

test('a chorus always stays, also between numbered verses and labelled pages', () => {
  const chorus = 'Row the boat, row it home';
  const verse = (i: number) => `The river is long and the water is deep, number ${i}\nAnd nobody knows where it goes, my friend, my friend\nWe sing as we go and we never fall asleep\nAnd the song has no beginning and no end, no end`;
  stays([1, 2, 3, 4].map((i) => `${i}\n${verse(i)}\n${chorus}\n${chorus}`).join('\n\n'));
  const pages = [1, 2, 3, 4].map((i) => `${verse(i)}\n${chorus}\nPage ${i}`).join('\n');
  cleans(pages, pages.replace(/\nPage \d/g, ''), { pages: 4 });
  // In a text with real page numbers a refrain is also found elsewhere.
  const refrain = PAGES.map((p, i) => `${chorus}\n${p}\n${i + 1}`).join('\n');
  assert.equal(cleanPaste(`${chorus}\n${chorus}\n${refrain}`, 'en').text.split(chorus).length, 6);
});

// ---- Code ----

test('code: HTML tags and entities go, the words stay', () => {
  cleans('<h1>My day</h1>\n<p class="x">I get <b>up</b> at 7&nbsp;o&#39;clock.</p>\n<p>Tom &amp; Anna<br/>eat 3 m<sup>2</sup> of bread.</p>\n<ul>\n<li>one</li>\n<li>two</li>\n</ul>', "My day\n\nI get up at 7 o'clock.\n\nTom & Anna\neat 3 m² of bread.\n\none\ntwo", { code: 20 });
  cleans('Roses are red<br>\nViolets are blue<br>\n<br>\nSugar is sweet', 'Roses are red\nViolets are blue\n\nSugar is sweet', { code: 3 });
  cleans('<style>p { color: red }</style><script>let a = 1;</script><p>The cat sat on the mat and slept there.</p>', 'The cat sat on the mat and slept there.', { code: 6 });
  cleans('caf&eacute;, &laquo;oui&raquo; et 2 &lt; 3', 'café, «oui» et 2 < 3', { code: 4 }, 'fr');
});

test('code: Markdown marks go, the words stay', () => {
  cleans('# My day\n\nI got up **very early** and read [the news](https://example.com/a_(b) "News").\n\n## Later\n\n![A cat](https://example.com/cat.png)', 'My day\n\nI got up very early and read the news.\n\nLater\n\nA cat', { code: 5 });
});

test('what only looks like code stays', () => {
  stays('3 < 5 and 7 > 2, a * b * c, 2**3**4, snake_case, __init__, x[0] = 5');
  stays('I <3 you! <3 <3 :-> >:( *sighs* **** you');
  stays('#1 in the world\n# 1 hit\nCall #5.');
  stays('# Happy birthday to you\n# Happy birthday to you\n# Happy birthday, dear Anna');
  stays('# la la la #\n\n# la la #');
  stays('# One line alone');
  stays('Use the <p> tag for a paragraph and close it with </p> at the end.');
  stays('To break a line write <br> there, or <br> twice.');
  stays('Write f(x)[1] and f(y)[2], or `<br>` and `<br>`.');
  stays('Write `<b>` before and `</b>` after the word.');
  stays('[laughs](quietly) Yes. [music] <name> <your city> List<String> <b');
  stays('AT&T; Tom & Jerry; R&B; &unknown;');
});

// ---- Footnotes and links ----

test('footnote numbers go', () => {
  cleans('Paris is the capital[1] of France.[2] It is old.[3][4] Many people live there.', 'Paris is the capital of France. It is old. Many people live there.', { notes: 4 });
  cleans('باريس هي عاصمة فرنسا.[١] وهي مدينة قديمة.', 'باريس هي عاصمة فرنسا. وهي مدينة قديمة.', { notes: 1 }, 'ar');
  cleans('The river¹ is long.² It is 5 km² wide.', 'The river is long. It is 5 km² wide.', { notes: 2 });
});

test('other small numbers and brackets stay', () => {
  stays('The room has 20 m² and the box 3 cm³. Is x² + y² = z²?');
  stays('Quadratmeter² und Kubikmeter³', 'de');
  stays('He came (1) and went (2). [laughs] In [2024] he wrote it. [sic]');
  stays('list[1] = 5; list[2] = list[1]. Then x[0].');
  stays('Praise be to God.[1]\nThe Merciful.[2]\nMaster of the Day.[3]');
  stays('One is here.[1] Two is here.[2] Three is here.[3] Four is here.[4] Five is here.[5]');
  stays('God is good. [1] He is great. [2] ﴿١﴾ ﴿٢﴾');
});

test('links: only alone on a line', () => {
  cleans('My day was good.\nhttps://example.com/a?b=1\n\nwww.example.com\n\nThe end.', 'My day was good.\n\nThe end.', { links: 2 });
  stays('See https://example.com for more.');
  stays('You can read it at\nhttps://example.com/x\nand at home.');
  stays('The address is:\nhttps://example.com/x');
  stays('https://example.com/a\nhttps://example.com/b'); // nothing would be left
});

test('nothing is removed when most of the words would go', () => {
  stays('WEBVTT\n\nNOTE\nThis is a long note about how the whole film was made by us\n\n00:01.000 --> 00:02.000\nHello.');
  stays('00:00:01,000 --> 00:00:02,000');
  stays('');
});

// ---- Clean texts wrapped in junk ----

const squeezed = (text: string) => words(text).join(' ');

test('mix: stories as SRT, HTML and Markdown come back whole, in every language', () => {
  for (const lang of LEARN) {
    for (const n of [3, 27, 55]) {
      const body = story(lang, n);
      const lines = body.split('\n').filter(Boolean);
      const cues = lines.flatMap((l) => l.match(/\S.{0,38}\S(?=\s|$)|\S+/gu)!);
      const time = (i: number) => `00:${String(Math.floor(i / 20)).padStart(2, '0')}:${String((i % 20) * 3).padStart(2, '0')},000`;
      const srt = cleanPaste(cues.map((c, i) => `${i + 1}\n${time(i)} --> ${time(i)}\n${c}`).join('\n\n'), lang);
      assert.equal(srt.removed.times, cues.length);
      assert.equal(squeezed(srt.text), squeezed(cues.join(' ')), `${lang} ${n}: no word lost`);
      const ends = srt.text.split('\n').filter((l) => /[.!?…؟:]["'”’»)“]*$/.test(l.trim())).length;
      assert.ok(ends >= srt.text.split('\n').length * 0.9, `${lang} ${n}: whole sentences`);
      const html = cleanPaste(`<div>${body.split('\n\n').map((p) => `<p>${p.split('\n').join('<br>\n')}</p>`).join('\n')}</div>`, lang);
      assert.equal(html.text, body, `${lang} ${n}: HTML`);
      const md = cleanPaste(`# Story\n\n${lines.map((l) => `**${l}**`).join('\n')}`, lang);
      assert.equal(squeezed(md.text), squeezed(`Story ${body}`), `${lang} ${n}: Markdown`);
    }
  }
});

test('mix: stories printed on pages with a header come back whole, in every language', () => {
  for (const lang of LEARN) {
    // One long paragraph, set in lines of a book.
    const text = [3, 27, 55].map((n) => story(lang, n).split('\n\n')[0].replaceAll('\n', ' ')).join(' ');
    const lines: string[] = [];
    for (const w of text.split(' ')) {
      if (!lines.length || lines.at(-1)!.length + w.length > 69) lines.push(w);
      else lines.push(`${lines.pop()} ${w}`);
    }
    const out: string[] = [];
    let page = 0;
    lines.forEach((l, i) => {
      if (i && i % 7 === 0) out.push(`${++page}`, 'IQRA READER');
      out.push(l);
    });
    const { text: got, removed } = cleanPaste(out.join('\n'), lang);

    assert.deepEqual(removed, { pages: page, headers: page }, lang);
    assert.equal(squeezed(got), squeezed(text), `${lang}: no word lost`);
  }
});

test('junk: long and hostile texts take no time', () => {
  const fill = (s: string) => s.repeat(Math.ceil(MAX_BODY / s.length)).slice(0, MAX_BODY);
  const nasty = ['<', '<b', '<b ', '<b>', '<br>\n', '<script>', '&amp;', '&', '**', '**a', '[', '[a](http://', '![](http://a(', '#', '# a\n', '[1]', 'a.[1]', '¹', 'a.¹', '1', '1\n', '1 ', '0:0', '0:01\n', '00:00:01,000 --> ', '00:00:01,000 --> 00:00:02,000\n', '- ', '--', ' ', '\n ', '\u00A0', 'https://a', 'https://a\n', '.', '."', '. ', 'a', 'a\n', 'A: ', '\u0301', '(', '<v ', '{\\', '<c<', '"', 'ا', 'a [', '`<b', '1.', '1,'];
  cleanPaste(story('en', 3), 'en'); // warm
  for (const s of nasty) {
    const start = performance.now();
    cleanPaste(fill(s), 'en');
    const ms = performance.now() - start;
    assert.ok(ms < 150, `${JSON.stringify(s)}: ${ms.toFixed()} ms`);
  }
});

// ---- The form ----

const form = (fields: Record<string, string>, isNew = true) =>
  parseTextForm(new URLSearchParams({ title: 'T', lang: 'en', ...fields }), { visibility: visibilityOptions(false), classIds: new Set(), foreign: false, isNew, current: { visibility: 'private', classIds: [], lang: 'en' } });
const SRT = '1\r\n00:00:01,000 --> 00:00:02,000\r\nHello.';

test('form: a cleaned text is shown first; then the choice is saved to the letter', () => {
  const first = form({ body: SRT });
  assert.deepEqual([first.body, first.original, first.removed], ['Hello.', SRT.replaceAll('\r\n', '\n'), { times: 1 }]);
  const kept = form({ body: 'edited', original: SRT, action: 'original' });
  assert.deepEqual([kept.body, kept.removed], [first.original, {}]);
  const saved = form({ body: `${SRT}\r\n<b>x</b>`, original: SRT, action: 'save' });
  assert.deepEqual([saved.body, saved.removed], [`${first.original}\n<b>x</b>`, {}], 'no second cleaning');
});

test('form: nothing removed, an edited text and one over the limit', () => {
  assert.deepEqual([form({ body: 'Hi.  You.' }).body, form({ body: 'Hi.' }).original], ['Hi. You.', '']);
  const edited = form({ body: SRT, original: 'x', action: 'original' }, false);
  assert.deepEqual([edited.body, edited.original, edited.removed], [SRT.replaceAll('\r\n', '\n'), '', {}]);
  const long = '<b>a</b>'.repeat(MAX_BODY);
  assert.equal(form({ body: long }).body, long);
});

test('form: the note names what was removed, in every interface language', () => {
  assert.equal(removedList({ pages: 3, times: 42 }, translator('en')), 'subtitle times (42), page numbers (3)');
  assert.equal(removedList({}, translator('en')), '');
  for (const lang of ['vi', 'id'] as const) assert.match(removedList({ times: 1, pages: 1, headers: 1, code: 1, notes: 1, links: 1 }, translator(lang)), /^([^(,]+ \(1\)(, |$)){6}$/);
});

test('junk: tidy still does its part on its own', () => {
  assert.equal(cleanPaste(PAGES[0], 'en').text, tidy(PAGES[0], 'en'));
});

test('subtitles: a paragraph that belongs to no cue keeps its place', () => {
  cleans('My film\n\n1\n00:00:01,000 --> 00:00:02,000\nHello, are\n\n2\n00:00:02,000 --> 00:00:03,000\nyou there?\n\nThe end\nof it', 'My film\n\nHello, are you there?\n\nThe end\nof it', { times: 2 });
  cleans('1\n\n00:00:01,000 --> 00:00:02,000\n\nHello there, my\n\n2\n\n00:00:02,000 --> 00:00:03,000\n\nold friend.', 'Hello there, my old friend.', { times: 2 }); // every line apart
});

test('markup: numbered entities, but not those that are no visible character', () => {
  assert.equal(withoutMarkup('caf&#233; &#x1F600; &#8220;hi&#8221;').text, 'café 😀 “hi”');
  const odd = '&#7; &#127; &#xD800; &#x110000; &#9999999;';
  assert.deepEqual(withoutMarkup(odd), { text: odd, count: 0 });
});
