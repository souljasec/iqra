// Taking the marks of HTML and Markdown out of a pasted text (pure). Only the marks go, every word
// stays; what is not surely a mark ("3 < 5", "*sighs*", "#1", "snake_case") stays too.

/** The text without the marks, and how many there were. */
export type Unmarked = { text: string; count: number };

const PARAGRAPH = 'p|h[1-6]|blockquote|table|ul|ol|pre|article|section|header|footer|main|aside|nav|figure|hr';
const LINE = 'br|div|li|tr|dl|dt|dd|title|head|body|html|figcaption|thead|tbody';
const INLINE = 'td|th|b|i|u|s|em|strong|a|span|font|small|sup|sub|mark|img|meta|link|code|script|style|cite|abbr|center';
const tag = (names: string) => `<\\/?(?:${names})(?:\\s[^<>]*)?\\/?>`;
const TAG = new RegExp(`<(\\/?)(${PARAGRAPH}|${LINE}|${INLINE})(?:\\s[^<>]*)?\\/?>`, 'gi');
const BLOCKS = new RegExp(`(?:\\s{0,2}${tag(`${PARAGRAPH}|${LINE}`)}\\s{0,2})+`, 'gi');
const PARAGRAPHS = new RegExp(tag(PARAGRAPH), 'i');

// "Use the <p> tag", `<p>`, "<p>", (<p>): the text is about HTML, so there the tags are its words.
const NAME = `<\\/?(?:${PARAGRAPH}|${LINE}|${INLINE})>`;
const ABOUT_TAGS = new RegExp(`(?<=[^\\s>] )(?!<br)${NAME}(?=[ .,])|(?<=\`)${NAME}(?=\`)|(?<=")${NAME}(?=")|(?<=\\()${NAME}(?=\\))`, 'i');

const BREAKS = /(?<! )<br ?\/?>|<br ?\/?>(?=\n|$)/gi; // not "write <br> here"

/** One tag opened and closed, or several line breaks: a single "<b>" may be anything. */
function isHtml(text: string, tags: RegExpMatchArray[]): boolean {
  const names = (slash: string) => tags.filter((m) => m[1] === slash).map((m) => m[2].toLowerCase());
  const closed = new Set(names('/'));
  const opened = names('');
  const proof = opened.some((n) => closed.has(n)) || (text.match(BREAKS)?.length ?? 0) >= 2;
  return proof && !ABOUT_TAGS.test(text);
}

/** Without what stands inside <script> and <style>: never shown on a page. */
function withoutScripts(text: string): string {
  let [out, pos] = ['', 0];
  for (const m of text.matchAll(/<(script|style)(?:\s[^<>]*)?>/gi)) {
    if (m.index < pos) continue;
    const close = new RegExp(`</${m[1]}\\s*>`, 'gi');
    close.lastIndex = m.index;
    const end = close.exec(text);
    if (!end) break; // never closed: not a script, and looking on would take long
    out += text.slice(pos, m.index);
    pos = end.index + end[0].length;
  }
  return out + text.slice(pos);
}

/** Tags in a row that start new lines: one line break, or an empty line around paragraphs. */
const lineBreak = (tags: string) => (PARAGRAPHS.test(tags) || (tags.match(/<br/gi)?.length ?? 0) > 1 ? '\n\n' : '\n');

function html(text: string): Unmarked {
  const tags = text.includes('<') ? [...text.matchAll(TAG)] : [];
  if (!isHtml(text, tags)) return { text, count: 0 };
  const plain = withoutScripts(text)
    .replace(/<sup>(\d{1,3})<\/sup>/gi, (_, n: string) => [...n].map((d) => '⁰¹²³⁴⁵⁶⁷⁸⁹'[+d]).join('')) // "m²" must not become "m2"
    .replace(BLOCKS, lineBreak)
    .replace(TAG, (_, __, name: string) => (/^t[dh]$/i.test(name) ? ' ' : ''));
  return { text: plain, count: tags.length };
}

const ENTITIES: Record<string, string> = {
  nbsp: '\u00A0', amp: '&', lt: '<', gt: '>', quot: '"', apos: "'", hellip: '…', ndash: '–', mdash: '—', bull: '•', middot: '·', shy: '\u00AD',
  lsquo: '‘', rsquo: '’', ldquo: '“', rdquo: '”', bdquo: '„', sbquo: '‚', laquo: '«', raquo: '»', iquest: '¿', iexcl: '¡', szlig: 'ß', deg: '°', euro: '€', copy: '©', reg: '®', trade: '™',
};
const ACCENTS: Record<string, string> = { grave: '\u0300', acute: '\u0301', circ: '\u0302', tilde: '\u0303', uml: '\u0308', ring: '\u030A', cedil: '\u0327' };

/** The character of a number, or null for those that are none or cannot be seen. */
const UNSEEN = /[\p{Cc}\p{Cs}]/u;
function charOf(code: number): string | null {
  const char = code <= 0x10ffff ? String.fromCodePoint(code) : '\0';
  return UNSEEN.test(char) ? null : char;
}

function entity(name: string): string | null {
  if (/^#x/i.test(name)) return charOf(parseInt(name.slice(2), 16));
  if (name[0] === '#') return charOf(Number(name.slice(1)));
  if (Object.hasOwn(ENTITIES, name)) return ENTITIES[name];
  const accent = /^([a-z])(grave|acute|circ|tilde|uml|ring|cedil)$/i.exec(name);
  return accent && (accent[1] + ACCENTS[accent[2]]).normalize('NFC');
}

function entities(text: string): Unmarked {
  let count = 0;
  const plain = text.replace(/&(#\d{1,7}|#x[\da-f]{1,6}|[a-z]{2,8});/gi, (whole, name: string) => {
    const char = entity(name);
    if (char === null) return whole;
    count++;
    return char;
  });
  return { text: plain, count };
}

// [text](https://…) and ![picture](https://…); "[laughs](quietly)" has no address.
const LINK = /!?\[([^[\]\n]{0,300})\]\((?:https?:\/\/|www\.|mailto:|[/#])[^()\s]*(?:\([^()\s]*\)[^()\s]*)?(?: "[^"\n]{0,200}")?\)/g;
// Not "2**3**4" and not "****".
const BOLD = /(?<![\p{L}\p{N}*])\*\*(?![\s*])([^*\n]{1,500})(?<!\s)\*\*(?![\p{L}\p{N}*])/gu;
const HEADING = /^#{1,6} (?=.*\p{L})(?!.*#$)/gmu; // "# la la la #" is sung

function markdown(text: string): Unmarked {
  let count = 0;
  const words = (_: string, inner: string) => (count++, inner);
  let plain = text.replace(LINK, words).replace(BOLD, words);
  const headings = plain.match(HEADING)?.length ?? 0;
  // One "# " alone may be anything, and several lines in a row with it are not headings.
  if (headings && headings + count >= 2 && !/^(#{1,6}) .*\n\1 /m.test(plain)) {
    plain = plain.replace(HEADING, '');
    count += headings;
  }
  return { text: plain, count };
}

export function withoutMarkup(text: string): Unmarked {
  let count = 0;
  for (const step of [html, entities, markdown]) {
    const done = step(text);
    text = done.text;
    count += done.count;
  }
  return { text, count };
}
