// The reader's scripts. Each part has its own file:
//   pages.ts  where the reader is in the text      player.ts  reading aloud, sentence mode
//   look.ts   the Aa sheet, today's XP             select.ts  choosing words
//   terms.ts  the chosen word                      bubble.ts, panel.ts  showing it
import './look.ts';
import './select.ts';
import './finish.ts';
import './side.ts';
import { paged } from './pages.ts';
import { note } from './player.ts';
import { recall, remember } from './store.ts';
import { config, lookUp } from './terms.ts';

const $ = (id: string) => document.getElementById(id)!;

// Sentence mode's "translate" (player.ts).
$('player').addEventListener('translate-line', async (e) => {
  const box = $('line-tr');
  box.textContent = '…';
  const j = await lookUp((e as CustomEvent<string>).detail);
  box.textContent = j?.vi ?? config.i18n.failed;
});

// A short message, until the next tap.
document.addEventListener('note', (e) => {
  note((e as CustomEvent<string>).detail);
  addEventListener('pointerdown', () => note(''), { once: true });
});

// Phrases are selected differently since the text has pages: say so once on each phone.
if (paged() && !recall('hinted')) {
  document.dispatchEvent(new CustomEvent('note', { detail: $('note').dataset.hint }));
  addEventListener('pointerdown', () => remember('hinted', 1), { once: true });
}
