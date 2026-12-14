// Which way a page change moves (pure). The layout writes the answer on <html data-nav>, and the
// screen transitions in app.css follow it.

export type Nav = 'fwd' | 'back' | 'fade';

/** The bottom tabs: switching between them fades, as no tab is "deeper" than another. */
const TABS = ['/', '/words', '/admin', '/account'];

const clean = (path: string) => path.replace(/\/+$/, '') || '/';

/** The first-time setup comes before the tabs, so it only ever moves forward into the library. */
const SETUP = ['/welcome', '/welcome/learning', '/welcome/meaning', '/welcome/goal'];

/** Steps away from the tabs. "/read/5", "/review" and "/about" are one level below them. */
const depth = (path: string) => (SETUP.includes(path) ? SETUP.indexOf(path) - SETUP.length : TABS.includes(path) ? 0 : path.startsWith('/admin/') ? path.split('/').length - 2 : 1);

/** Deeper slides forward, shallower slides back, the same level fades. */
export function navKind(from: string, to: string): Nav {
  const step = depth(clean(to)) - depth(clean(from));
  return step > 0 ? 'fwd' : step < 0 ? 'back' : 'fade';
}

/** The path of the page the user came from, or '' when it was another site (or none). */
export function cameFrom(referer: string | null, origin: string): string {
  if (!referer || !URL.canParse(referer)) return '';
  const url = new URL(referer);
  return url.origin === origin ? url.pathname : '';
}

/** The text whose reader the user just left: its cover travels back into the list. */
export const leftText = (from: string): number => Number(/^\/read\/(\d+)\/?$/.exec(from)?.[1] ?? 0);
