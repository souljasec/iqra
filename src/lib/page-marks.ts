// Page numbers, and the header or footer beside them, in a text copied from a PDF or a book (pure).
// Chapters, stanzas, verses and lists are numbered too. Only a page ends in the middle of a sentence,
// so that is the proof: numbers that count upwards and cut sentences in two.

const NUMBER = /(?<![\d.,:٠-٩۰-۹])[\d٠-٩۰-۹]{1,3}(?![\d٠-٩۰-۹]|[.,:][\d٠-٩۰-۹])/g;
const valueOf = (digits: string) => [...digits].reduce((n, d) => n * 10 + (d.charCodeAt(0) & 15), 0); // Arabic digits too

// "Page 3", "Page 3 of 12": says itself what it is.
const PAGE_WORD = /^(?:page|p\.|pg\.?|trang|halaman|hal\.|hlm\.|صفحة|الصفحة|ص|página|pág\.|seite|pagina|pag\.|sayfa|страница|стр\.|сторінка|стор\.) ?#(?: ?(?:\/|of|trên|dari|من|de|sur|von|di|из|з|із) ?[\d٠-٩۰-۹]+)?$/iu;

const PAGE = 300; // characters: stanzas and verses are shorter than most pages
const LABELLED_PAGE = 100;
const FULL_LINE = 40; // a sentence cut by the end of a page fills its last line
const ONE_LINE = 160; // longer lines are whole paragraphs, not broken at the width of a page

/** Lines that are the same but for one number, which counts upwards by one. '#' is that number. */
type Run = { form: string; at: number[] };

function runs(lines: string[]): Run[] {
  const open = new Map<string, Run>(); // by the line that would continue it
  const all: Run[] = [];
  lines.forEach((line, i) => {
    if (line.length > 100) return;
    for (const m of line.matchAll(NUMBER)) {
      const n = valueOf(m[0]);
      const form = `${line.slice(0, m.index)}#${line.slice(m.index + m[0].length)}`;
      let run = open.get(`${n} ${form}`);
      if (!run) all.push((run = { form, at: [] }));
      run.at.push(i);
      open.delete(`${n} ${form}`);
      open.set(`${n + 1} ${form}`, run);
    }
  });
  return all.filter((r) => r.at.length >= 3);
}

/** Where a page ends: the lines of text around its number, and whether they are one sentence. */
type Break = { at: number; before: number; after: number; cut: boolean };

class Pages {
  lines: string[];
  runs: Run[];
  start: number[] = []; // where each line starts in the text
  seen = new Map<string, number>(); // how often each line comes
  numbered: Set<number>;

  constructor(lines: string[]) {
    this.lines = lines;
    this.runs = runs(lines);
    this.numbered = new Set(this.runs.flatMap((r) => r.at));
    let start = 0;
    for (const l of lines) {
      this.start.push(start);
      start += l.length + 1;
      this.seen.set(l, (this.seen.get(l) ?? 0) + 1);
    }
  }

  /** Could be a header or footer: it comes again and again. */
  repeats = (i: number) => this.seen.get(this.lines[i])! >= 3;

  /** The nearest line of text above (-1) or below (1), past empty lines, headers and footers. */
  textFrom(at: number, step: 1 | -1): number {
    let i = at + step;
    for (let n = 0; n < 8 && i >= 0 && i < this.lines.length && (!this.lines[i] || this.numbered.has(i) || this.repeats(i)); n++) i += step;
    return i;
  }

