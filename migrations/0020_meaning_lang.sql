-- The language a saved meaning is in. '' = saved before this was recorded: this copy's default.
ALTER TABLE words ADD COLUMN meaning_lang TEXT NOT NULL DEFAULT '';
