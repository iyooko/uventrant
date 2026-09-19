-- Seed: more canonical concepts for Physics Grade 9, Unit 4
-- "Force, Work, Energy and Power".
-- Source: "Newton's Laws of Motion" (page 67).
-- Concepts are verbatim/near-verbatim textbook definitions.
-- Idempotent script. Follows the pattern of seed 015.

BEGIN;

INSERT INTO canonical_concepts (name, description)
VALUES
    ('Newton''s second law of motion', 'The acceleration of a body is directly proportional to the net force acting on it and inversely proportional to the mass of the body. Expressed as F = ma.'),
    ('Newton''s third law of motion', 'For every action there is an equal and opposite reaction; the action and reaction forces are equal in magnitude but opposite in direction, and act on different objects.'),
    ('Acceleration due to gravity', 'Denoted g, has a constant value of 9.8 m/s squared on the surface of the earth, directed towards the center of the earth.')
ON CONFLICT (name) DO NOTHING;

-- Link all three concepts to "Newton's Laws of Motion" (page 67).
INSERT INTO concept_occurrences (canonical_concept_id, subsection_id)
SELECT cc.id, s.id
FROM canonical_concepts cc
JOIN (VALUES
    ('Newton''s second law of motion', 'Newton''s Laws of Motion'),
    ('Newton''s third law of motion', 'Newton''s Laws of Motion'),
    ('Acceleration due to gravity', 'Newton''s Laws of Motion')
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