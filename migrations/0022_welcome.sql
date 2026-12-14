-- The first-time setup (/welcome). Everyone who already has an account is done with it; a new Google
-- account starts at 0 and is asked for its languages and daily goal before anything else.
ALTER TABLE users ADD COLUMN welcomed INTEGER NOT NULL DEFAULT 1 CHECK (welcomed IN (0, 1));
