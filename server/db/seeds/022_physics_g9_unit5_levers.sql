-- Seed: more canonical concepts for Physics Grade 9, Unit 5
-- "Simple Machines".
-- Source: "Mechanical Advantage, Velocity Ratio and Efficiency of
-- Simple Machine" (page 96).
-- Concepts are verbatim/near-verbatim textbook definitions.
-- Idempotent script. Follows the pattern of seed 021.

BEGIN;

-- 1. Canonical concepts.
INSERT INTO canonical_concepts (name, description)
VALUES
    ('Efficiency', 'The ratio between work output and work input, often expressed as a percentage. Formula: efficiency = work output divided by work input, times 100.'),
    ('Lever', 'A rigid bar of wood or metal which is free to turn about a supporting point called the fulcrum.'),
    ('Fulcrum', 'The pivot point of a lever.'),
    ('Load arm', 'The part of the lever that extends from the fulcrum to the mass being moved.'),
    ('Effort arm', 'The part of the lever that extends from the fulcrum to where the force is applied.'),
    ('First-class lever', 'A lever where the fulcrum is always located between the load and the effort. Examples: seesaw, scissors, a crow bar.')
ON CONFLICT (name) DO NOTHING;

-- Link all six concepts to "Mechanical Advantage, Velocity Ratio and
-- Efficiency of Simple Machine" (page 96).
INSERT INTO concept_occurrences (canonical_concept_id, subsection_id)
SELECT cc.id, s.id
FROM canonical_concepts cc
JOIN (VALUES
    ('Efficiency', 'Mechanical Advantage, Velocity Ratio and Efficiency of Simple Machine'),
    ('Lever', 'Mechanical Advantage, Velocity Ratio and Efficiency of Simple Machine'),
    ('Fulcrum', 'Mechanical Advantage, Velocity Ratio and Efficiency of Simple Machine'),
    ('Load arm', 'Mechanical Advantage, Velocity Ratio and Efficiency of Simple Machine'),
    ('Effort arm', 'Mechanical Advantage, Velocity Ratio and Efficiency of Simple Machine'),
    ('First-class lever', 'Mechanical Advantage, Velocity Ratio and Efficiency of Simple Machine')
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