// The "Aa" sheet: text size and pages or scrolling (kept on this device), light or dim (kept in the
// account). Also the ring with today's XP beside it.
import { pullDown } from './drag.ts';
import { computer, layOut, setView, paged } from './pages.ts';
import { recall, remember } from './store.ts';
import type { View } from '../lib/pages.ts';

const $ = (id: string) => document.getElementById(id)!;
const sheet = $('look') as HTMLDialogElement;
const root = document.documentElement;

$('look-open').addEventListener('click', () => {
  mark('view', paged() ? 'pages' : 'scroll');
  mark('theme', root.dataset.theme!);
  sheet.showModal();
});
// A tap outside the sheet lands on the dialog itself.
sheet.addEventListener('click', (e) => (e.target === sheet || (e.target as Element).closest('[data-close]')) && sheet.close());

pullDown(sheet, () => !computer.matches, () => sheet.close());

/** Shows which of a row's choices is on. */
const mark = (row: string, value: string) =>
  sheet.querySelectorAll<HTMLElement>(`[data-${row}]`).forEach((b) => b.setAttribute('aria-pressed', String(b.dataset[row] === value)));

let zoom = Number(recall('zoom')) || 1;
function setZoom(z: number) {
  zoom = Math.min(2, Math.max(0.8, Math.round(z * 10) / 10));
  root.style.setProperty('--zoom', String(zoom));
  $('zoom').textContent = `${Math.round(zoom * 100)}%`;
  remember('zoom', zoom);
}
setZoom(zoom);
for (const [id, by] of [['zoom-out', -0.1], ['zoom-in', 0.1]] as const)
  $(id).addEventListener('click', () => {
    setZoom(zoom + by);
    layOut();
  });

sheet.querySelectorAll<HTMLElement>('[data-view]').forEach((b) =>
  b.addEventListener('click', () => {
    setView(b.dataset.view as View);
    mark('view', b.dataset.view!);
  }),
);

sheet.querySelectorAll<HTMLElement>('[data-theme]').forEach((b) =>
  b.addEventListener('click', () => {
    const theme = b.dataset.theme!;
    root.dataset.theme = theme;
    document.querySelector('meta[name="theme-color"]')?.setAttribute('content', b.dataset.color!);
    mark('theme', theme);
    fetch('/api/theme', { method: 'POST', headers: { 'content-type': 'application/json' }, body: JSON.stringify({ theme }) }).catch(() => {});
  }),
);

// ---- today's XP ------------------------------------------------------------

document.addEventListener('xp', (e) => {
  const { xp, goal } = (e as CustomEvent<{ xp: number; goal: number }>).detail;
  const ring = $('ring');
  ring.style.setProperty('--done', String(Math.min(1, xp / goal)));
  ring.setAttribute('aria-label', `${xp}/${goal} ${ring.dataset.label}`);
});
