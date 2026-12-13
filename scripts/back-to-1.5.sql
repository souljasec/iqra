-- Going back from 2.0 to 1.5: copies English words saved or changed in 2.0 into the table 1.5 reads.
-- Deletes nothing: words in other languages stay in `words`, and a word removed in 2.0 comes back.
-- Back up first (npm run db:backup), then:
--   npx wrangler d1 execute DB --remote --file scripts/back-to-1.5.sql      (--local for a local copy)
-- and deploy the v1.5 tag. Do not undo migration 0018: 1.5 ignores what it added.
INSERT INTO saved_words (user_id, term, translation, status, due_at, parent, sentence, created_at)
  SELECT user_id, term, translation, status, due_at, parent, sentence, created_at FROM words WHERE lang = 'en'
  ON CONFLICT (user_id, term) DO UPDATE SET translation = excluded.translation, status = excluded.status,
    due_at = excluded.due_at, parent = excluded.parent, sentence = excluded.sentence;
