// The player's decisions, with no sound or DOM.

/** A text's line start times from the database, or none when missing or damaged. */
export function parseCues(json: string): number[] {
  try {
    const v = JSON.parse(json);
    return Array.isArray(v) && v.every((n) => typeof n === 'number') ? v : [];
  } catch {
    return [];
  }
}

const isEntry = (e: unknown): e is number[] => Array.isArray(e) && e.length % 2 === 0 && e.every((n) => typeof n === 'number');

/**
 * A recording's word times from the database, one entry per line: [char, second, char, second, ...].
 * None when missing, damaged or made for another number of lines.
 */
export function parseWords(json: string, lines: number): number[][] {
  try {
    const v = JSON.parse(json);
    return Array.isArray(v) && v.length === lines && v.every(isEntry) ? v : [];
  } catch {
    return [];
  }
}

/** The character of the line at which the word being said starts, or -1 when none is to be marked. */
export function wordAt(entry: number[], time: number): number {
  let char = -1;
  for (let i = 0; i < entry.length && entry[i + 1] <= time + 0.05; i += 2) char = entry[i];
  return char;
}

/**
 * Where to start and stop lines: a moment before the first sound, in the silence between them. Phones
 * wake the speaker late, which cut off first words, and pause late, which let the next line be heard.
 * Only for recordings with word times: their pauses are all known to be longer than 0.39 s.
 */
export const inPauses = (cues: number[], words: number[][]): number[] => (words.length ? cues.map((c) => Math.max(0, c - 0.25)) : cues);

/** The line being heard: the last one that has started (the first one before that). */
export const lineAt = (cues: number[], time: number) => Math.max(0, cues.filter((c) => c <= time + 0.05).length - 1);

/** Where a line ends: where the next one starts; the last one runs to the end of the recording. */
export const lineEnd = (cues: number[], i: number) => cues[i + 1] ?? Infinity;

/**
 * What a playing recording does now: the line to show, or null to stop because sentence mode
 * plays only one line. It stops a moment early, so the next line is never heard.
 */
export const lineStep = (cues: number[], at: number, time: number, one: boolean): number | null =>
  !one ? lineAt(cues, time) : time >= lineEnd(cues, at) - 0.06 ? null : at;

/** Where to play line `i` from: on from the same place when the recording is inside it, else its start. */
export const resumeAt = (cues: number[], i: number, time: number): number =>
  lineAt(cues, time) === i && time < lineEnd(cues, i) - 0.1 ? time : (cues[i] ?? 0);

/** How far a recording is: through the whole of it, and through the line being heard (both 0 to 1). */
export function heard(cues: number[], at: number, time: number, duration: number): { whole: number; line: number } {
  const part = (a: number, b: number) => (b > a ? Math.min(1, Math.max(0, (time - a) / (b - a))) : 0);
  return { whole: part(0, duration), line: part(cues[at] ?? 0, Math.min(lineEnd(cues, at), duration)) };
}

/** Between two places of the slider, `part` (0 to 1) of the way in time: quick at first, soft at the end. */
export const glideAt = (from: number, to: number, part: number): number => from + (to - from) * (1 - (1 - part) ** 3);

/** A piece of a sentence on one row; `starts`: its first piece. */
export type Box = { left: number; right: number; top: number; bottom: number; starts?: boolean };

const away = (v: number, a: number, b: number) => Math.max(a - v, 0, v - b);

/**
 * Which box (a piece of a sentence on one row) a point is beside, or -1. It must be level with the row
 * and clearly outside the text. When several sentences start on that row it is the first of them, so
 * none is skipped. `any`: the nearest one, wherever the point is.
 */
export function besideLine(boxes: Box[], x: number, y: number, any = false): number {
  const dy = boxes.map((b) => away(y, b.top, b.bottom));
  const row = Math.min(...dy);
  if (!any && row > 20) return -1;
  const dx = boxes.map((b, i) => (dy[i] === row ? away(x, b.left, b.right) : Infinity));
  const near = Math.min(...dx);
  const nearest = dx.indexOf(near);
  if (any) return nearest;
  if (near < 10) return -1;
  const first = boxes.findIndex((b, i) => dy[i] === row && b.starts);
  return first >= 0 && first < nearest ? first : nearest;
}

/** The line that playing starts with: the first one again once the whole text has been heard. */
export const playFrom = (at: number, heardAll: boolean, one: boolean) => (heardAll && !one ? 0 : at);

/** The lines to hand to the device voice: one more than is being read, so there is no gap between them. */
export const toQueue = (i: number, count: number, one: boolean): number[] => (one ? [i] : [i, i + 1].filter((n) => n < count));

/** Playing speeds in the order the button goes through them. They multiply the account's speech rate. */
export const SPEEDS = [1, 1.15, 0.7, 0.85];

export const nextSpeed = (speed: number) => SPEEDS[(SPEEDS.indexOf(speed) + 1) % SPEEDS.length];

/** The speed remembered on this device, or normal when there is none (or it no longer exists). */
export const savedSpeed = (raw: string | null) => (SPEEDS.includes(Number(raw)) ? Number(raw) : 1);

/**
 * How far to scroll so the line being heard can be read: not at all while it is on screen, else
 * until it is at the top, as a turned page. A line taller than the screen only needs its start.
 */
export function followBy(line: { top: number; bottom: number }, view: { top: number; bottom: number }): number {
  const fits = line.bottom - line.top <= view.bottom - view.top;
  const seen = line.top >= view.top && (fits ? line.bottom <= view.bottom : line.top < (view.top + view.bottom) / 2);
  return seen ? 0 : line.top - view.top;
}

/** The bytes a Range header asks of a file of `size`, both ends included. Null = send it all. */
export function byteRange(header: string | null, size: number): [number, number] | null {
  const m = /^bytes=(\d*)-(\d*)$/.exec(header ?? '');
  if (!m || (!m[1] && !m[2])) return null;
  // "-500" is the last 500 bytes.
  const from = m[1] ? Number(m[1]) : Math.max(0, size - Number(m[2]));
  const to = m[1] && m[2] ? Math.min(Number(m[2]), size - 1) : size - 1;
  return from <= to ? [from, to] : null;
}

/** Passes on only the bytes `from`..`to` of a stream (both included), so a file is never held in memory whole. */
export function cut(from: number, to: number): TransformStream<Uint8Array, Uint8Array> {
  let pos = 0;
  return new TransformStream({
    transform(chunk, out) {
      const part = chunk.subarray(Math.max(0, from - pos), Math.max(0, to + 1 - pos));
      pos += chunk.length;
      if (part.length) out.enqueue(part);
      if (pos > to) out.terminate();
    },
  });
}

/** Whether an address points straight at a stored recording (public/recordings), however it is written. */
export function isStoredRecording(pathname: string): boolean {
  try {
    return decodeURIComponent(pathname).toLowerCase().includes('recordings');
  } catch {
    return true; // not a readable address
  }
}
