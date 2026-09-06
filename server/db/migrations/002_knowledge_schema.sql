-- UVentrant — Knowledge schema (migration 002)
-- PostgreSQL
-- Depends on: 001_curriculum_schema.sql

BEGIN;

-- ---------------------------------------------------------------
-- Evidence tier: how confident we are in a claimed relationship
-- SOURCE_EXPLICIT      — textbook literally states the link
-- SOURCE_SUPPORTED     — strongly implied by content, not literally cited
-- PEDAGOGICAL_INFERENCE — our own educational reasoning, not textbook-derived
-- UNRESOLVED           — insufficient evidence either way
-- ---------------------------------------------------------------
CREATE TYPE evidence_tier AS ENUM (
    'SOURCE_EXPLICIT',
    'SOURCE_SUPPORTED',
    'PEDAGOGICAL_INFERENCE',
    'UNRESOLVED'
);

CREATE TYPE relationship_type AS ENUM (
    'prerequisite',
    'continuation',
    'deepening',
    'reappearance',
    'cross_subject_overlap'
);

-- ---------------------------------------------------------------
-- Canonical concepts: one row per concept, never duplicated per grade.
-- E.g. "Newton's Second Law" appears once here even if taught in
-- multiple grades — see concept_occurrences for where it appears.
-- ---------------------------------------------------------------
CREATE TABLE canonical_concepts (
    id          SERIAL PRIMARY KEY,
    name        TEXT NOT NULL UNIQUE,
    description TEXT,
    created_at  TIMESTAMPTZ NOT NULL DEFAULT now()
);

-- ---------------------------------------------------------------
-- Concept occurrences: links a canonical concept to every subsection
-- where it actually appears in the curriculum.
-- ---------------------------------------------------------------
CREATE TABLE concept_occurrences (
    id                   SERIAL PRIMARY KEY,
    canonical_concept_id INTEGER NOT NULL REFERENCES canonical_concepts (id) ON DELETE CASCADE,
    subsection_id        INTEGER NOT NULL REFERENCES subsections (id) ON DELETE CASCADE,
    created_at           TIMESTAMPTZ NOT NULL DEFAULT now(),
    UNIQUE (canonical_concept_id, subsection_id)
);
CREATE INDEX idx_concept_occurrences_concept ON concept_occurrences (canonical_concept_id);
CREATE INDEX idx_concept_occurrences_subsection ON concept_occurrences (subsection_id);

-- ---------------------------------------------------------------
-- Concept relationships: the actual knowledge graph edges.
-- Every relationship must be labeled with an evidence tier — an
-- inferred link must never be silently treated as a fact.
-- ---------------------------------------------------------------
CREATE TABLE concept_relationships (
    id                SERIAL PRIMARY KEY,
    from_concept_id   INTEGER NOT NULL REFERENCES canonical_concepts (id) ON DELETE CASCADE,
    to_concept_id     INTEGER NOT NULL REFERENCES canonical_concepts (id) ON DELETE CASCADE,
    relationship_type relationship_type NOT NULL,
    evidence_tier     evidence_tier NOT NULL,
    notes             TEXT,
    created_at        TIMESTAMPTZ NOT NULL DEFAULT now(),
    CHECK (from_concept_id <> to_concept_id),
    UNIQUE (from_concept_id, to_concept_id, relationship_type)
);
CREATE INDEX idx_concept_relationships_from ON concept_relationships (from_concept_id);
CREATE INDEX idx_concept_relationships_to ON concept_relationships (to_concept_id);

COMMENT ON TABLE concept_relationships IS
'Knowledge graph edges between canonical concepts. evidence_tier records how
confident we are: SOURCE_EXPLICIT = textbook literally states the link;
SOURCE_SUPPORTED = strongly implied but not literally cited;
PEDAGOGICAL_INFERENCE = our own educational reasoning, not textbook-derived;
UNRESOLVED = insufficient evidence either way. An inferred relationship must
never be silently upgraded to a fact-tier claim.';

-- ---------------------------------------------------------------
-- Formulas: attached to a canonical concept, not a specific occurrence,
-- since a formula belongs to the concept regardless of which grade
-- taught it.
-- ---------------------------------------------------------------
CREATE TABLE formulas (
    id                   SERIAL PRIMARY KEY,
    canonical_concept_id INTEGER NOT NULL REFERENCES canonical_concepts (id) ON DELETE CASCADE,
    expression           TEXT NOT NULL,
    variables_json       JSONB NOT NULL DEFAULT '{}'::jsonb,
    units                TEXT,
    created_at           TIMESTAMPTZ NOT NULL DEFAULT now()
);
CREATE INDEX idx_formulas_concept ON formulas (canonical_concept_id);

COMMIT;
