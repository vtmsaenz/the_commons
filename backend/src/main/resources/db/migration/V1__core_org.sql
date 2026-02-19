

-- -------------------------
-- Core organization tables
-- -------------------------
CREATE TABLE IF NOT EXISTS district (
  id              BIGSERIAL PRIMARY KEY,
  name            TEXT NOT NULL
);

CREATE TABLE IF NOT EXISTS school (
  id              BIGSERIAL PRIMARY KEY,
  district_id     BIGINT NOT NULL REFERENCES district(id) ON DELETE RESTRICT,
  name            TEXT NOT NULL
);

CREATE INDEX IF NOT EXISTS idx_school_district_id ON school(district_id);

CREATE TABLE IF NOT EXISTS department (
  id              BIGSERIAL PRIMARY KEY,
  school_id       BIGINT NOT NULL REFERENCES school(id) ON DELETE RESTRICT,
  department_code TEXT NOT NULL, -- ENG, MATH, SS, SCI, FA
  name            TEXT NOT NULL
);

CREATE UNIQUE INDEX IF NOT EXISTS uq_department_school_code
  ON department(school_id, department_code);

CREATE INDEX IF NOT EXISTS idx_department_school_id ON department(school_id);

CREATE TABLE IF NOT EXISTS subject_level (
  id              BIGSERIAL PRIMARY KEY,
  department_id   BIGINT NOT NULL REFERENCES department(id) ON DELETE RESTRICT,
  name            TEXT NOT NULL,           -- English I, English II Pre-AP, AP Lit, etc.
  course_code     TEXT NULL,               -- optional internal code
  is_active       BOOLEAN NOT NULL DEFAULT TRUE
);

CREATE INDEX IF NOT EXISTS idx_subject_level_department_id ON subject_level(department_id);
