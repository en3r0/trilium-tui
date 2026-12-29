-- Copied from Trilium's schema.sql (v0.109.0): the synced notification tables.
CREATE TABLE IF NOT EXISTS "notifications"
(
    notificationId TEXT NOT NULL PRIMARY KEY,
    id TEXT NOT NULL,
    raisedAt TEXT NOT NULL,
    tag TEXT,
    noteId TEXT,
    category TEXT NOT NULL,
    type TEXT NOT NULL,
    attentionLevel TEXT NOT NULL,
    isSensitive INT NOT NULL DEFAULT 0,
    producer TEXT NOT NULL,
    content TEXT NOT NULL,
    utcDateCreated TEXT NOT NULL,
    utcDateModified TEXT NOT NULL
);
CREATE INDEX IF NOT EXISTS IDX_notifications_id ON notifications (id);
CREATE INDEX IF NOT EXISTS IDX_notifications_tag ON notifications (tag);
CREATE INDEX IF NOT EXISTS IDX_notifications_noteId ON notifications (noteId);

CREATE TABLE IF NOT EXISTS "notification_marks"
(
    markId TEXT NOT NULL PRIMARY KEY,
    notificationId TEXT NOT NULL,
    kind TEXT NOT NULL,
    utcDateCreated TEXT NOT NULL
);
CREATE INDEX IF NOT EXISTS IDX_notification_marks_notificationId
    ON notification_marks (notificationId);

CREATE TABLE IF NOT EXISTS "notification_private_texts"
(
    notificationId TEXT NOT NULL PRIMARY KEY,
    content TEXT NOT NULL,
    utcDateCreated TEXT NOT NULL,
    utcDateModified TEXT NOT NULL
);

CREATE TABLE IF NOT EXISTS "notification_channel_records"
(
    recordId TEXT NOT NULL PRIMARY KEY,
    channelId TEXT NOT NULL,
    kind TEXT NOT NULL,
    content TEXT NOT NULL,
    utcDateCreated TEXT NOT NULL,
    utcDateModified TEXT NOT NULL
);
CREATE INDEX IF NOT EXISTS IDX_notification_channel_records_channelId
    ON notification_channel_records (channelId);
