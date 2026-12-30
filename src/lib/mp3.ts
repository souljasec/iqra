// Cutting a piece out of an MP3 without decoding it. An MP3 is a row of small frames, each a fixed
// moment of sound; when all have the same size, a time is simply a place in the file.

export type Frames = { from: number; size: number; seconds: number; count: number };

const KBPS_1 = [0, 32, 40, 48, 56, 64, 80, 96, 112, 128, 160, 192, 224, 256, 320];
const KBPS_2 = [0, 8, 16, 24, 32, 40, 48, 56, 64, 80, 96, 112, 128, 144, 160];
const HZ = [44100, 48000, 32000];
/** By the two version bits: MPEG-2.5, none, MPEG-2, MPEG-1. `slower`: what the sampling rates are divided by. */
const VERSIONS = [
  { kbps: KBPS_2, slower: 4, samples: 576 },
  null,
  { kbps: KBPS_2, slower: 2, samples: 576 },
  { kbps: KBPS_1, slower: 1, samples: 1152 },
];

/** The size and length of the frame that starts at `p`, or null when there is none (or none with a fixed size). */
function frameAt(b: Uint8Array, p: number): { size: number; seconds: number } | null {
  const version = VERSIONS[(b[p + 1] >> 3) & 3];
  if (b[p] !== 0xff || (b[p + 1] & 0xe6) !== 0xe2 || !version) return null; // layer III
  const hz = HZ[(b[p + 2] >> 2) & 3] / version.slower;
  const size = ((version.samples / 8) * version.kbps[b[p + 2] >> 4] * 1000) / hz;
  return size > 0 && Number.isInteger(size) ? { size, seconds: version.samples / hz } : null;
}

/** Where the sound starts: after the ID3 tag, whose size is written in seven-bit bytes. */
const afterTag = (b: Uint8Array) => (b[0] === 0x49 && b[1] === 0x44 && b[2] === 0x33 ? 10 + ((b[6] << 21) | (b[7] << 14) | (b[8] << 7) | b[9]) : 0);

/** The frames of an MP3, or null when they are not all alike: then it cannot be cut by time. */
export function framesOf(b: Uint8Array): Frames | null {
  const from = afterTag(b);
  const one = frameAt(b, from);
  if (!one) return null;
  const count = Math.floor((b.length - from) / one.size);
  for (let i = 1; i < count; i++) if (frameAt(b, from + i * one.size)?.size !== one.size) return null;
  return { from, count, ...one };
}

/** The bytes [start, end) that hold the sound between two times. The first frame is only a label. */
export function piece(f: Frames, start: number, end: number): [number, number] {
  const at = (t: number) => f.from + Math.min(f.count, 1 + Math.floor(Math.max(0, t) / f.seconds)) * f.size;
  return [at(start), at(end)];
}
