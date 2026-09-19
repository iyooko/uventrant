-- Seed: Physics Grade 9, Unit 5 "Simple Machines" — unit, subsections,
-- and canonical concepts from "Simple Machines and their Purposes"
-- (page 86).
-- Concepts are verbatim/near-verbatim textbook definitions.
-- Idempotent script. Follows the pattern of seed 011.

BEGIN;

-- 1. Unit 5 row (subject/grade already exist from seed 001).
INSERT INTO textbook_units (subject_id, grade_id, unit_number, title)
SELECT
    (SELECT id FROM subjects WHERE name = 'Physics'),
    (SELECT id FROM grades WHERE number = 9),
    5,
    'Simple Machines'
ON CONFLICT (subject_id, grade_id, unit_number) DO NOTHING;

-- Update title in case the placeholder row already exists from a prior run
UPDATE textbook_units
SET title = 'Simple Machines'
WHERE subject_id = (SELECT id FROM subjects WHERE name = 'Physics')
  AND grade_id = (SELECT id FROM grades WHERE number = 9)
  AND unit_number = 5;

-- 2. Subsections: table of contents only read so far, body_read = false.
INSERT INTO subsections (unit_id, title, page_number, body_read)
SELECT
    (SELECT id FROM textbook_units
     WHERE subject_id = (SELECT id FROM subjects WHERE name = 'Physics')
       AND grade_id = (SELECT id FROM grades WHERE number = 9)
       AND unit_number = 5),
    v.title, v.page_number, false
FROM (VALUES
    ('Simple Machines and their Purposes', 86),
    ('Simple Machines at Home', 89),
    ('Simple Machines at Work Place', 91),
    ('Classification of Simple Machines', 93),
    ('Mechanical Advantage, Velocity Ratio and Efficiency of Simple Machine', 96),
    ('Designing Simple Machine', 113)
) AS v(title, page_number)
ON CONFLICT (unit_id, title) DO NOTHING;

-- 3. Canonical concepts from "Simple Machines and their Purposes".
INSERT INTO canonical_concepts (name, description)
VALUES
    ('Simple machine', 'A device that requires a single force to do mechanical work; helps reduce the amount of force required to do work.'),
    ('Machine', 'A device designed to do mechanical work easily.'),
    ('Effort', 'The force applied to a machine, or the force exerted on a machine.'),
    ('Load', 'The force exerted by the machine on an object to be lifted or moved.'),
    ('Force multiplier', 'A machine that enables lifting a big load by applying small effort; load is greater than effort.'),
    ('Distance multiplier', 'A machine that enables moving a load through a large distance by moving the effort through a small distance.')
ON CONFLICT (name) DO NOTHING;

-- Link them to the "Simple Machines and their Purposes" subsection.
INSERT INTO concept_occurrences (canonical_concept_id, subsection_id)
SELECT cc.id, s.id
FROM canonical_concepts cc
JOIN subsections s ON s.title = 'Simple Machines and their Purposes'
JOIN textbook_units tu ON tu.id = s.unit_id
JOIN subjects subj ON subj.id = tu.subject_id
JOIN grades g ON g.id = tu.grade_id
WHERE cc.name IN (
        'Simple machine',
        'Machine',
        'Effort',
        'Load',
        'Force multiplier',
        'Distance multiplier'
    )
  AND subj.name = 'Physics'
  AND g.number = 9
  AND tu.unit_number = 5
ON CONFLICT (canonical_concept_id, subsection_id) DO NOTHING;

COMMIT;