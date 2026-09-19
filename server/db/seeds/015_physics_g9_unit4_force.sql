-- Seed: Physics Grade 9, Unit 4 "Force, Work, Energy and Power" — unit,
-- subsections, and canonical concepts from "The Concept of Force"
-- (page 64) and "Newton's Laws of Motion" (page 67).
-- Concepts are verbatim/near-verbatim textbook definitions.
-- Idempotent script. Follows the pattern of seed 011.

BEGIN;

-- 1. Unit 4 row (subject/grade already exist from seed 001).
INSERT INTO textbook_units (subject_id, grade_id, unit_number, title)
SELECT
    (SELECT id FROM subjects WHERE name = 'Physics'),
    (SELECT id FROM grades WHERE number = 9),
    4,
    'Force, Work, Energy and Power'
ON CONFLICT (subject_id, grade_id, unit_number) DO NOTHING;

-- Update title in case the placeholder row already exists from a prior run
UPDATE textbook_units
SET title = 'Force, Work, Energy and Power'
WHERE subject_id = (SELECT id FROM subjects WHERE name = 'Physics')
  AND grade_id = (SELECT id FROM grades WHERE number = 9)
  AND unit_number = 4;

-- 2. Subsections: table of contents only read so far, body_read = false.
INSERT INTO subsections (unit_id, title, page_number, body_read)
SELECT
    (SELECT id FROM textbook_units
     WHERE subject_id = (SELECT id FROM subjects WHERE name = 'Physics')
       AND grade_id = (SELECT id FROM grades WHERE number = 9)
       AND unit_number = 4),
    v.title, v.page_number, false
FROM (VALUES
    ('The Concept of Force', 64),
    ('Newton''s Laws of Motion', 67)
) AS v(title, page_number)
ON CONFLICT (unit_id, title) DO NOTHING;

-- 3. Canonical concepts.
INSERT INTO canonical_concepts (name, description)
VALUES
    ('Force', 'A push or pull exerted on a body that changes the state of motion of the body; a vector quantity. SI unit: newton (N).'),
    ('Contact forces', 'Forces that involve physical contact between two bodies.'),
    ('Non-contact forces', 'Forces that do not involve any physical contact between objects.'),
    ('Weight', 'The magnitude of the gravitational force acting on a body, measured in Newton; directed towards the center of the earth.'),
    ('Inertia', 'A property of matter by which it continues in its existing state of rest or uniform motion in a straight line, unless changed by an external force.'),
    ('Newton''s first law of motion', 'An object at rest remains at rest, and an object moving with constant velocity continues to move the same way, as long as no net force acts on it. Mass is a measure of inertia.')
ON CONFLICT (name) DO NOTHING;

-- Link "Force" through "Weight" to "The Concept of Force" (page 64),
-- "Inertia" and "Newton's first law of motion" to "Newton's Laws of
-- Motion" (page 67).
INSERT INTO concept_occurrences (canonical_concept_id, subsection_id)
SELECT cc.id, s.id
FROM canonical_concepts cc
JOIN (VALUES
    ('Force', 'The Concept of Force'),
    ('Contact forces', 'The Concept of Force'),
    ('Non-contact forces', 'The Concept of Force'),
    ('Weight', 'The Concept of Force'),
    ('Inertia', 'Newton''s Laws of Motion'),
    ('Newton''s first law of motion', 'Newton''s Laws of Motion')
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