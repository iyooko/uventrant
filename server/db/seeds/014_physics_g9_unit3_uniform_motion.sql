-- Seed: missing subsection plus canonical concepts for Physics Grade 9,
-- Unit 3 "Motion in a Straight Line".
-- Sources: "Uniform Motion" (page 52) and "Graphical Representation of
-- Motion" (page 53).
-- Concepts are verbatim/near-verbatim textbook definitions.
-- Idempotent script. Follows the pattern of seed 013.

BEGIN;

-- 1. Subsection omitted from the original table of contents seed.
INSERT INTO subsections (unit_id, title, page_number, body_read)
SELECT
    (SELECT id FROM textbook_units
     WHERE subject_id = (SELECT id FROM subjects WHERE name = 'Physics')
       AND grade_id = (SELECT id FROM grades WHERE number = 9)
       AND unit_number = 3),
    'Graphical Representation of Motion', 53, false
ON CONFLICT (unit_id, title) DO NOTHING;

-- 2. Canonical concepts.
INSERT INTO canonical_concepts (name, description)
VALUES
    ('Uniform motion', 'The motion of an object along a straight line with a constant velocity or speed in a given direction; the position of the object changes at the same rate.'),
    ('Slope of a position-time graph', 'Represents the average velocity of an object.')
ON CONFLICT (name) DO NOTHING;

-- Link "Uniform motion" to "Uniform Motion" and
-- "Slope of a position-time graph" to "Graphical Representation of Motion".
INSERT INTO concept_occurrences (canonical_concept_id, subsection_id)
SELECT cc.id, s.id
FROM canonical_concepts cc
JOIN (VALUES
    ('Uniform motion', 'Uniform Motion'),
    ('Slope of a position-time graph', 'Graphical Representation of Motion')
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
