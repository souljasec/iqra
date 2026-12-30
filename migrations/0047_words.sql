-- Word times of a recording. words: JSON, one entry per line of the body (as many as cues), each
-- [char, second, char, second, ...]: from that second on, the word at that character of the trimmed
-- line is being said; char -1 = no word is marked from then on. '' = no word times.
ALTER TABLE texts ADD COLUMN words TEXT NOT NULL DEFAULT '';
