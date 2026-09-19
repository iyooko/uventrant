-- Seed: subsection plus canonical concept for Physics Grade 9, Unit 4
-- "Force, Work, Energy and Power".
-- Source: "Power" (page 80).
-- Concepts are verbatim/near-verbatim textbook definitions.
-- Idempotent script. Follows the pattern of seed 018.

BEGIN;

-- 1. Subsection.
INSERT INTO subsections (unit_id, title, page_number, body_read)
SELECT
    (SELECT id FROM textbook_units
     WHERE subject_id = (SELECT id FROM subjects WHERE name = 'Physics')
       AND grade_id = (SELECT id FROM grades WHERE number = 9)
       AND unit_number = 4),
    'Power', 80, false
ON CONFLICT (unit_id, title) DO NOTHING;

-- 2. Canonical concept.
INSERT INTO canonical_concepts (name, description)
VALUES
    ('Power', 'The rate at which work is done or the rate at which energy is being transferred; a scalar quantity. Formula: P = W/t. SI unit: watt (W), where 1 watt = 1 Joule per second.')
ON CONFLICT (name) DO NOTHING;

-- Link "Power" to "Power" (page 80).
INSERT INTO concept_occurrences (canonical_concept_id, subsection_id)
SELECT cc.id, s.id
FROM canonical_concepts cc
JOIN (VALUES
    ('Power', 'Power')
) AS v(concept_name, subsection_title)
    ON cc.name = v.concept_name
JOIN subsections s ON s.title = v.subsection_title
JOIN textbook_units tu ON tu.id = s.unit_id
JOIN subjects subj ON subj.id = tu.subject_id
JOIN grades g ON g.id = tu.grade_id
WHERE subj.name = 'Physics'
  AND g.number = 9
  AND tu.unit_number = 4
ON CONFLICT (canonical_concept_id, subsection_id) DO NOTHING;

COMMIT;