#!/usr/bin/env python3
"""Word times of a recording, for texts.words. The text is the truth; the recogniser only times it.

    python3 scripts/word_times.py body.txt cues.json heard.json [starts.json] > words.json
    python3 scripts/word_times.py --test

heard.json is a list of {"word", "punctuated_word", "start", "end"}. starts.json is optional: the
seconds at which speech begins again after a pause of 0.2 s or more (shorter ones are inside words),
for example from ffmpeg's silencedetect, and the cues if they are exact.
Recognisers are often 0.2 s off there, so the nearest word is moved onto each of them. Words that could not be
matched are listed on stderr: they are not marked while the recording plays.
"""

import json
import sys
import unicodedata
from difflib import SequenceMatcher

# As clean() in src/lib/tokenize.ts: positions must be those of the text on screen.
SUBSTITUTIONS = [("´", "'"), ("`", "'"), ("’", "'"), ("‘", "'"), ("...", "…"), ("..", "‥"), ("ʼ", "'")]


def lines_of(body):
    text = unicodedata.normalize("NFC", body).replace("\r\n", "\n").replace("\r", "\n")
    for old, new in SUBSTITUTIONS:
        text = text.replace(old, new)
    return [line for line in (x.strip().strip("\ufeff").strip() for x in text.split("\n")) if line]


def in_word(c):
    return unicodedata.category(c)[0] in "LMN"


def tokens(text):
    """(start, word) for every word; an apostrophe inside a word belongs to it, a hyphen does not."""
    out, start = [], None
    for i, c in enumerate(text + " "):
        inside = in_word(c) or (c in "'’" and start is not None and in_word(text[i + 1 : i + 2] or " "))
        if inside and start is None:
            start = i
        elif not inside and start is not None:
            out.append((start, text[start:i]))
            start = None
    return out


# Arabic letters that are often written one for the other.
ALIKE = str.maketrans({"ى": "ي", "ی": "ي", "ة": "ه", "ک": "ك", "ٱ": "ا", "ء": None, "ـ": None})


def plain(word):
    """How words are compared: no capitals, accents, vowel marks or apostrophes."""
    return "".join(c for c in unicodedata.normalize("NFKD", word.casefold()).translate(ALIKE) if c.isalnum())


def heard_words(heard):
    """(norm, start, end); a heard word of several parts ("well-known") shares its time by length."""
    out = []
    for h in heard:
        parts = [plain(w) for _, w in tokens(h.get("punctuated_word") or h.get("word") or "")]
        total, done = sum(map(len, parts)), 0
        for p in filter(None, parts):
            step = (h["end"] - h["start"]) / total
            out.append((p, h["start"] + done * step, h["start"] + (done + len(p)) * step))
            done += len(p)
    return out


def snap(said, starts, reach=0.5):
    """Puts the word nearest to each true start of speech exactly on it. Nothing moves further than `reach`."""
    out = list(said)
    for t in starts:
        near = min(range(len(said)), key=lambda i: abs(said[i][1] - t), default=None)
        if near is not None and abs(said[near][1] - t) <= reach and t < said[near][2]:
            out[near] = (said[near][0], t, said[near][2])
    return out


def match(text, heard):
    """For each text word the (first, last) heard word that times it, or None."""
    found = [None] * len(text)
    ops = SequenceMatcher(None, text, [h[0] for h in heard], autojunk=False).get_opcodes()
    for tag, a, b, c, d in ops:
        if tag == "equal":
            found[a:b] = [(j, j) for j in range(c, d)]
        elif tag == "replace":
            said = "".join(h[0] for h in heard[c:d])
            written = "".join(text[a:b])
            alone = b - a == 1 and d - c == 1 and len(ops) > 1  # one misheard word, the rest matched
            # Written as one and heard as two, or the other way: contractions, compounds, names.
            close = min(b - a, d - c) == 1 and max(b - a, d - c) <= 3 and SequenceMatcher(None, written, said).ratio() >= 0.75
            if alone or close:
                found[a] = (c, d - 1)
    return found


def bunched(heard):
    """Three words in 0.05 s: the recogniser lost its place, and its times mean nothing."""
    return any(c[1] - a[1] <= 0.05 for a, c in zip(heard, heard[2:]))


