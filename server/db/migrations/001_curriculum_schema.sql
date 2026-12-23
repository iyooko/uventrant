-- UVentrant — Curriculum schema (migration 001)
-- PostgreSQL

BEGIN;

-- ---------------------------------------------------------------
-- Subjects: academic subjects the student studies
-- ---------------------------------------------------------------
CREATE TABLE subjects (
    id         SERIAL PRIMARY KEY,
    name       TEXT NOT NULL UNIQUE,
    track      TEXT NOT NULL DEFAULT 'universal', -- e.g. 'universal', 'math', 'physics'
    created_at TIMESTAMPTZ NOT NULL DEFAULT now()
);

-- ---------------------------------------------------------------
-- Grades: school grades 1..12 (or however far the curriculum goes)
-- ---------------------------------------------------------------
CREATE TABLE grades (
    id         SERIAL PRIMARY KEY,
    number     INTEGER NOT NULL UNIQUE CHECK (number > 0),
    created_at TIMESTAMPTZ NOT NULL DEFAULT now()
);

-- ---------------------------------------------------------------
-- Textbook units: chapters/units within a subject+grade combo
-- ---------------------------------------------------------------
CREATE TABLE textbook_units (
    id          SERIAL PRIMARY KEY,
    subject_id  INTEGER NOT NULL REFERENCES subjects (id) ON DELETE CASCADE,
    grade_id    INTEGER NOT NULL REFERENCES grades (id) ON DELETE CASCADE,
    unit_number INTEGER NOT NULL CHECK (unit_number > 0),
    title       TEXT NOT NULL,
    source_type TEXT NOT NULL DEFAULT 'textbook', -- 'textbook', 'workbook', 'other'
    created_at  TIMESTAMPTZ NOT NULL DEFAULT now(),

    UNIQUE (subject_id, grade_id, unit_number)
);

CREATE INDEX idx_textbook_units_subject_grade
    ON textbook_units (subject_id, grade_id);

-- ---------------------------------------------------------------
-- Subsections: individual lesson articles under a unit, with read state
-- NOTE: The live database constraint is UNIQUE (unit_id, title); this
-- migration file is out of date where it still lists UNIQUE (unit_id, page_number).
-- ---------------------------------------------------------------
CREATE TABLE subsections (
    id           SERIAL PRIMARY KEY,
    unit_id      INTEGER NOT NULL REFERENCES textbook_units (id) ON DELETE CASCADE,
    title        TEXT NOT NULL,
    page_number  INTEGER CHECK (page_number > 0),
    body_read    BOOLEAN NOT NULL DEFAULT FALSE,
    created_at   TIMESTAMPTZ NOT NULL DEFAULT now(),

    UNIQUE (unit_id, page_number)
);

CREATE INDEX idx_subsections_unit
    ON subsections (unit_id);

COMMIT;