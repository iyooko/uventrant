-- Seed: subsection plus canonical concepts for Physics Grade 9, Unit 4
-- "Force, Work, Energy and Power".
-- Source: "Kinetic and Potential Energies" (page 76).
-- Concepts are verbatim/near-verbatim textbook definitions.
-- Idempotent script. Follows the pattern of seed 017.

BEGIN;

-- 1. Subsection.
INSERT INTO subsections (unit_id, title, page_number, body_read)
SELECT
    (SELECT id FROM textbook_units
     WHERE subject_id = (SELECT id FROM subjects WHERE name = 'Physics')
       AND grade_id = (SELECT id FROM grades WHERE number = 9)
       AND unit_number = 4),
    'Kinetic and Potential Energies', 76, false
ON CONFLICT (unit_id, title) DO NOTHING;

-- 2. Canonical concepts.
INSERT INTO canonical_concepts (name, description)
VALUES
    ('Energy', 'The capacity to do work; a scalar quantity. SI unit: Joule (J).'),
    ('Kinetic energy', 'Energy possessed by an object due to its motion. Formula: Ek = half times m times v squared.'),
    ('Potential energy', 'Energy possessed by an object due to its position or configuration.'),
    ('Gravitational potential energy', 'The energy of an object held in a vertical position due to the force of gravity. Formula: Ep = mgh (mass times gravitational acceleration times height).'),
    ('Mechanical energy', 'The sum of kinetic and potential energies.')
ON CONFLICT (name) DO NOTHING;

-- Link all five concepts to "Kinetic and Potential Energies" (page 76).
INSERT INTO concept_occurrences (canonical_concept_id, subsection_id)
SELECT cc.id, s.id
FROM canonical_concepts cc
JOIN (VALUES
    ('Energy', 'Kinetic and Potential Energies'),
    ('Kinetic energy', 'Kinetic and Potential Energies'),
    ('Potential energy', 'Kinetic and Potential Energies'),
    ('Gravitational potential energy', 'Kinetic and Potential Energies'),
    ('Mechanical energy', 'Kinetic and Potential Energies')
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