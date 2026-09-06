-- UVentrant — Mastery schema (migration 004)
-- PostgreSQL
-- Depends on: 002_knowledge_schema.sql
-- Note: user_id references the MongoDB User._id as a string, since
-- users live in MongoDB per this project's split-database design.

BEGIN;

CREATE TABLE student_progress (
    id                   SERIAL PRIMARY KEY,
    user_id              TEXT NOT NULL,
    canonical_concept_id INTEGER NOT NULL REFERENCES canonical_concepts (id) ON DELETE CASCADE,
    mastery_level        NUMERIC(5,2) NOT NULL DEFAULT 0 CHECK (mastery_level BETWEEN 0 AND 100),
    last_practiced       TIMESTAMPTZ,
    created_at           TIMESTAMPTZ NOT NULL DEFAULT now(),
    updated_at           TIMESTAMPTZ NOT NULL DEFAULT now(),
    UNIQUE (user_id, canonical_concept_id)
);
CREATE INDEX idx_student_progress_user ON student_progress (user_id);
CREATE INDEX idx_student_progress_concept ON student_progress (canonical_concept_id);

COMMIT;
