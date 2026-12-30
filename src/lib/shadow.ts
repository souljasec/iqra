// Shadowing's decisions (hear a line, record yourself, hear both), with no microphone or DOM.

/** idle: nothing recorded. saving: the recorder is handing over. original/own: "hear both" is playing. */
export type Step = 'idle' | 'asking' | 'recording' | 'saving' | 'ready' | 'original' | 'own';
/** halt: stop what runs, keep what was recorded. drop: forget everything. */
export type Act = 'record' | 'granted' | 'refused' | 'saved' | 'empty' | 'hear' | 'next' | 'halt' | 'drop';

const MOVES: Record<Step, Partial<Record<Act, Step>>> = {
  idle: { record: 'asking' },
  asking: { granted: 'recording', refused: 'idle', halt: 'idle' },
  recording: { record: 'saving', refused: 'idle', halt: 'saving' },
  saving: { saved: 'ready', empty: 'idle' },
  ready: { record: 'asking', hear: 'original' },
  original: { next: 'own', halt: 'ready' },
  own: { next: 'ready', halt: 'ready' },
};

/** What comes after `act`; anything that makes no sense right now changes nothing. */
export const move = (step: Step, act: Act): Step => (act === 'drop' ? 'idle' : (MOVES[step][act] ?? step));

/** What a tap on the record button does. A second tap while the phone is still busy does nothing. */
export function onTap(step: Step): 'finish' | 'start' | 'wait' {
  if (step === 'recording') return 'finish';
  return step === 'asking' || step === 'saving' ? 'wait' : 'start';
}

/** Whether there is a recording to compare with. */
export const hasTake = (step: Step) => step === 'ready' || step === 'original' || step === 'own';

/** Longest recording: a line takes a few seconds, and a forgotten microphone must not stay on. */
export const MAX_SECONDS = 30;

// iPhones record mp4, most others webm.
const TYPES = ['audio/webm;codecs=opus', 'audio/mp4', 'audio/ogg;codecs=opus'];

/** The format to record in, or none to leave it to the device. */
export const pickType = (supported: (type: string) => boolean) => TYPES.find(supported);

/** Whether the microphone's answer comes too late: the reader has moved on, pressed play or left the app. */
export const isLate = (latest: boolean, step: Step, hidden: boolean) => !latest || step !== 'asking' || hidden;

/** Whether the student's voice stopped before its end, and not because it is starting again. */
export const brokenOff = (step: Step, paused: boolean, ended: boolean) => step === 'own' && paused && !ended;

/** Whether this browser can record here at all. */
export const canRecord = (microphone: boolean, recorder: boolean) => microphone && recorder;