  breakAt = (at: number): Break => {
    const [before, after] = [this.textFrom(at, -1), this.textFrom(at, 1)];
    const [a, b] = [this.lines[before] ?? '', this.lines[after] ?? ''];
    // Arabic has no small letters: there the missing full stop must do.
    const cut = a.length >= FULL_LINE && !/[.!?…؟۔:]["'”’»)\]]*$/.test(a) && /^["'“‘«(]?[\p{Ll}\p{Lo}]/u.test(b);
    return { at, before, after, cut };
  };

  /** Whether most of the pages have some length. */
  apart(run: Run, length: number): boolean {
    const long = run.at.filter((line, i) => i > 0 && this.start[line] - this.start[run.at[i - 1]] >= length).length;
    return long * 2 > run.at.length - 1;
  }
}

/** Where no sentence has a full stop, a missing one proves nothing (many poems). */
const isPunctuated = (text: string) => (text.match(/[.!?؟۔](?=["'”’»)]*(?:\s|$))/g)?.length ?? 0) >= text.length / 400;

const cutsSentences = (breaks: Break[]) => {
  const cuts = breaks.filter((b) => b.cut).length;
  return cuts >= 2 && cuts >= breaks.length / 3;
};

/** Neither text nor a refrain's last line, which mostly ends with a mark. */
const isHeader = (pages: Pages, i: number) =>
  pages.repeats(i) && !pages.numbered.has(i) && /\p{L}/u.test(pages.lines[i]) && !/[.,!?;:…؟،]["'”’»)]*$/.test(pages.lines[i]);

/** The lines beside these page numbers that come with nearly every one: not a refrain, which is also elsewhere. */
function headers(pages: Pages, breaks: Break[]): number[] {
  const beside = new Map<string, number[]>();
  for (const { before, after } of breaks) {
    for (let i = before + 1; i < after; i++) {
      if (isHeader(pages, i)) beside.set(pages.lines[i], [...(beside.get(pages.lines[i]) ?? []), i]);
    }
  }
  // Once more is the title at the start of the text.
  return [...beside].flatMap(([line, at]) => (at.length >= 3 && pages.seen.get(line)! - at.length <= 1 ? at : []));
}

/** Lines to take out, and the sentences to put together: line after a page → line before it. */
type Found = { numbers: Set<number>; headers: Set<number>; joined: Map<number, number> };

function addRun(found: Found, pages: Pages, run: Run, punctuated: boolean): void {
  const breaks = run.at.map(pages.breakAt);
  const proven = punctuated && cutsSentences(breaks) && pages.apart(run, PAGE);
  const labelled = PAGE_WORD.test(run.form);
  if (!proven && !(labelled && pages.apart(run, LABELLED_PAGE))) return;
  const kind = labelled || !/\p{L}/u.test(run.form) ? found.numbers : found.headers; // a header can have the number in it
  run.at.forEach((i) => kind.add(i));
  if (proven) headers(pages, breaks).forEach((i) => found.headers.add(i));
  breaks.filter((b) => b.cut).forEach((b) => found.joined.set(b.after, b.before));
}

const isGone = ({ numbers, headers }: Found, i: number) => numbers.has(i) || headers.has(i);

/** Whether this line goes on with the sentence before the page's end, and nothing else is left between. */
function goesOn(lines: string[], found: Found, i: number): boolean {
  const before = found.joined.get(i);
  return before !== undefined && lines.slice(before + 1, i).every((l, k) => !l || isGone(found, before + 1 + k));
}

/** The lines that stay. tidy() then joins those of a text broken at a page's width. */
function without(lines: string[], found: Found): string[] {
  const out: string[] = [];
  lines.forEach((line, i) => {
    if (isGone(found, i)) return;
    const on = goesOn(lines, found, i);
    while (on && out.length > 1 && !out.at(-1)) out.pop(); // no empty line inside a sentence
    if (on && out.at(-1)!.length > ONE_LINE) out.push(`${out.pop()} ${line}`);
    else out.push(line);
  });
  return out;
}

export type Paged = { text: string; pages: number; headers: number };

export function withoutPages(text: string): Paged {
  const pages = new Pages(text.split('\n'));
  const found: Found = { numbers: new Set(), headers: new Set(), joined: new Map() };
  const punctuated = isPunctuated(text);
  for (const run of pages.runs) addRun(found, pages, run, punctuated);
  return { text: without(pages.lines, found).join('\n'), pages: found.numbers.size, headers: found.headers.size };
}
