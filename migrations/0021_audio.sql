-- A text may come with a recording. audio: its address ('' = none). cues: a JSON array with the
-- second at which each line of the body starts in it.
ALTER TABLE texts ADD COLUMN audio TEXT NOT NULL DEFAULT '';
ALTER TABLE texts ADD COLUMN cues TEXT NOT NULL DEFAULT '';
