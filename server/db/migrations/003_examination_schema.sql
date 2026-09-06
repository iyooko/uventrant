-- UVentrant — Examination schema (migration 003)
-- PostgreSQL
-- Depends on: 001_curriculum_schema.sql, 002_knowledge_schema.sql

BEGIN;

CREATE TABLE exam_questions (
    id            SERIAL PRIMARY KEY,
    subject_id    INTEGER NOT NULL REFERENCES subjects (id) ON DELETE CASCADE,
    year          INTEGER NOT NULL CHECK (year > 1990),
    question_text TEXT NOT NULL,
    correct_answer TEXT,
    created_at    TIMESTAMPTZ NOT NULL DEFAULT now()
);
CREATE INDEX idx_exam_questions_subject_year ON exam_questions (subject_id, year);

CREATE TABLE exam_question_concepts (
    id                   SERIAL PRIMARY KEY,
    exam_question_id     INTEGER NOT NULL REFERENCES exam_questions (id) ON DELETE CASCADE,
    canonical_concept_id INTEGER NOT NULL REFERENCES canonical_concepts (id) ON DELETE CASCADE,
    UNIQUE (exam_question_id, canonical_concept_id)
);
CREATE INDEX idx_eqc_question ON exam_question_concepts (exam_question_id);
CREATE INDEX idx_eqc_concept ON exam_question_concepts (canonical_concept_id);

COMMIT;
