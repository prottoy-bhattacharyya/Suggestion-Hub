-- =====================================================================
-- Suggestion Hub: Notes and Suggestions Sharing Platform: MySQL schema
-- Target: MySQL 8.0+ (InnoDB, utf8mb4)
-- Usage:  mysql -u root -p < schema.sql
-- =====================================================================

CREATE DATABASE IF NOT EXISTS suggestion_hub
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

USE suggestion_hub;

-- Drop in reverse dependency order (safe re-run during development)
-- SET FOREIGN_KEY_CHECKS = 0;
-- DROP TABLE IF EXISTS user_rankings;
-- DROP TABLE IF EXISTS rank_titles;
-- DROP TABLE IF EXISTS reports;
-- DROP TABLE IF EXISTS notifications;
-- DROP TABLE IF EXISTS follows;
-- DROP TABLE IF EXISTS ratings;
-- DROP TABLE IF EXISTS reviews;
-- DROP TABLE IF EXISTS notes;
-- DROP TABLE IF EXISTS teacher_courses;
-- DROP TABLE IF EXISTS courses;
-- DROP TABLE IF EXISTS users;
-- DROP TABLE IF EXISTS departments;
-- SET FOREIGN_KEY_CHECKS = 1;

-- ---------------------------------------------------------------------
-- departments
-- ---------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS departments (
  id    INT UNSIGNED NOT NULL AUTO_INCREMENT,
  name  VARCHAR(150) NOT NULL,
  code  VARCHAR(20)  NOT NULL,
  PRIMARY KEY (id),
  UNIQUE KEY uq_departments_code (code),
  UNIQUE KEY uq_departments_name (name)
) ENGINE=InnoDB;


