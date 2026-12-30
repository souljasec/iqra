// The two things that can read a text aloud, behind one set of controls: the device's own voice and
// a recording. Neither knows the page; they report lines and words by number to scripts/player.ts.
import { heard, lineAt, lineStep, resumeAt, toQueue, wordAt } from '../lib/player.ts';
import type { Learn } from '../lib/languages.ts';
import { utterance } from './voice.ts';

export type Sound = {
  /** Plays from line `i`. `one`: only that line. */
  play(i: number, one: boolean): void;
  pause(): void;
  /** Line `i` is chosen but not played yet. */
  choose(i: number): void;
  setSpeed(speed: number): void;
  /** Goes to a part (0 to 1) of the whole recording. The device voice cannot. */
  seek?(part: number): void;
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

/** A recording, with the moment each line starts and, for some, each word. */
export class Recording implements Sound {
  private audio = new Audio();
  private at = 0;
  private one = false;
  private used = false;
  private said = -1; // the word that is marked; -1 also whenever the page has just unmarked
  private cues: number[];
  private words: number[][];
  private tell: Reports;

  constructor(src: string, cues: number[], words: number[][], tell: Reports) {
    this.cues = cues;
    this.words = words;
    this.tell = tell;
    this.audio.preload = 'metadata'; // its length; the file itself is fetched below, once
    this.audio.src = src;
    this.load(src);
    this.audio.addEventListener('playing', () => this.frame());
    this.audio.addEventListener('timeupdate', () => this.check()); // goes on when the screen is off
    this.audio.addEventListener('ended', () => tell.ended());
    this.audio.addEventListener('pause', () => this.paused());
  }

  play(i: number, one: boolean) {
    const { audio } = this;
    this.used = true;
    this.one = one;
    this.at = i;
    this.said = -1;
    const from = resumeAt(this.cues, i, audio.ended ? Infinity : audio.currentTime);
    if (from !== audio.currentTime) audio.currentTime = from;
    audio.play().catch(() => this.paused());
  }

  pause() {
    this.audio.pause();
  }

  choose(i: number) {
    this.at = i;
    this.said = -1;
    this.audio.currentTime = this.cues[i] ?? 0;
  }

  setSpeed(speed: number) {
    this.audio.defaultPlaybackRate = speed; // a newly loaded file starts with this one
    this.audio.playbackRate = speed;
  }

  seek(part: number) {
    if (!this.audio.duration) return;
    this.audio.currentTime = part * this.audio.duration;
    this.at = lineAt(this.cues, this.audio.currentTime);
    this.said = -1;
    this.tell.line(this.at);
  }

  /** The whole file, kept by the browser: moving around in it then never waits for the network. */
  private async load(src: string) {
    const r = await fetch(src).catch(() => null);
    if (!r?.ok) return; // the plain address may still work
    const file = await r.blob().catch(() => null);
    if (file && !this.used) this.audio.src = URL.createObjectURL(file);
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
    const line = lineStep(this.cues, this.at, this.audio.currentTime, this.one);
    if (line === null) {
      this.audio.pause();
      this.tell.ended();
      return;
    }
    if (line !== this.at) {
      this.at = line;
      this.said = -1;
      this.tell.line(line);
    }
    this.sayWord();
  }

  /** Tells the word only when it changes. */
  private sayWord() {
    const char = wordAt(this.words[this.at] ?? [], this.audio.currentTime);
    if (char === this.said) return;
    this.said = char;
    this.tell.word(char);
  }

  private report() {
    const { whole, line } = heard(this.cues, this.at, this.audio.currentTime, this.audio.duration);
    this.tell.progress(whole, line);
  }

  /** Also a phone call, unplugged headphones or another app. Already playing again, or at the end: not this. */
  private paused() {
    this.said = -1;
    if (this.audio.paused && !this.audio.ended) this.tell.stopped();
  }
}
