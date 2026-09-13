-- Seed: real definitions from Table 1.1 + related-field concepts,
-- Physics G9 Unit 1, pages 3-4.
-- Sources: Table 1.1 (branch definitions) and subsection
-- "Related Fields to Physics". Idempotent script.

BEGIN;

-- 1. Backfill definitions for the 6 already-seeded branches (Table 1.1).
UPDATE canonical_concepts SET description = 'The branch of physics which deals with the motion of an object without or with the reference of force. Divided into quantum mechanics (behavior of smallest particles) and classical mechanics (laws of motion of forces and physical objects).' WHERE name = 'Mechanics' AND description IS NULL;
UPDATE canonical_concepts SET description = 'The branch of physics which deals with the study of sound and its transmission, production, and effects.' WHERE name = 'Acoustics' AND description IS NULL;
UPDATE canonical_concepts SET description = 'The branch of physics which deals with the behavior, propagation, and properties of light.' WHERE name = 'Optics' AND description IS NULL;
UPDATE canonical_concepts SET description = 'The branch of physics which studies thermal energy and the transfer of heat.' WHERE name = 'Thermodynamics' AND description IS NULL;
UPDATE canonical_concepts SET description = 'The branch of physics which deals with the study of electromagnetic force like electric fields, light, magnetic fields, etc. Has two aspects: electricity and magnetism.' WHERE name = 'Electromagnetism' AND description IS NULL;
UPDATE canonical_concepts SET description = 'The branch of physics which deals with the structure, properties and reactions of the nuclei of atoms.' WHERE name = 'Nuclear Physics' AND description IS NULL;

-- 2a. Insert the 7th branch (Astrophysics, Table 1.1).
INSERT INTO canonical_concepts (name, description)
VALUES ('Astrophysics', 'A science that employs the methods and principles of physics in the study of astronomical objects and phenomena.')
ON CONFLICT (name) DO NOTHING;

-- Link Astrophysics to the "Branches of Physics" subsection.
INSERT INTO concept_occurrences (canonical_concept_id, subsection_id)
SELECT cc.id, s.id
FROM canonical_concepts cc
JOIN subsections s ON s.title = 'Branches of Physics'
JOIN textbook_units tu ON tu.id = s.unit_id
JOIN subjects subj ON subj.id = tu.subject_id
JOIN grades g ON g.id = tu.grade_id
WHERE cc.name = 'Astrophysics'
  AND subj.name = 'Physics'
  AND g.number = 9
  AND tu.unit_number = 1
ON CONFLICT (canonical_concept_id, subsection_id) DO NOTHING;

-- 2b. Insert related-field concepts.
INSERT INTO canonical_concepts (name, description)
VALUES
    ('Chemistry (related field)', 'Deals with the interactions of atoms and molecules; rooted in atomic and molecular physics.'),
    ('Engineering (related field)', 'Applies physics; e.g. in architecture, physics determines structural stability, acoustics, heating, lighting, cooling.'),
    ('Geology (related field)', 'Relies heavily on physics, including radioactive dating, earthquake analysis, heat transfer across Earth''s surface.')
ON CONFLICT (name) DO NOTHING;

-- Link related-field concepts to the "Related Fields to Physics" subsection.
INSERT INTO concept_occurrences (canonical_concept_id, subsection_id)
SELECT cc.id, s.id
FROM canonical_concepts cc
JOIN subsections s ON s.title = 'Related Fields to Physics'
JOIN textbook_units tu ON tu.id = s.unit_id
JOIN subjects subj ON subj.id = tu.subject_id
JOIN grades g ON g.id = tu.grade_id
WHERE cc.name IN (
        'Chemistry (related field)',
        'Engineering (related field)',
        'Geology (related field)'
    )
  AND subj.name = 'Physics'
  AND g.number = 9
  AND tu.unit_number = 1
ON CONFLICT (canonical_concept_id, subsection_id) DO NOTHING;

COMMIT;