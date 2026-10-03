-- The session's atuin id (`Message::session_uuid`, simple hex), as its rows carry it. Should rows
-- disagree (one session captured on two hosts before either synced), the smallest wins, so every
-- host settles on the same id whatever order the rows arrive in.
ALTER TABLE sessions ADD COLUMN uuid TEXT;

CREATE INDEX sessions_uuid ON sessions (uuid);
