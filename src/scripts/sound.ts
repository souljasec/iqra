// The two things that can read a text aloud, behind one set of controls: the device's own voice and
// a recording. Neither knows the page; they report lines and words by number to scripts/player.ts.
import { framesOf, piece, type Frames } from '../lib/mp3.ts';
import { heard, inPauses, lineAt, lineEnd, lineStep, resumeAt, toQueue, wordAt } from '../lib/player.ts';
import type { Learn } from '../lib/languages.ts';
import { utterance } from './voice.ts';

export type Sound = {
  /** Plays from line `i`. `one`: only that line. */
  play(i: number, one: boolean): void;
  pause(): void;
  /** Line `i` is chosen but not played yet. */
  choose(i: number): void;
  setSpeed(speed: number): void;
  /** The line at a part (0 to 1) of the whole recording; null until its length is known. The device voice has no such parts. */
  lineAt?(part: number): number | null;
  /** The part (0 to 1) at which line `i` starts. */
  startOf?(i: number): number;
};

export type Reports = {
  line(i: number): void;
  /** The character of the line being spoken, or -1 for none (recordings with word times). */
  word(char: number): void;
  /** Recordings only: how far through the whole, and through the current line (0 to 1). */
  progress(whole: number, line: number): void;
  /** Silence: paused from outside, or failed. */
  stopped(): void;
  /** Played to the end of the text, or of the one line asked for. */
  ended(): void;
};

/** The device's voice. The next line is always queued before the current one ends, so there is no gap. */
export class DeviceVoice implements Sound {
  private turn = 0; // only utterances of the latest play() may report
  private speed = 1;
  private reading = false;
  private one = false;
  private at = 0;
  private char = 0;
  private held: SpeechSynthesisUtterance[] = []; // Chrome forgets the events of an utterance nobody holds
  private lines: string[];
  private lang: Learn;
  private rate: number;
  private tell: Reports;

  constructor(lines: string[], lang: Learn, rate: number, tell: Reports) {
    this.lines = lines;
    this.lang = lang;
    this.rate = rate;
    this.tell = tell;
  }

  play(i: number, one: boolean) {
    this.one = one;
    this.start(i, 0);
  }

  pause() {
    this.turn++;
    this.reading = false;
    window.speechSynthesis?.cancel();
  }

  choose() {}

  setSpeed(speed: number) {
    this.speed = speed;
    // A voice cannot change speed while speaking: go on from the word it had reached.
    if (this.reading) this.start(this.at, this.char);
  }

  private start(i: number, from: number) {
    this.pause();
    this.reading = true;
    this.at = i;
    this.char = from;
    toQueue(i, this.lines.length, this.one).forEach((n) => this.queue(n, n === i ? from : 0));
  }

  private queue(i: number, from = 0) {
    const u = utterance(this.lines[i].slice(from), this.lang, this.rate * this.speed);
    if (!u) return;
    const mine = this.turn;
    const ifMine = <E>(f: (e: E) => void) => (e: E) => void (mine === this.turn && f(e));
    u.onboundary = ifMine((e: SpeechSynthesisEvent) => this.heard(e, from));
    u.onend = ifMine(() => this.next());
    u.onerror = ifMine(() => this.finish(this.tell.stopped));
    this.held = [...this.held.slice(-2), u];
    speechSynthesis.speak(u);
  }

  private heard(e: SpeechSynthesisEvent, from: number) {
    if (e.name && e.name !== 'word') return; // some voices also report sentences
    this.char = from + e.charIndex;
    this.tell.word(this.char);
  }

  /** A line has been read. The one after it is already being spoken; queue one more behind it. */
  private next() {
    if (this.one || this.at >= this.lines.length - 1) return this.finish(this.tell.ended);
    this.at++;
    this.char = 0;
    this.tell.line(this.at);
    toQueue(this.at, this.lines.length, false).slice(1).forEach((i) => this.queue(i));
  }

  private finish(report: () => void) {
    this.pause();
    report();
  }
}

/**
 * A recording, with the moment each line starts and, for some, each word. Sentence mode plays a line cut
 * out of the file, as a sound of its own: phones that jump or stop a little late would lose its first
 * word and let the next line be heard. A file that cannot be cut is played and stopped by the clock.
 */
export class Recording implements Sound {
  private whole = new Audio();
  private cut = new Audio(); // one line
  private audio = this.whole; // the one of the two in use
  private bytes: ArrayBuffer | null = null;
  private frames: Frames | null = null;
  private cutLine = -1; // the line in `cut`; -1 = to be cut again
  private at = 0;
  private one = false;
  private used = false;
  private said = -1; // the word that is marked; -1 also whenever the page has just unmarked
  private cues: number[];
  private words: number[][];
  private tell: Reports;

