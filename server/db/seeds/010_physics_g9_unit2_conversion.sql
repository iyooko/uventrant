-- Seed: canonical concept for Physics Grade 9, Unit 2, "Unit conversion".
-- Concepts are verbatim/near-verbatim textbook definitions.
-- Idempotent script. Follows the pattern of seed 009.

BEGIN;

INSERT INTO canonical_concepts (name, description)
VALUES
    ('Unit conversion', 'Conversion between different units of measurement for the same physical quantity, typically through multiplicative conversion factors.')
ON CONFLICT (name) DO NOTHING;

-- Link "Unit conversion" to "Unit conversion".
INSERT INTO concept_occurrences (canonical_concept_id, subsection_id)
SELECT cc.id, s.id
FROM canonical_concepts cc
JOIN (VALUES
    ('Unit conversion', 'Unit conversion')
) AS v(concept_name, subsection_title)
    ON cc.name = v.concept_name
JOIN subsections s ON s.title = v.subsection_title
JOIN textbook_units tu ON tu.id = s.unit_id
JOIN subjects subj ON subj.id = tu.subject_id
JOIN grades g ON g.id = tu.grade_id
WHERE subj.name = 'Physics'
  AND g.number = 9
  AND tu.unit_number = 2
ON CONFLICT (canonical_concept_id, subsection_id) DO NOTHING;

COMMIT;
