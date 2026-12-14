// The last page: marking the text as finished, or not.
import { celebrate } from './celebrate.ts';
import { config } from './terms.ts';

const $ = (id: string) => document.getElementById(id)!;

async function post(url: string, body: unknown) {
  return fetch(url, { method: 'POST', headers: { 'content-type': 'application/json' }, body: JSON.stringify(body) });
}

function showFinished(on: boolean) {
  $('finished-label').hidden = !on;
  $('unfinish').hidden = !on;
  $('finish-actions').hidden = on;
}

$('finish').addEventListener('click', async () => {
  const r = await post('/api/progress', { text_id: config.textId, finished: true });
  if (!r.ok) return;
  showFinished(true);
  await celebrate(config.i18n.textDone, (await r.json()).xp);
});
$('unfinish').addEventListener('click', async () => {
  if ((await post('/api/progress', { text_id: config.textId, finished: false })).ok) showFinished(false);
});
