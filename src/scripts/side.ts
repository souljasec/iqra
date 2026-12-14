// Computers: the word panel's width, dragged with the mouse and remembered on this device.
import { recall, remember } from './store.ts';

const root = document.documentElement;
const savedSide = () => Number(recall('side')) || 416;
const setSide = (px: number) => {
  // Panel 300px..60% of the window, and the text always keeps at least ~480px beside the side bar.
  const w = Math.round(Math.max(300, Math.min(px, innerWidth * 0.6, innerWidth - 650)));
  root.style.setProperty('--side', w + 'px');
  return w;
};
setSide(savedSide());
addEventListener('resize', () => setSide(savedSide()));

const resizer = document.querySelector<HTMLElement>('.resizer')!;
resizer.addEventListener('pointerdown', (e) => {
  e.preventDefault();
  resizer.setPointerCapture(e.pointerId);
  resizer.classList.add('drag');
  const move = (ev: PointerEvent) => setSide(innerWidth - ev.clientX);
  const up = (ev: PointerEvent) => {
    remember('side', setSide(innerWidth - ev.clientX));
    resizer.classList.remove('drag');
    resizer.removeEventListener('pointermove', move);
    resizer.removeEventListener('pointerup', up);
  };
  resizer.addEventListener('pointermove', move);
  resizer.addEventListener('pointerup', up);
});
