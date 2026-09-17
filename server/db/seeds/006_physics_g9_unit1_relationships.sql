-- Seed: concept_relationships for Physics G9 Unit 1 historical
-- contributors -> branches of physics / classical-vs-modern framing.
-- Evidence tier: SOURCE_EXPLICIT — the textbook literally states each link:
--   - Newton "laid the foundations for classical physics/ classical mechanics"
--   - Faraday "contributed a lot to the field of electromagnetism"
--   - Joule's work "helped lay the foundation for the laws of thermodynamics"
--   - Curie "conducted pioneering research in the field of nuclear physics"
--   - Einstein's relativity theory had "profound impact on classical mechanics"
-- Depends on: 003 (branch concepts), 005 (contributors + framing concept).
-- Idempotent: ON CONFLICT on the (from_concept_id, to_concept_id,
-- relationship_type) unique constraint from migration 002.
-- Requires all referenced concepts to already exist (seeded earlier),
-- so ids are looked up by name.

BEGIN;

INSERT INTO concept_relationships
    (from_concept_id, to_concept_id, relationship_type, evidence_tier, notes)
SELECT from_cc.id, to_cc.id, seed.rel, seed.tier, seed.text
FROM (VALUES
    ('Isaac Newton', 'Mechanics', 'continuation'::relationship_type,
     'SOURCE_EXPLICIT'::evidence_tier,
     'Textbook states Newton laid the foundations for classical physics/ classical mechanics.'),
    ('Michael Faraday', 'Electromagnetism', 'continuation'::relationship_type,
     'SOURCE_EXPLICIT'::evidence_tier,
     'Textbook states Faraday contributed a lot to the field of electromagnetism.'),
    ('James Prescott Joule', 'Thermodynamics', 'continuation'::relationship_type,
     'SOURCE_EXPLICIT'::evidence_tier,
     'Textbook states Joule''s work helped lay the foundation for the laws of thermodynamics.'),
    ('Marie Curie', 'Nuclear Physics', 'continuation'::relationship_type,
     'SOURCE_EXPLICIT'::evidence_tier,
     'Textbook states Curie conducted pioneering research in the field of nuclear physics.'),
    ('Albert Einstein', 'Classical Physics vs Modern Physics', 'continuation'::relationship_type,
     'SOURCE_EXPLICIT'::evidence_tier,
     'Textbook credits Einstein''s relativity theory with a profound impact on classical mechanics.')
) AS seed(from_name, to_name, rel, tier, text)
JOIN canonical_concepts from_cc ON from_cc.name = seed.from_name
JOIN canonical_concepts to_cc   ON to_cc.name = seed.to_name
ON CONFLICT (from_concept_id, to_concept_id, relationship_type) DO NOTHING;

COMMIT;
