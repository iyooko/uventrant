-- Seed: more canonical concepts for Physics Grade 9, Unit 5
-- "Simple Machines".
-- Sources: "Classification of Simple Machines" (page 93) and
-- "Mechanical Advantage, Velocity Ratio and Efficiency of Simple
-- Machine" (page 96).
-- Concepts are verbatim/near-verbatim textbook definitions.
-- Idempotent script. Follows the pattern of seed 020.

BEGIN;

-- 1. Canonical concepts.
INSERT INTO canonical_concepts (name, description)
VALUES
    ('Speed multiplier', 'A simple machine designed so that the distance moved by the load is greater than the distance moved by the effort in the same time.'),
    ('Direction changer', 'A machine designed so that the load is moved in a different direction to the effort.'),
    ('Mechanical advantage', 'The ratio of output force (load) to input force (effort). Formula: M.A = load / effort.'),
    ('Velocity ratio', 'The ratio of the distance moved by the effort to the distance moved by the load.'),
    ('Actual mechanical advantage', 'The ratio of load and effort considering energy losses due to friction in the real world.'),
    ('Ideal mechanical advantage', 'The ratio of load and effort without considering energy losses due to friction.')
ON CONFLICT (name) DO NOTHING;

-- Link "Speed multiplier" and "Direction changer" to "Classification
-- of Simple Machines" (page 93), the remainder to "Mechanical
-- Advantage, Velocity Ratio and Efficiency of Simple Machine" (page 96).
INSERT INTO concept_occurrences (canonical_concept_id, subsection_id)
SELECT cc.id, s.id
FROM canonical_concepts cc
JOIN (VALUES
    ('Speed multiplier', 'Classification of Simple Machines'),
    ('Direction changer', 'Classification of Simple Machines'),
    ('Mechanical advantage', 'Mechanical Advantage, Velocity Ratio and Efficiency of Simple Machine'),
    ('Velocity ratio', 'Mechanical Advantage, Velocity Ratio and Efficiency of Simple Machine'),
    ('Actual mechanical advantage', 'Mechanical Advantage, Velocity Ratio and Efficiency of Simple Machine'),
    ('Ideal mechanical advantage', 'Mechanical Advantage, Velocity Ratio and Efficiency of Simple Machine')
) AS v(concept_name, subsection_title)
    ON cc.name = v.concept_name
JOIN subsections s ON s.title = v.subsection_title
JOIN textbook_units tu ON tu.id = s.unit_id
JOIN subjects subj ON subj.id = tu.subject_id
JOIN grades g ON g.id = tu.grade_id
WHERE subj.name = 'Physics'
  AND g.number = 9
  AND tu.unit_number = 5
ON CONFLICT (canonical_concept_id, subsection_id) DO NOTHING;

COMMIT;