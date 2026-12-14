// The library: search, topics and level. They only show and hide what the page already has.
import { brand } from '../brand/brand';
import { comesBack, isList, stays, step, type Pick } from '../lib/library.ts';
import { recall, remember } from './store.ts';

const $ = <T extends HTMLElement>(sel: string) => document.querySelector<T>(sel);
const root = $('#library')!;
const input = $<HTMLInputElement>('#find')!;
const clear = $('#clear')!;
const none = $('#none')!;
const filter = $('#filter');
const levelRow = $('#by-level');
const topics = [...document.querySelectorAll<HTMLButtonElement>('#topics [data-topic]')];
const levels = [...document.querySelectorAll<HTMLButtonElement>('#by-level button')];
const rows = [...document.querySelectorAll<HTMLElement>('.shelf')].map((el) => ({
  el,
  count: el.querySelector('.n'),
  cards: [...el.querySelectorAll<HTMLElement>('li')].map((li) => ({
    li,
    card: { topic: el.dataset.topic!, level: li.dataset.level!, words: li.dataset.words! },
  })),
}));

// The level is kept on this device; the topic and the search only until the library is opened anew.
const KEY = `${brand.storagePrefix}.library`;
const known = (buttons: HTMLButtonElement[], value: string, key: 'topic' | 'level') => (buttons.some((b) => b.dataset[key] === value) ? value : '');
let pick: Pick = { topic: '', find: '', level: known(levels, recall('lvl') ?? '', 'level') };

function press(buttons: HTMLButtonElement[], key: 'topic' | 'level', value: string) {
  buttons.forEach((b) => b.setAttribute('aria-pressed', String(b.dataset[key] === value)));
}

/** Shows the texts of a row that stay, and says how many. */
function drawRow({ el, count, cards }: (typeof rows)[number]) {
  cards.forEach(({ li, card }) => (li.hidden = !stays(card, pick)));
  const n = cards.filter(({ li }) => !li.hidden).length;
  el.hidden = !n;
  if (count) count.textContent = String(n);
  return n;
}

function draw() {
  const total = rows.map(drawRow).reduce((a, b) => a + b, 0);
  root.classList.toggle('listing', isList(pick));
  none.hidden = total > 0 || !rows.length;
  clear.hidden = !pick.find;
  filter?.classList.toggle('on', !!pick.level);
  press(topics, 'topic', pick.topic);
  press(levels, 'level', pick.level);
}

function save() {
  remember('lvl', pick.level);
  try {
    sessionStorage.setItem(KEY, JSON.stringify({ topic: pick.topic, find: pick.find }));
  } catch {}
}

function choose(change: Partial<Pick>) {
  const was = isList(pick);
  pick = { ...pick, ...change };
  save();
  const move = step(was, isList(pick), !!history.state?.list);
  if (move === 'in') history.pushState({ list: true }, '');
  draw();
  if (move === 'out') history.back();
  else if (isList(pick)) scrollTo(0, 0);
}

addEventListener('popstate', () => {
  if (history.state?.list || !isList(pick)) return;
  input.value = '';
  pick = { ...pick, topic: '', find: '' };
  save();
  draw();
});

/** The chosen topic in the middle of its row; the page itself stays where it is. */
function centreTopic() {
  const chip = topics.find((b) => b.dataset.topic === pick.topic);
  const row = chip?.parentElement;
  if (!chip || !row) return;
  const [a, b] = [chip.getBoundingClientRect(), row.getBoundingClientRect()];
  row.scrollLeft += a.left + a.width / 2 - b.left - b.width / 2;
}

const showTopic = (topic: string) => {
  choose({ topic });
  centreTopic();
};
topics.forEach((b) => b.addEventListener('click', () => showTopic(b.dataset.topic!)));
document.querySelectorAll<HTMLButtonElement>('.all').forEach((b) =>
  b.addEventListener('click', () => {
    showTopic(b.dataset.topic!);
    topics.find((c) => c.dataset.topic === pick.topic)?.focus({ preventScroll: true }); // "All" itself is gone now
  }),
);
levels.forEach((b) => b.addEventListener('click', () => choose({ level: b.dataset.level! })));

function showLevels(open: boolean) {
  if (!filter || !levelRow) return;
  levelRow.hidden = !open;
  filter.setAttribute('aria-expanded', String(open));
}
filter?.addEventListener('click', () => showLevels(!!levelRow?.hidden));

input.addEventListener('input', () => choose({ find: input.value }));
input.form!.addEventListener('submit', (e) => {
  e.preventDefault();
  input.blur(); // puts the phone's keyboard away
});
clear.addEventListener('click', () => {
  input.value = '';
  choose({ find: '' });
  input.focus();
});

/** Back from a text (or with the browser's own buttons), the list is as it was left. */
function comeBack() {
  const [nav] = performance.getEntriesByType('navigation') as PerformanceNavigationTiming[];
  if (!comesBack(!!root.dataset.left, nav?.type)) return;
  try {
    const old = { topic: '', find: '', ...JSON.parse(sessionStorage.getItem(KEY) ?? '{}') };
    pick = { ...pick, topic: known(topics, old.topic, 'topic'), find: String(old.find) };
  } catch {}
  input.value = pick.find;
}

/** The text just left: into view, and its cover travels to its place in the list. */
function showLeft() {
  const cover = root.dataset.left ? $(`.shelf li[data-id="${root.dataset.left}"]:not([hidden]) .cover`) : null;
  if (!cover) return;
  if (isList(pick)) {
    document.querySelectorAll('.cover.moving').forEach((c) => c.classList.remove('moving'));
    cover.classList.add('moving');
  }
  if (cover.classList.contains('moving')) cover.closest('li')!.scrollIntoView({ block: 'center', inline: 'center' });
}

comeBack();
save();
showLevels(!!pick.level);
draw();
centreTopic();
showLeft();
