-- The session's atuin id (`Message::atuin_id`, its 16 bytes): the smallest id any of its rows
-- carries or, for a row from a record that predates the id, stands for (derived from the row's
-- time). Every host so settles on the same id whatever order the rows arrive in. Sessions stored
-- before this migration are given theirs after it runs (`atuin_id_migrated`).
ALTER TABLE sessions ADD COLUMN atuin_id BLOB;
