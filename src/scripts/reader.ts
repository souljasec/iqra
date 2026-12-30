// The reader's scripts. Each part has its own file:
//   pages.ts  where the reader is in the text      player.ts  reading aloud, sentence mode
//   look.ts   the Aa sheet, today's XP             select.ts  choosing words
//   beside.ts playing from a sentence
//   terms.ts  the chosen word                      bubble.ts, panel.ts  showing it
import './look.ts';
import './select.ts';
import './beside.ts';
import './finish.ts';
import './side.ts';
import { paged } from './pages.ts';
import { note, oneLine } from './player.ts';
import { recall, remember } from './store.ts';
import { config, lookUp } from './terms.ts';

const $ = (id: string) => document.getElementById(id)!;

// Sentence mode's "translate" (player.ts): the translation takes the button's place, which comes
// back for the next line, or to try again.
$('player').addEventListener('translate-line', async (e) => {
  const line = (e as CustomEvent<string>).detail;
  const box = $('line-tr');
  if (box.textContent && $('line-translate').hidden) return; // there already
  $('line-translate').hidden = true;
  box.textContent = '…';
  const j = await lookUp(line);
  if (line !== oneLine()) return; // on another line meanwhile
  box.textContent = j?.vi || config.i18n.failed;
  $('line-translate').hidden = !!j?.vi;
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
