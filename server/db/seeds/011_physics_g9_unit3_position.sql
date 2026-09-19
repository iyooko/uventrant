-- Seed: Physics Grade 9, Unit 3 "Motion in a Straight Line" — unit,
-- subsections, and canonical concepts from "Position, Distance and
-- Displacement" (page 40).
-- Concepts are verbatim/near-verbatim textbook definitions.
-- Idempotent script. Follows the pattern of seed 007.

BEGIN;

-- 1. Unit 3 row (subject/grade already exist from seed 001).
INSERT INTO textbook_units (subject_id, grade_id, unit_number, title)
SELECT
    (SELECT id FROM subjects WHERE name = 'Physics'),
    (SELECT id FROM grades WHERE number = 9),
    3,
    'Motion in a Straight Line'
ON CONFLICT (subject_id, grade_id, unit_number) DO NOTHING;

-- Update title in case the placeholder row already exists from a prior run
UPDATE textbook_units
SET title = 'Motion in a Straight Line'
WHERE subject_id = (SELECT id FROM subjects WHERE name = 'Physics')
  AND grade_id = (SELECT id FROM grades WHERE number = 9)
  AND unit_number = 3;

-- 2. Subsections: table of contents only read so far, body_read = false.
INSERT INTO subsections (unit_id, title, page_number, body_read)
SELECT
    (SELECT id FROM textbook_units
     WHERE subject_id = (SELECT id FROM subjects WHERE name = 'Physics')
       AND grade_id = (SELECT id FROM grades WHERE number = 9)
       AND unit_number = 3),
    v.title, v.page_number, false
FROM (VALUES
    ('Position, Distance and Displacement', 40),
    ('Average Speed and Instantaneous Speed', 45),
    ('Average Velocity and Instantaneous Velocity', 47),
    ('Acceleration', 50),
    ('Uniform Motion', 52)
) AS v(title, page_number)
ON CONFLICT (unit_id, title) DO NOTHING;

-- 3. Canonical concepts from "Position, Distance and Displacement".
INSERT INTO canonical_concepts (name, description)
VALUES
    ('Frame of reference', 'A set of coordinates that can be used to determine positions of objects.'),
    ('Motion', 'The change in the position of the object with respect to a fixed point as time passes.'),
    ('Position', 'A measurement of a location, with respect to some reference point (usually an origin).'),
    ('Distance', 'The total path length traveled by a body; a scalar quantity. SI unit: meter (m).'),
    ('Displacement', 'The change in an object''s position; a vector quantity, independent of path length.')
ON CONFLICT (name) DO NOTHING;

-- Link them to the "Position, Distance and Displacement" subsection.
INSERT INTO concept_occurrences (canonical_concept_id, subsection_id)
SELECT cc.id, s.id
FROM canonical_concepts cc
JOIN subsections s ON s.title = 'Position, Distance and Displacement'
JOIN textbook_units tu ON tu.id = s.unit_id
JOIN subjects subj ON subj.id = tu.subject_id
JOIN grades g ON g.id = tu.grade_id
WHERE cc.name IN (
        'Frame of reference',
        'Motion',
        'Position',
        'Distance',
        'Displacement'
    )
  AND subj.name = 'Physics'
  AND g.number = 9
  AND tu.unit_number = 3
ON CONFLICT (canonical_concept_id, subsection_id) DO NOTHING;

COMMIT;
