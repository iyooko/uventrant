-- Seed: missing subsection plus canonical concepts for Physics Grade 9,
-- Unit 4 "Force, Work, Energy and Power".
-- Sources: "The Concept of Force" (page 64), "Newton's Laws of Motion"
-- (page 67), "Forces of Friction" (page 73), "Kinetic and Potential
-- Energies" (page 76).
-- Concepts are verbatim/near-verbatim textbook definitions.
-- Idempotent script. Follows the pattern of seed 019.

BEGIN;

-- 1. Missing subsection: 4.3 Forces of Friction (page 73).
INSERT INTO subsections (unit_id, title, page_number, body_read)
SELECT
    (SELECT id FROM textbook_units
     WHERE subject_id = (SELECT id FROM subjects WHERE name = 'Physics')
       AND grade_id = (SELECT id FROM grades WHERE number = 9)
       AND unit_number = 4),
    'Forces of Friction', 73, false
ON CONFLICT (unit_id, title) DO NOTHING;

-- 2. Canonical concepts.
INSERT INTO canonical_concepts (name, description)
VALUES
    ('Normal force', 'A type of force; listed as an example of forces alongside friction force and the force of gravity.'),
    ('Gravitational force', 'A non-contact force between an object and the earth.'),
    ('Inertial frame of reference', 'A reference frame in which Newton''s first law of motion is valid; any frame moving at constant velocity relative to an inertial frame is also inertial.'),
    ('Force of friction', 'A resistance to the motion of an object from a rough surface; denoted by f.'),
    ('Static friction', 'A kind of friction that exists between two surfaces in contact when one body tends to slide over the other without moving.'),
    ('Kinetic friction', 'The friction between two contacting surfaces when one of them slides over the other or when one body rolls over the other.'),
    ('Elastic potential energy', 'A type of potential energy; listed as an example alongside potential energy due to gravity.')
ON CONFLICT (name) DO NOTHING;

-- 3. Link concepts to subsections.
INSERT INTO concept_occurrences (canonical_concept_id, subsection_id)
SELECT cc.id, s.id
FROM canonical_concepts cc
JOIN (VALUES
    ('Normal force', 'The Concept of Force'),
    ('Gravitational force', 'The Concept of Force'),
    ('Inertial frame of reference', 'Newton''s Laws of Motion'),
    ('Force of friction', 'Forces of Friction'),
    ('Static friction', 'Forces of Friction'),
    ('Kinetic friction', 'Forces of Friction'),
    ('Elastic potential energy', 'Kinetic and Potential Energies')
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
