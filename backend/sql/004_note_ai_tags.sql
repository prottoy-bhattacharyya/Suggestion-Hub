CREATE TABLE IF NOT EXISTS note_ai_tags (
  id             INT UNSIGNED NOT NULL AUTO_INCREMENT,
  note_id        INT UNSIGNED NOT NULL,
  subject        VARCHAR(255) NULL,
  summary        TEXT NULL,
  tags           JSON NOT NULL,
  status         ENUM('pending','ready','failed','skipped') NOT NULL DEFAULT 'pending',
  model_provider VARCHAR(20) NULL,
  model_name     VARCHAR(100) NULL,
  error_message  TEXT NULL,
  created_at     DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at     DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (id),
  UNIQUE KEY uq_note_ai_tags_note (note_id),
  CONSTRAINT fk_note_ai_tags_note FOREIGN KEY (note_id) REFERENCES notes (id)
    ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB;
