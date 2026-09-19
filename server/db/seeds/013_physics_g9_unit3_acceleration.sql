-- Seed: more canonical concepts for Physics Grade 9, Unit 3
-- "Motion in a Straight Line".
-- Source: "Acceleration" (page 50).
-- Concepts are verbatim/near-verbatim textbook definitions.
-- Idempotent script. Follows the pattern of seed 012.

BEGIN;

INSERT INTO canonical_concepts (name, description)
VALUES
    ('Acceleration', 'The rate of change of velocity; a vector quantity. SI unit: m/s squared (meters per second squared).'),
    ('Deceleration', 'The negative of acceleration; occurs when the velocity of a body decreases.')
ON CONFLICT (name) DO NOTHING;

-- Link both concepts to "Acceleration" (page 50).
INSERT INTO concept_occurrences (canonical_concept_id, subsection_id)
SELECT cc.id, s.id
FROM canonical_concepts cc
JOIN (VALUES
    ('Acceleration', 'Acceleration'),
    ('Deceleration', 'Acceleration')
) AS v(concept_name, subsection_title)
    ON cc.name = v.concept_name
JOIN subsections s ON s.title = v.subsection_title
JOIN textbook_units tu ON tu.id = s.unit_id
JOIN subjects subj ON subj.id = tu.subject_id
JOIN grades g ON g.id = tu.grade_id
WHERE subj.name = 'Physics'
  AND g.number = 9
  AND tu.unit_number = 3
ON CONFLICT (canonical_concept_id, subsection_id) DO NOTHING;

COMMIT;