-- ---------------------------------------------------------------------
-- courses
-- ---------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS courses (
  id             INT UNSIGNED NOT NULL AUTO_INCREMENT,
  code           VARCHAR(20)  NOT NULL,              -- e.g. CSE220
  title          VARCHAR(200) NOT NULL,
  department_id  INT UNSIGNED NOT NULL,
  PRIMARY KEY (id),
  UNIQUE KEY uq_courses_code (code),
  KEY idx_courses_department (department_id),
  CONSTRAINT fk_courses_department
    FOREIGN KEY (department_id) REFERENCES departments (id)
    ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB;



-- ---------------------------------------------------------------------
-- users (students, teachers, admins)
-- ---------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS users (
  id             INT UNSIGNED NOT NULL AUTO_INCREMENT,
  email          VARCHAR(254) NOT NULL,
  password       VARCHAR(255) NOT NULL,              -- hashed (Django)
  full_name      VARCHAR(150) NOT NULL,
  avatar         VARCHAR(255) NULL,
  role           ENUM('student','teacher','admin') NOT NULL DEFAULT 'student',
  student_id     VARCHAR(30)  NULL,                  -- students only
  department_id  INT UNSIGNED NULL,
  intake         VARCHAR(10)  NULL,                  -- students only
  section        VARCHAR(10)  NULL,                  -- students only
  designation    VARCHAR(100) NULL,                  -- teachers only
  employee_id    VARCHAR(30)  NULL,                  -- teachers only
  is_verified    TINYINT(1)   NOT NULL DEFAULT 0,    -- email verified
  is_active      TINYINT(1)   NOT NULL DEFAULT 1,
  created_at     DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (id),
  UNIQUE KEY uq_users_email (email),
  UNIQUE KEY uq_users_student_id (student_id),       -- multiple NULLs allowed
  KEY idx_users_role (role),
  KEY idx_users_dept_intake (department_id, intake, section),
  CONSTRAINT fk_users_department
    FOREIGN KEY (department_id) REFERENCES departments (id)
    ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB;



-- ---------------------------------------------------------------------
-- teacher_courses (which teacher reviews which course)
-- ---------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS teacher_courses (
  id          INT UNSIGNED NOT NULL AUTO_INCREMENT,
  teacher_id  INT UNSIGNED NOT NULL,
  course_id   INT UNSIGNED NOT NULL,
  PRIMARY KEY (id),
  UNIQUE KEY uq_teacher_course (teacher_id, course_id),
  KEY idx_tc_course (course_id),
  CONSTRAINT fk_tc_teacher
    FOREIGN KEY (teacher_id) REFERENCES users (id)
    ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT fk_tc_course
    FOREIGN KEY (course_id) REFERENCES courses (id)
    ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB;

-- ---------------------------------------------------------------------
-- notes (uploaded PDFs: notes and suggestions)
-- ---------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS notes (
  id                INT UNSIGNED NOT NULL AUTO_INCREMENT,
  uploader_id       INT UNSIGNED NOT NULL,
  course_id         INT UNSIGNED NOT NULL,
  title             VARCHAR(200) NOT NULL,
  description       TEXT         NULL,               -- optional
  type              ENUM('note','suggestion') NOT NULL DEFAULT 'note',
  intake            VARCHAR(10)  NOT NULL,
  section           VARCHAR(10)  NULL,
  file              VARCHAR(255) NOT NULL,           -- path from Django storage
  file_type         ENUM('pdf','video') NOT NULL DEFAULT 'pdf', -- pdf or video upload
  file_hash         CHAR(64)     NOT NULL,           -- SHA-256, blocks duplicates
  page_count        INT UNSIGNED NULL,
  ocr_used          TINYINT(1)   NOT NULL DEFAULT 0, -- set during preprocessing
  review_status     ENUM('pending','approved','rejected') NOT NULL DEFAULT 'pending',
  processing_status ENUM('processing','ready','failed')   NOT NULL DEFAULT 'processing',
  rating_avg        DECIMAL(3,2) NOT NULL DEFAULT 0.00,  -- cached from ratings
  rating_count      INT UNSIGNED NOT NULL DEFAULT 0,     -- cached from ratings
  view_count        INT UNSIGNED NOT NULL DEFAULT 0,    -- cached from note_daily_views
  approved_at       DATETIME     NULL,               -- used for feed ordering
  created_at        DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (id),
  UNIQUE KEY uq_notes_file_hash (file_hash),
  KEY idx_notes_course_intake_section (course_id, intake, section),
  KEY idx_notes_status_approved (review_status, approved_at),
  KEY idx_notes_uploader (uploader_id, review_status),
  FULLTEXT KEY ft_notes_title_desc (title, description),
  CONSTRAINT fk_notes_uploader
    FOREIGN KEY (uploader_id) REFERENCES users (id)
    ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT fk_notes_course
    FOREIGN KEY (course_id) REFERENCES courses (id)
    ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB;

-- ---------------------------------------------------------------------
-- reviews (teacher decisions, also the audit log)
-- ---------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS reviews (
  id          INT UNSIGNED NOT NULL AUTO_INCREMENT,
  note_id     INT UNSIGNED NOT NULL,
  teacher_id  INT UNSIGNED NOT NULL,
  decision    ENUM('pending','approved','rejected') NOT NULL,
  comment     TEXT         NULL,                     -- reason shown to the student
  created_at  DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (id),
  KEY idx_reviews_note (note_id),
  KEY idx_reviews_teacher (teacher_id, created_at),
  CONSTRAINT fk_reviews_note
    FOREIGN KEY (note_id) REFERENCES notes (id)
    ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT fk_reviews_teacher
    FOREIGN KEY (teacher_id) REFERENCES users (id)
    ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB;

-- ---------------------------------------------------------------------
-- ratings (1 to 5 stars, one per user per note)
-- ---------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS ratings (
  id          INT UNSIGNED NOT NULL AUTO_INCREMENT,
  note_id     INT UNSIGNED NOT NULL,
  user_id     INT UNSIGNED NOT NULL,
  stars       TINYINT UNSIGNED NOT NULL,
  created_at  DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (id),
  UNIQUE KEY uq_ratings_note_user (note_id, user_id),
  KEY idx_ratings_user (user_id),
  CONSTRAINT chk_ratings_stars CHECK (stars BETWEEN 1 AND 5),
  CONSTRAINT fk_ratings_note
    FOREIGN KEY (note_id) REFERENCES notes (id)
    ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT fk_ratings_user
    FOREIGN KEY (user_id) REFERENCES users (id)
    ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS comments (
  id         INT UNSIGNED NOT NULL AUTO_INCREMENT,
  note_id    INT UNSIGNED NOT NULL,
  user_id    INT UNSIGNED NOT NULL,
  body       TEXT NOT NULL,
  created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (id),
  KEY idx_comments_note (note_id, created_at),
  CONSTRAINT fk_comments_note FOREIGN KEY (note_id) REFERENCES notes (id) ON DELETE CASCADE,
  CONSTRAINT fk_comments_user FOREIGN KEY (user_id) REFERENCES users (id) ON DELETE CASCADE
) ENGINE=InnoDB;

-- ---------------------------------------------------------------------
-- daily views (track unique daily views per note)
-- ---------------------------------------------------------------------

CREATE TABLE note_daily_views (
  id         BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  note_id    INT UNSIGNED NOT NULL,
  viewer_id  INT UNSIGNED NOT NULL,
  view_date  DATE NOT NULL,
  created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (id),
  UNIQUE KEY uq_note_daily_viewer_day (note_id, viewer_id, view_date),
  KEY idx_note_daily_note_date (note_id, view_date),
  CONSTRAINT fk_note_daily_views_note
    FOREIGN KEY (note_id) REFERENCES notes (id) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT fk_note_daily_views_viewer
    FOREIGN KEY (viewer_id) REFERENCES users (id) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB;

-- ---------------------------------------------------------------------
-- note_ai_tags (AI-generated subject/tags/summary per note)
-- ---------------------------------------------------------------------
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

-- ---------------------------------------------------------------------
-- follows (user follows user)
-- ---------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS follows (
  id            INT UNSIGNED NOT NULL AUTO_INCREMENT,
  follower_id   INT UNSIGNED NOT NULL,
  following_id  INT UNSIGNED NOT NULL,
  created_at    DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (id),
  UNIQUE KEY uq_follows_pair (follower_id, following_id),
  KEY idx_follows_following (following_id),
  CONSTRAINT fk_follows_follower
    FOREIGN KEY (follower_id) REFERENCES users (id)
    ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT fk_follows_following
    FOREIGN KEY (following_id) REFERENCES users (id)
    ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB;

-- ---------------------------------------------------------------------
-- notifications
-- ---------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS notifications (
  id          INT UNSIGNED NOT NULL AUTO_INCREMENT,
  user_id     INT UNSIGNED NOT NULL,                 -- recipient
  type        ENUM('new_pending_note','note_approved','note_rejected',
                   'followed_user_upload','rank_updated') NOT NULL,
  note_id     INT UNSIGNED NULL,
  message     VARCHAR(255) NULL,
  is_read     TINYINT(1)   NOT NULL DEFAULT 0,
  created_at  DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (id),
  KEY idx_notifications_user (user_id, is_read, created_at),
  CONSTRAINT fk_notifications_user
    FOREIGN KEY (user_id) REFERENCES users (id)
    ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT fk_notifications_note
    FOREIGN KEY (note_id) REFERENCES notes (id)
    ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB;

-- ---------------------------------------------------------------------
-- reports (flagged notes)
-- ---------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS reports (
  id           INT UNSIGNED NOT NULL AUTO_INCREMENT,
  note_id      INT UNSIGNED NOT NULL,
  reporter_id  INT UNSIGNED NOT NULL,
  reason       TEXT         NOT NULL,
  status       ENUM('open','resolved') NOT NULL DEFAULT 'open',
  created_at   DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (id),
  KEY idx_reports_status (status, created_at),
  KEY idx_reports_note (note_id),
  CONSTRAINT fk_reports_note
    FOREIGN KEY (note_id) REFERENCES notes (id)
    ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT fk_reports_reporter
    FOREIGN KEY (reporter_id) REFERENCES users (id)
    ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB;

-- ---------------------------------------------------------------------
-- rank_titles (points ranges -> display titles)
-- ---------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS rank_titles (
  title       VARCHAR(50) NOT NULL,
  start_point INT UNSIGNED NOT NULL,
  end_point   INT UNSIGNED NOT NULL,
  PRIMARY KEY (title),
  UNIQUE KEY uq_rank_titles_start (start_point),
  UNIQUE KEY uq_rank_titles_end (end_point),
  CONSTRAINT chk_rank_titles_range CHECK (end_point >= start_point)
) ENGINE=InnoDB;

INSERT IGNORE INTO rank_titles (title, start_point, end_point) VALUES
  ('Newbie', 0, 49),
  ('Pupil', 50, 149),
  ('Expert', 150, 349),
  ('Master', 350, 699),
  ('Grandmaster', 700, 1199),
  ('Legendary Grandmaster', 1200, 4294967295);

-- ---------------------------------------------------------------------
-- user_rankings (API-maintained points, titles and positions)
-- ---------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS user_rankings (
  user_id            INT UNSIGNED NOT NULL,
  points             INT UNSIGNED NOT NULL DEFAULT 0,
  rank_title         VARCHAR(50) NOT NULL DEFAULT 'Newbie',
  approved_uploads   INT UNSIGNED NOT NULL DEFAULT 0,
  ratings_received   INT UNSIGNED NOT NULL DEFAULT 0,
  views_received     INT UNSIGNED NOT NULL DEFAULT 0,
  followers          INT UNSIGNED NOT NULL DEFAULT 0,
  comments_received  INT UNSIGNED NOT NULL DEFAULT 0,
  completed_reviews  INT UNSIGNED NOT NULL DEFAULT 0,
  is_ranked          TINYINT(1) NOT NULL DEFAULT 1,
  rank_global        INT UNSIGNED NULL,
  rank_department    INT UNSIGNED NULL,
  stats_updated_at   DATETIME NULL,
  rank_updated_at    DATETIME NULL,
  PRIMARY KEY (user_id),
  KEY idx_user_rankings_points (points DESC),
  KEY idx_user_rankings_ranked_points (is_ranked, points DESC),
  KEY idx_user_rankings_title (rank_title),
  KEY idx_user_rankings_global_rank (rank_global),
  KEY idx_user_rankings_department_rank (rank_department),
  CONSTRAINT fk_user_rankings_user
    FOREIGN KEY (user_id) REFERENCES users (id)
    ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT fk_user_rankings_title
    FOREIGN KEY (rank_title) REFERENCES rank_titles (title)
    ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB;

-- ---------------------------------------------------------------------
-- Triggers: rules that a CHECK constraint cannot express here
-- (MySQL does not allow CHECK on columns used in FK referential actions)
-- ---------------------------------------------------------------------
DELIMITER $$

-- A user cannot follow themselves
CREATE TRIGGER trg_follows_no_self
BEFORE INSERT ON follows
FOR EACH ROW
BEGIN
  IF NEW.follower_id = NEW.following_id THEN
    SIGNAL SQLSTATE '45000'
      SET MESSAGE_TEXT = 'A user cannot follow themselves';
  END IF;
END$$

-- A user cannot rate their own note
CREATE TRIGGER trg_ratings_no_self
BEFORE INSERT ON ratings
FOR EACH ROW
BEGIN
  IF NEW.user_id = (SELECT uploader_id FROM notes WHERE id = NEW.note_id) THEN
    SIGNAL SQLSTATE '45000'
      SET MESSAGE_TEXT = 'A user cannot rate their own note';
  END IF;
END$$

-- 1. A teacher submits a decision
CREATE TRIGGER trg_reviews_after_insert
AFTER INSERT ON reviews
FOR EACH ROW
BEGIN
  UPDATE notes
  SET review_status = NEW.decision,
      approved_at   = CASE WHEN NEW.decision = 'approved' THEN NOW() ELSE NULL END
  WHERE id = NEW.note_id;
END$$

-- 2. A decision is changed (for example rejected -> approved)
CREATE TRIGGER trg_reviews_after_update
AFTER UPDATE ON reviews
FOR EACH ROW
BEGIN
  -- only react to a real change, and only if this is the note's latest review
  IF NEW.decision <> OLD.decision
     AND NEW.id = (SELECT MAX(r.id) FROM reviews r WHERE r.note_id = NEW.note_id) THEN
    UPDATE notes
    SET review_status = NEW.decision,
        approved_at   = CASE WHEN NEW.decision = 'approved' THEN NOW() ELSE NULL END
    WHERE id = NEW.note_id;
  END IF;
END$$

-- 3. A review is deleted: fall back to the previous review, or to 'pending'
CREATE TRIGGER trg_reviews_after_delete
AFTER DELETE ON reviews
FOR EACH ROW
BEGIN
  UPDATE notes
  SET review_status = COALESCE(
        (SELECT r.decision FROM reviews r
         WHERE r.note_id = OLD.note_id ORDER BY r.id DESC LIMIT 1),
        'pending'),
      approved_at = CASE
        WHEN review_status = 'approved' THEN COALESCE(approved_at, NOW())
        ELSE NULL END
  WHERE id = OLD.note_id;
END$$

DELIMITER ;

-- ---------------------------------------------------------------------
-- Optional sample data (uncomment to test)
-- ---------------------------------------------------------------------
-- INSERT INTO departments (name, code) VALUES ('Computer Science and Engineering', 'CSE');
-- INSERT INTO courses (code, title, department_id) VALUES ('CSE220', 'Data Structures', 1);