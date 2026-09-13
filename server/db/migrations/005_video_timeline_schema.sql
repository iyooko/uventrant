-- UVentrant — Video timeline schema (migration 005)
-- PostgreSQL
-- Depends on: 002_knowledge_schema.sql (canonical_concepts)
--
-- Timeline order is NOT stored here: it comes from walking
-- concept_relationships in prerequisite order, not manual sequencing.

BEGIN;

CREATE TABLE concept_videos (
    id                   SERIAL PRIMARY KEY,
    canonical_concept_id INTEGER NOT NULL REFERENCES canonical_concepts (id) ON DELETE CASCADE,
    teacher_name         TEXT,
    video_url            TEXT NOT NULL,
    duration_seconds     INTEGER,
    sequence_hint        INTEGER,
    created_at           TIMESTAMPTZ NOT NULL DEFAULT now()
);
CREATE INDEX idx_concept_videos_concept ON concept_videos (canonical_concept_id);

COMMENT ON TABLE concept_videos IS
    'Timeline order comes from walking concept_relationships in prerequisite order, not manual sequencing (sequence_hint is only a tiebreaker).';

COMMIT;