  constructor(src: string, cues: number[], words: number[][], tell: Reports) {
    this.cues = inPauses(cues, words);
    this.words = words;
    this.tell = tell;
    this.whole.preload = 'metadata'; // its length; the file itself is fetched below, once
    this.whole.src = src;
    this.load(src);
    for (const a of [this.whole, this.cut]) {
      const ifUsed = (f: () => void) => () => a === this.audio && f();
      a.addEventListener('playing', ifUsed(() => this.frame()));
      a.addEventListener('timeupdate', ifUsed(() => this.check())); // goes on when the screen is off
      a.addEventListener('ended', ifUsed(() => tell.ended()));
      a.addEventListener('pause', ifUsed(() => this.paused()));
    }
  }

  play(i: number, one: boolean) {
    this.used = true;
    this.one = one;
    this.at = i;
    this.said = -1;
    if (one && this.frames) this.toLine(i);
    else this.toWhole(i);
    this.audio.play().catch((e) => e?.name !== 'AbortError' && this.paused()); // aborted: another line was asked for
  }

  pause() {
    this.audio.pause();
  }

  choose(i: number) {
    const goOn = this.audio === this.cut && !this.cut.paused;
    this.at = i;
    this.said = -1;
    this.cutLine = -1;
    this.whole.currentTime = this.cues[i] ?? 0;
    if (goOn) this.play(i, true);
  }

  setSpeed(speed: number) {
    for (const a of [this.whole, this.cut]) {
      a.defaultPlaybackRate = speed; // a newly loaded file starts with this one
      a.playbackRate = speed;
    }
  }

  lineAt(part: number) {
    return this.whole.duration ? lineAt(this.cues, part * this.whole.duration) : null;
  }

  startOf(i: number) {
    return heard(this.cues, i, this.cues[i] ?? 0, this.whole.duration).whole;
  }

  /** The other of the two sounds; the one before must not go on. */
  private use(a: HTMLAudioElement) {
    if (a === this.audio) return;
    const before = this.audio;
    this.audio = a;
    before.pause();
  }

  private toWhole(i: number) {
    this.use(this.whole);
    const { whole } = this;
    const from = resumeAt(this.cues, i, whole.ended ? Infinity : whole.currentTime);
    if (from !== whole.currentTime) whole.currentTime = from;
  }

  /** Line `i` on its own; the same one again goes on where it was paused. */
  private toLine(i: number) {
    this.use(this.cut);
    if (this.cutLine === i) return;
    this.cutLine = i;
    URL.revokeObjectURL(this.cut.src);
    this.cut.src = URL.createObjectURL(new Blob([this.bytes!.slice(...piece(this.frames!, this.cues[i], lineEnd(this.cues, i)))], { type: 'audio/mpeg' }));
  }

  /** The whole file, kept by the browser: moving around in it then never waits for the network. */
  private async load(src: string) {
    const r = await fetch(src).catch(() => null);
    if (!r?.ok) return; // the plain address may still work
    this.bytes = await r.arrayBuffer().catch(() => null);
    if (!this.bytes) return;
    this.frames = framesOf(new Uint8Array(this.bytes));
    if (!this.used) this.whole.src = URL.createObjectURL(new Blob([this.bytes], { type: r.headers.get('content-type') ?? 'audio/mpeg' }));
  }

  /** The time in the whole recording. */
  private now() {
    return this.audio.currentTime + (this.audio === this.cut ? this.cues[this.at] : 0);
  }

  /** Every screen frame, so the highlight is exact. */
  private frame() {
    if (this.audio.paused) return;
    this.check();
    requestAnimationFrame(() => this.frame());
  }

  private check() {
    if (this.audio.paused || this.audio.seeking) return;
    this.report();
    if (this.audio === this.whole) this.step();
    this.sayWord();
  }

  /** On to the next line, or a stop at the end of the only one. A line on its own ends by itself. */
  private step() {
    const line = lineStep(this.cues, this.at, this.now(), this.one);
    if (line === null) {
      this.audio.pause();
      this.tell.ended();
    } else if (line !== this.at) {
      this.at = line;
      this.said = -1;
      this.tell.line(line);
    }
  }

  /** Tells the word only when it changes. */
  private sayWord() {
    if (this.audio.paused) return;
    const char = wordAt(this.words[this.at] ?? [], this.now());
    if (char === this.said) return;
    this.said = char;
    this.tell.word(char);
  }

  private report() {
    const { whole, line } = heard(this.cues, this.at, this.now(), this.whole.duration);
    this.tell.progress(whole, line);
  }

  /** Also a phone call, unplugged headphones or another app. Already playing again, or at the end: not this. */
  private paused() {
    this.said = -1;
    if (this.audio.paused && !this.audio.ended) this.tell.stopped();
  }
}
