-- App settings changed by an admin. A missing row means the default.
-- registration: 'open' (default) | 'closed' (no new accounts, by password or Google).
CREATE TABLE settings (
  name TEXT PRIMARY KEY,
  value TEXT NOT NULL
);
