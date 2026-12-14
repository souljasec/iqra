// What a finger means (pure; scripts/drag.ts follows it on the screen).

export type Axis = 'x' | 'y';

/** Movement below this is a tap that was not quite still. */
const STILL = 8;
/** A quick flick counts however short it was (px per ms). */
const FLICK = 0.45;

/** The direction a finger has taken, or null while it has hardly moved. */
export function axisOf(dx: number, dy: number): Axis | null {
  if (Math.hypot(dx, dy) < STILL) return null;
  return Math.abs(dx) > Math.abs(dy) ? 'x' : 'y';
}

/**
 * Letting go after dragging `d` px at `speed` px/ms: 1 or -1 when it went far enough (a share of
 * `size`) or was flicked that way, 0 to spring back. A flick against the drag takes it back.
 */
export function letGo(d: number, speed: number, size: number, share = 0.3): -1 | 0 | 1 {
  if (Math.abs(speed) > FLICK) return Math.sign(speed) === Math.sign(d) ? (Math.sign(d) as -1 | 1) : 0;
  return Math.abs(d) > size * share ? (Math.sign(d) as -1 | 1) : 0;
}

/** Steps through the text for a sideways swipe: pulling the next line in. Mirrored for right-to-left. */
export const swipeStep = (way: number, rtl: boolean) => (rtl ? way : -way) || 0;
