// What the phone itself offers while a text is played: a screen that stays on, and the lock screen's
// controls. All optional; a device without them just plays.

let lock: WakeLockSentinel | null = null;
let wanted = false;

/** Null where the phone cannot or will not, as on low battery. */
const ask = async () => (await navigator.wakeLock?.request('screen').catch(() => null)) ?? null;

async function hold() {
  if (!wanted || lock) return;
  lock = await ask();
  lock?.addEventListener('release', () => (lock = null));
  if (!wanted) letGo(); // stopped while asking
}

const letGo = () => lock?.release();

/** Keeps the screen on, or lets it go dark again. */
export function keepAwake(on: boolean) {
  wanted = on;
  if (on) hold();
  else letGo();
}

// The phone takes the lock back when the app is left.
document.addEventListener('visibilitychange', () => document.visibilityState === 'visible' && hold());

export type Remote = Record<'play' | 'pause' | 'previoustrack' | 'nexttrack', () => void>;

/** Title and buttons on the lock screen (recordings only: phones show nothing for the device voice). */
export function lockScreen(title: string, artist: string, actions: Remote) {
  const session = navigator.mediaSession;
  if (!session) return;
  session.metadata = new MediaMetadata({ title, artist, artwork: [{ src: '/brand/icon-512.png', sizes: '512x512', type: 'image/png' }] });
  for (const [name, run] of Object.entries(actions)) session.setActionHandler(name as MediaSessionAction, run);
}
