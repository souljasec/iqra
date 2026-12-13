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

/** The line being heard: the last one that has started (the first one before that). */
export const lineAt = (cues: number[], time: number) => Math.max(0, cues.filter((c) => c <= time + 0.05).length - 1);

/** Where a line ends: where the next one starts; the last one runs to the end of the recording. */
export const lineEnd = (cues: number[], i: number) => cues[i + 1] ?? Infinity;

/** The bytes a Range header asks of a file of `size`, both ends included. Null = send it all. */
export function byteRange(header: string | null, size: number): [number, number] | null {
  const m = /^bytes=(\d*)-(\d*)$/.exec(header ?? '');
  if (!m || (!m[1] && !m[2])) return null;
  // "-500" is the last 500 bytes.
  const from = m[1] ? Number(m[1]) : Math.max(0, size - Number(m[2]));
  const to = m[1] && m[2] ? Math.min(Number(m[2]), size - 1) : size - 1;
  return from <= to ? [from, to] : null;
}

/** Whether an address points straight at a stored recording (public/recordings), however it is written. */
export function isStoredRecording(pathname: string): boolean {
  try {
    return decodeURIComponent(pathname).toLowerCase().includes('recordings');
  } catch {
    return true; // not a readable address
  }
}
