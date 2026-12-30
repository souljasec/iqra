// Sentence mode's "record yourself" and "hear both". The voice stays in this page's memory: it is
// never sent, stored or logged.
import { brokenOff, canRecord, hasTake, isLate, MAX_SECONDS, move, onTap, pickType, type Act, type Step } from '../lib/shadow.ts';

/** What the player does for it: stop all sound, and play the current line once (false: it cannot). */
export type Line = { stop(): void; play(): boolean };

const $ = (id: string) => document.getElementById(id)!;

export class Shadowing {
  private rec = $('rec');
  private hear = $('hear');
  private status = $('shadow-status');
  private own = new Audio();
  private step: Step = 'idle';
  private turn = 0; // only the latest recording may report
  private recorder: MediaRecorder | null = null;
  private stream: MediaStream | null = null;
  private timer = 0;
  private url = '';
  private line: Line;

  constructor(line: Line) {
    this.line = line;
    this.rec.addEventListener('click', () => this.tap());
    this.hear.addEventListener('click', () => this.both());
    this.own.addEventListener('ended', () => this.send('next'));
    // Also a phone call or unplugged headphones. Playing again already: not this.
    this.own.addEventListener('pause', () => this.ownStopped());
    document.addEventListener('visibilitychange', () => this.hidden());
    addEventListener('pagehide', () => this.drop());
    // Over plain http:// a phone has no microphone at all.
    this.rec.hidden = !canRecord(!!navigator.mediaDevices?.getUserMedia, !!window.MediaRecorder);
  }

  /** Something else wants the sound. */
  halt() {
    this.send('halt');
  }

  /** Another line, or no more sentence mode. */
  drop() {
    this.turn++;
    this.send('drop');
    this.forget();
  }

  /** The player finished the line: now the student's voice. */
  lineEnded() {
    if (this.step === 'original') this.playOwn();
  }

  /** The line was broken off (paused from outside, or failed). */
  lineStopped() {
    if (this.step === 'original') this.send('halt');
  }

  private send(act: Act) {
    const was = this.step;
    this.step = move(was, act);
    if (this.step === was) return;
    if (was === 'recording') this.release();
    if (was === 'own') this.own.pause();
    this.render();
  }

  private render() {
    const { rec, step } = this;
    const on = step === 'recording';
    rec.toggleAttribute('data-on', on);
    rec.querySelector('.lbl')!.textContent = (on ? rec.dataset.stop : rec.dataset.record)!;
    this.hear.hidden = !hasTake(step);
    this.status.textContent = this.status.dataset[step] ?? '';
  }

  private tap() {
    const what = onTap(this.step);
    if (what === 'finish') return this.send('record');
    if (what === 'wait') return;
    this.silence();
    this.note(''); // an earlier refusal
    this.send('record');
    this.ask();
  }

  private silence() {
    this.line.stop();
    window.speechSynthesis?.cancel(); // a looked-up word being read
  }

  /** "Hear both": the line, then the student's voice. */
  private both() {
    this.silence();
    this.send('hear');
    // An iPhone lets sound start only from a tap: claim the element now, play it after the line.
    this.own.src = this.url;
    this.own.play().catch(() => {});
    this.own.pause();
    if (!this.line.play()) this.playOwn();
  }

  private playOwn() {
    this.send('next');
    this.own.src = this.url;
    // Refused (an iPhone may want a new tap): the recording is kept for another try.
    this.own.play().catch(() => this.ownStopped());
  }

  private ownStopped() {
    if (brokenOff(this.step, this.own.paused, this.own.ended)) this.send('halt');
  }

  private hidden() {
    if (document.hidden && this.step === 'recording') this.send('halt');
  }

  private async ask() {
    this.forget(); // recording again: the old one goes now
    const mine = ++this.turn;
    const got = await navigator.mediaDevices.getUserMedia({ audio: true }).catch(() => null);
    if (isLate(mine === this.turn, this.step, document.hidden)) return this.refuse(got, mine);
    if (got) this.record(got, mine);
    else this.fail();
  }

  /** An answer nobody is waiting for any more: the microphone is let go. */
  private refuse(got: MediaStream | null, mine: number) {
    got?.getTracks().forEach((t) => t.stop());
    if (mine === this.turn) this.send('halt');
  }

  private record(got: MediaStream, mine: number) {
    this.stream = got;
    try {
      this.start(got, mine);
    } catch {
      this.fail();
    }
  }

  private start(got: MediaStream, mine: number) {
    const r = this.recorderFor(got, mine);
    // A phone call or another app takes the microphone away.
    for (const t of got.getTracks()) t.onended = t.onmute = () => this.cut(mine);
    r.start();
    this.recorder = r;
    this.timer = window.setTimeout(() => this.send('halt'), MAX_SECONDS * 1000);
    this.send('granted');
  }

  private recorderFor(got: MediaStream, mine: number) {
    const type = pickType((t) => !!MediaRecorder.isTypeSupported?.(t));
    const r = new MediaRecorder(got, type ? { mimeType: type } : {});
    const parts: Blob[] = [];
    r.ondataavailable = (e) => void (e.data.size && parts.push(e.data));
    r.onstop = () => this.keep(parts, r.mimeType, mine);
    r.onerror = () => this.cut(mine);
    return r;
  }

  private cut(mine: number) {
    if (mine === this.turn) this.send('halt');
  }

  private keep(parts: Blob[], type: string, mine: number) {
    if (mine !== this.turn) return;
    this.send('halt'); // the recorder can stop by itself
    if (!parts.length) return this.send('empty');
    this.url = URL.createObjectURL(new Blob(parts, { type: parts[0].type || type }));
    this.send('saved');
  }

  /** The microphone is let go at once; what was recorded still arrives. */
  private release() {
    clearTimeout(this.timer);
    if (this.recorder && this.recorder.state !== 'inactive') this.recorder.stop();
    this.stream?.getTracks().forEach((t) => t.stop());
    this.recorder = this.stream = null;
  }

  private forget() {
    if (this.url) URL.revokeObjectURL(this.url);
    this.url = '';
    this.own.removeAttribute('src');
  }

  private fail() {
    this.send('refused');
    this.release();
    this.note(this.status.dataset.noMic!);
  }

  private note(text: string) {
    document.dispatchEvent(new CustomEvent('note', { detail: text }));
  }
}