def line_entry(line, heard, cue):
    """One line's [char, second, ...] and the words left without a time."""
    words = tokens(line)
    if bunched(heard):
        return [], [word for _, word in words]
    found = match([plain(w) for _, w in words], heard)
    entry, missed = [], []

    def add(char, second):
        second = round(max(second, cue, entry[-1] if entry else 0), 2)
        if entry and entry[-1] == second:
            del entry[-2:]
        if not entry or entry[-2] != char:
            entry.extend((char, second))

    used, end = 0, cue  # heard words dealt with, and where the last one ended
    firsts = {f[0] for f in found if f}
    for (start, word), f in zip(words, found):
        if f is None:
            missed.append(word)
            add(-1, heard[used][1] if used < len(heard) and used not in firsts else end)
            continue
        first, last = f
        if first > used:
            add(-1, heard[used][1])  # something is said that the text does not have
        # The reader does not treat numbers as words: nothing to mark for them.
        number = any(c.isdigit() for c in word)
        add(-1 if number else len(line[:start].encode("utf-16-le")) // 2, heard[first][1])  # as JavaScript counts
        used, end = last + 1, heard[last][2]
    if used < len(heard) and words and found[-1] is not None:
        add(-1, heard[used][1])
    return (entry if any(c >= 0 for c in entry[::2]) else []), missed


def word_times(body, cues, heard, starts=()):
    """The words JSON and the unmatched words as (line number, word)."""
    lines = lines_of(body)
    if len(lines) != len(cues):
        raise ValueError(f"the text has {len(lines)} lines but there are {len(cues)} cues")
    said = snap(heard_words(heard), starts)
    out, missed = [], []
    for i, (line, cue) in enumerate(zip(lines, cues)):
        after = cues[i + 1] if i + 1 < len(cues) else float("inf")
        entry, lost = line_entry(line, [h for h in said if cue <= (h[1] + h[2]) / 2 < after], cue)
        out.append(entry)
        missed += [(i + 1, w) for w in lost]
    return out, missed


def self_test():
    def hear(*words):
        return [{"word": w, "start": s, "end": s + 0.4} for w, s in words]

    def run(body, said, cues=(0,)):
        return word_times(body, list(cues), said)

    # Capitals, punctuation, two lines, and no time before the line's cue.
    got = run("Lena has a shop.\n\nIt’s small.", hear(("lena", 0), ("has", 0.5), ("a", 1), ("shop", 1.5), ("it's", 2.9), ("small", 3.5)), (0, 3))
    assert got == ([[0, 0, 5, 0.5, 9, 1, 11, 1.5], [0, 3, 5, 3.5]], []), got
    # One misheard name takes the heard time; a number written as digits too.
    got = run("Then Siobhan saw three cats.", hear(("then", 0), ("shivon", 0.5), ("saw", 1), ("3", 1.5), ("cats", 2)))
    assert got == ([[0, 0, 5, 0.5, 13, 1, 17, 1.5, 23, 2]], []), got
    # Contractions and hyphens, either way round.
    got = run("I don't like well-known songs.", hear(("i", 0), ("do", 0.5), ("not", 0.9), ("like", 1.4), ("well-known", 2), ("songs", 3)))
    assert got[1] == [] and got[0][0][::2] == [0, 2, 8, 13, 18, 24], got
    # Uncertain: nothing is marked, from the first doubtful sound to the next sure word.
    got = run("We sat by the river.", hear(("we", 0), ("sat", 0.5), ("beside", 1), ("a", 1.5), ("river", 2)))
    assert got == ([[0, 0, 3, 0.5, -1, 1, 14, 2]], [(1, "by"), (1, "the")]), got
    # Speech that the text does not have.
    got = run("Good night.", hear(("good", 0), ("night", 0.5), ("questions", 2)))
    assert got == ([[0, 0, 5, 0.5, -1, 2]], []), got
    # Digits in the text are not words in the reader; positions count as in JavaScript.
    got = run("🙂 Room 12 now", hear(("room", 0), ("12", 0.5), ("now", 1)))
    assert got == ([[3, 0, -1, 0.5, 11, 1]], []), got
    # A true start of speech wins over the recogniser's; one that is far from any word changes nothing.
    said = hear(("yes", 0.3), ("i", 1), ("do", 1.5))
    got = word_times("Yes, I do.", [0], said, [0.05, 0.9, 5])
    assert got == ([[0, 0.05, 5, 0.9, 7, 1.5]], []), got
    # Arabic spelling variants are the same word.
    got = run("مدرسة", hear(("مدرسه", 0)))
    assert got == ([[0, 0]], []), got
    # Times on one heap: none at all.
    got = run("We sat down.", hear(("we", 1), ("sat", 1), ("down", 1)))
    assert got == ([[]], [(1, "We"), (1, "sat"), (1, "down")]), got
    # Nothing matched: no times at all, so the line is only highlighted as a whole.
    got = run("مَرْحَبًا بِكُم", hear(("hello", 0)))
    assert got[0] == [[]] and len(got[1]) == 2, got
    got = run("مَرْحَبًا", hear(("مرحبا", 0)))
    assert got == ([[0, 0]], []), got
    print("ok")


def main(args):
    if args == ["--test"]:
        return self_test()
    if len(args) not in (3, 4):
        sys.exit(__doc__)
    body, *rest = (open(a, encoding="utf-8").read() for a in args)
    out, missed = word_times(body, *map(json.loads, rest))
    print(json.dumps(out, separators=(",", ":")))
    for line, word in missed:
        print(f"line {line}: {word}", file=sys.stderr)


if __name__ == "__main__":
    main(sys.argv[1:])
