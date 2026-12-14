// A drag along one direction that follows the finger. The browser keeps the other direction for
// scrolling: the element needs the matching `touch-action` in CSS (pan-y for 'x', pan-x for 'y').
import { axisOf, type Axis } from '../lib/gesture.ts';

type Follow = {
  /** Asked once, when the finger starts moving: false leaves the gesture alone. */
  may?: (e: PointerEvent) => boolean;
  move(d: number): void;
  /** Let go after `d` px at `speed` px/ms. Taken away by the phone: 0 and 0. */
  end(d: number, speed: number): void;
};

class Drag {
  private from: { x: number; y: number } | null = null;
  private going = false;
  private last = { d: 0, at: 0, speed: 0 };
  private el: HTMLElement;
  private axis: Axis;
  private on: Follow;

  constructor(el: HTMLElement, axis: Axis, on: Follow) {
    this.el = el;
    this.axis = axis;
    this.on = on;
    el.addEventListener('pointerdown', (e) => this.down(e));
    el.addEventListener('pointermove', (e) => this.move(e));
    el.addEventListener('pointerup', (e) => this.up(e));
    el.addEventListener('pointercancel', () => this.stop(0, 0));
  }

  private down(e: PointerEvent) {
    if (e.isPrimary && e.button === 0) this.from = { x: e.clientX, y: e.clientY };
  }

  private move(e: PointerEvent) {
    if (!this.from || !e.isPrimary) return;
    if (!this.going) this.begin(e, this.from);
    if (this.going) this.follow(e, this.from);
  }

  private begin(e: PointerEvent, from: { x: number; y: number }) {
    const way = axisOf(e.clientX - from.x, e.clientY - from.y);
    if (!way) return;
    if (way !== this.axis || this.on.may?.(e) === false) return void (this.from = null);
    this.going = true;
    this.last = { d: 0, at: e.timeStamp, speed: 0 };
    this.el.setPointerCapture(e.pointerId);
  }

  private follow(e: PointerEvent, from: { x: number; y: number }) {
    const d = this.axis === 'x' ? e.clientX - from.x : e.clientY - from.y;
    const ms = e.timeStamp - this.last.at;
    if (ms > 0) this.last = { d, at: e.timeStamp, speed: 0.6 * ((d - this.last.d) / ms) + 0.4 * this.last.speed };
    this.on.move(d);
  }

  private up(e: PointerEvent) {
    // A finger that rested before lifting is not a flick.
    this.stop(this.last.d, e.timeStamp - this.last.at > 80 ? 0 : this.last.speed);
  }

  private stop(d: number, speed: number) {
    const was = this.going;
    this.from = null;
    this.going = false;
    if (!was) return;
    swallowClick(this.el);
    this.on.end(d, speed);
  }
}

/** The click that follows a drag is not a tap. */
function swallowClick(el: HTMLElement) {
  const swallow = (e: Event) => {
    e.stopPropagation();
    e.preventDefault();
  };
  el.addEventListener('click', swallow, { capture: true, once: true });
  setTimeout(() => el.removeEventListener('click', swallow, { capture: true }), 60);
}

export const drag = (el: HTMLElement, axis: Axis, on: Follow) => new Drag(el, axis, on);
