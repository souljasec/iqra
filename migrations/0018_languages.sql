-- Version 2.0: several learned languages. Everything that exists today is English.
-- Language codes are checked in code (src/lib/languages.ts), so a new language needs no migration.
ALTER TABLE texts ADD COLUMN lang TEXT NOT NULL DEFAULT 'en';
CREATE INDEX texts_lang ON texts(lang);
ALTER TABLE classes ADD COLUMN lang TEXT NOT NULL DEFAULT 'en';
-- learning: the language a student reads. meaning: the language of translations; '' = this copy's
-- default (translateTo in src/brand/locale.ts).
ALTER TABLE users ADD COLUMN learning TEXT NOT NULL DEFAULT 'en';
ALTER TABLE users ADD COLUMN meaning TEXT NOT NULL DEFAULT '';

-- Replaces saved_words: one spelling can be a word in two languages, so the language is in the key.
CREATE TABLE words (
  user_id INTEGER NOT NULL REFERENCES users(id) ON DELETE CASCADE,
  lang TEXT NOT NULL,
  term TEXT NOT NULL,                    -- lowercased
  translation TEXT NOT NULL,
  status INTEGER NOT NULL DEFAULT 1 CHECK (status IN (1, 2, 3, 4, 5, 98, 99)),
  due_at INTEGER NOT NULL DEFAULT 0,
  parent TEXT NOT NULL DEFAULT '',
  sentence TEXT NOT NULL DEFAULT '',
  note TEXT NOT NULL DEFAULT '',         -- for 2.1
  created_at INTEGER NOT NULL DEFAULT (unixepoch()),
  PRIMARY KEY (user_id, lang, term)
);
INSERT INTO words (user_id, lang, term, translation, status, due_at, parent, sentence, created_at)
  SELECT user_id, 'en', term, translation, status, due_at, parent, sentence, created_at FROM saved_words;
CREATE INDEX words_status ON words(user_id, lang, status);
CREATE INDEX words_due ON words(user_id, lang, due_at) WHERE status BETWEEN 1 AND 5;

-- saved_words stays as a safety copy. Version 1.5 keeps running for a few minutes after this
-- migration and still writes there: these triggers pass its changes on. A later release drops both.
CREATE TRIGGER saved_words_added AFTER INSERT ON saved_words BEGIN
  INSERT INTO words (user_id, lang, term, translation, status, due_at, parent, sentence, created_at)
    VALUES (NEW.user_id, 'en', NEW.term, NEW.translation, NEW.status, NEW.due_at, NEW.parent, NEW.sentence, NEW.created_at)
    ON CONFLICT (user_id, lang, term) DO UPDATE SET translation = excluded.translation, status = excluded.status,
      due_at = excluded.due_at, parent = excluded.parent, sentence = excluded.sentence;
END;
CREATE TRIGGER saved_words_changed AFTER UPDATE ON saved_words BEGIN
  INSERT INTO words (user_id, lang, term, translation, status, due_at, parent, sentence, created_at)
    VALUES (NEW.user_id, 'en', NEW.term, NEW.translation, NEW.status, NEW.due_at, NEW.parent, NEW.sentence, NEW.created_at)
    ON CONFLICT (user_id, lang, term) DO UPDATE SET translation = excluded.translation, status = excluded.status,
      due_at = excluded.due_at, parent = excluded.parent, sentence = excluded.sentence;
END;
CREATE TRIGGER saved_words_removed AFTER DELETE ON saved_words BEGIN
  DELETE FROM words WHERE user_id = OLD.user_id AND lang = 'en' AND term = OLD.term;
END;

-- Translation cache per pair of languages. translation_cache (English to this copy's default
-- language) is still read, no longer written.
CREATE TABLE meanings (
  lang TEXT NOT NULL,                    -- of the term
  target TEXT NOT NULL,                  -- of the meaning
  term TEXT NOT NULL,                    -- lowercased, ≤ 3 words
  meaning TEXT NOT NULL,
  alts TEXT NOT NULL DEFAULT '[]',       -- JSON array
  updated_at INTEGER NOT NULL DEFAULT (unixepoch()),
  PRIMARY KEY (lang, target, term)
);
