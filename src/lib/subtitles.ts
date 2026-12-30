// The spoken text of a subtitle file (SRT, WebVTT, SBV) or a video transcript (pure). A cue holds as
// much as fits on a screen, so its sentences are put together again. "10:30" in any other text stays.
import type { Learn } from './languages.ts';
import { endsLine } from './tidy.ts';

const CLOCK = '(?:\\d{1,3}:)?\\d{1,2}:\\d{2}[.,]\\d{2,3}'; // with parts of a second: no timetable has those
const RANGE = new RegExp(`^${CLOCK}(?: ?--> ?|,)${CLOCK}(?: (?:align|line|position|size|region|vertical|[XY][12]):\\S+)*$`);
const STAMP = /^(?:(\d{1,2}):)?(\d{1,2}):(\d{2})$/;

const LONGEST = 500; // characters: a line that never ends its sentence is not made longer than this

const seconds = (stamp: string) => {
  const [, h, m, s] = STAMP.exec(stamp)!;
  return Number(h ?? 0) * 3600 + Number(m) * 60 + Number(s);
};

/** Always a line of text between two of them, and enough of it: not a list of results. */
function alternates(lines: string[], at: number[]): boolean {
  const said = at.map((from, i) => lines.slice(from + 1, at[i + 1]).filter(Boolean));
  const all = said.flat();
  return said.slice(0, -1).every((s) => s.length > 0) && all.length <= at.length * 3 && all.join('').length >= at.length * 15;
}

/**
 * The lines of a video transcript that are only a time. A timetable or somebody's day looks much the
 * same, but does not start at 0:00 and go on every few seconds, at uneven times.
 */
function stamps(lines: string[]): number[] {
  const at = lines.flatMap((l, i) => (STAMP.test(l) ? [i] : []));
  if (at.length < 5) return [];
  const times = at.map((i) => seconds(lines[i]));
  const rising = times.every((t, i) => !i || t > times[i - 1]);
  const quick = times[0] < 20 && times.at(-1)! - times[0] <= 15 * (times.length - 1);
  const uneven = times.filter((t) => t % 5).length >= times.length / 2;
  return rising && quick && uneven && alternates(lines, at) ? at : [];
}

/** The numbers of cues: right above a time, after an empty line or counting on from cue to cue. */
function cueNumbers(lines: string[], at: number[]): number[] {
  const number = (i: number) => (/^\d+$/.test(lines[at[i] - 1] ?? '') ? Number(lines[at[i] - 1]) : NaN);
  const isNumber = (i: number) => !lines[at[i] - 2] || number(i) === number(i - 1) + 1 || number(i) === number(i + 1) - 1;
  return at.flatMap((line, i) => (!Number.isNaN(number(i)) && isNumber(i) ? [line - 1] : []));
}

/** The lines from `from` to the next empty line or time. */
function block(lines: string[], from: number): number[] {
  const out = [];
  for (let i = from; lines[i] && !RANGE.test(lines[i]); i++) out.push(i);
  return out;
}

/** What WebVTT writes for the player: its header, notes and styles. */
function vttLines(lines: string[]): number[] {
  if (!/^WEBVTT(?: |$)/.test(lines[0])) return [];
  const head = block(lines, 1).filter((i) => /^[\w-]+[:=]\s?\S/.test(lines[i]));
  const notes = lines.flatMap((l, i) => (!lines[i - 1] && /^(?:NOTE(?: .*)?|STYLE|REGION)$/.test(l) ? block(lines, i) : []));
  return [0, ...head, ...notes];
}

/** Marks inside a cue. Who speaks (<v Anna>) stays. */
const cueText = (line: string) =>
  line
    .replace(/<v(?:\.[\w.-]*)? ([^<>]+)>/g, '$1: ')
    .replace(/<\/?(?:c|v|lang|ruby|rt)(?:[ .][^<>]*)?>|<[\d:.]{5,12}>|\{\\[^{}]*\}/g, '')
    .trim();

/** A new speaker, a sound or a song: always on a line of its own. */
const STARTS_LINE = /^(?:[-–—[(♪♫#*]|\p{Lu}[\p{L}\p{M}. ]{0,24}: )/u;
const ENDS_LINE = /[\])♪♫#]$/;

/** Whether a sentence goes on from one line of a cue to the next. */
function goesOn(line: string, next: string, lang: Learn): boolean {
  if (STARTS_LINE.test(next) || ENDS_LINE.test(line)) return false;
  if (/[-–—]$/.test(line) && /^\p{Lu}/u.test(next)) return false; // interrupted
  return !endsLine(line, next, lang);
}

/** Lines of one stretch of cues, joined into sentences. */
function sentences(said: string[], lang: Learn): string[] {
  const out: string[] = [];
  said.forEach((line, i) => {
    if (i && out.at(-1)!.length < LONGEST && goesOn(said[i - 1], line, lang)) out.push(`${out.pop()} ${line}`);
    else out.push(line);
  });
  return out;
}

/** Without full stops (songs, automatic subtitles) nothing shows where sentences end: lines stay. */
const isPunctuated = (said: string[]) => said.filter((l) => /[.!?…؟۔]["'”’»)]*$/.test(l)).length >= said.length / 4;

/** Lines of cues, or paragraphs that belong to none (a title, a note at the end). */
type Part = { cue: boolean; lines: string[] };

/** `open`: an empty line does not end a cue, as in a transcript, where all is said after its first time. */
function partsOf(lines: string[], times: Set<number>, drop: Set<number>, open: boolean): Part[] {
  const parts: Part[] = [{ cue: false, lines: [] }];
  let cue = false;
  lines.forEach((line, i) => {
    if (times.has(i)) cue = true;
    if (!line) cue &&= open;
    if (!line || times.has(i) || drop.has(i)) return;
    if (parts.at(-1)!.cue !== cue) parts.push({ cue, lines: [] });
    parts.at(-1)!.lines.push(cue ? cueText(line) : line);
  });
  return parts.map((p) => ({ cue: p.cue, lines: p.lines.filter(Boolean) })).filter((p) => p.lines.length);
}

/** The lines, without the empty ones where some program put one after every line of the file. */
function linesOf(text: string): string[] {
  const lines = text.split('\n');
  const ranges = lines.flatMap((l, i) => (RANGE.test(l) ? [i] : []));
  return ranges.length > 1 && ranges.every((i) => !lines[i + 1]) ? lines.filter(Boolean) : lines;
}

/** The text without its times and how many there were, or null when it has none. */
export function withoutTimes(text: string, lang: Learn): { text: string; count: number } | null {
  const lines = linesOf(text);
  const ranges = lines.flatMap((l, i) => (RANGE.test(l) ? [i] : []));
  const at = ranges.length ? ranges : stamps(lines);
  if (!at.length) return null;
  const drop = new Set(ranges.length ? [...cueNumbers(lines, at), ...vttLines(lines)] : []);
  const parts = partsOf(lines, new Set(at), drop, !ranges.length);
  const join = isPunctuated(parts.flatMap((p) => (p.cue ? p.lines : [])));
  const out = parts.map((p) => (p.cue && join ? sentences(p.lines, lang) : p.lines).join('\n'));
  return { text: out.join('\n\n'), count: at.length };
}
