-- Seed: related-field concepts + historical contributors and
-- classical-vs-modern physics, Physics G9 Unit 1, pages 4-6.
-- Sources: subsection "Related Fields to Physics" and subsection
-- "Historical Issues and Contributors". Idempotent script.

BEGIN;

-- 1. Additional related-field concepts.
INSERT INTO canonical_concepts (name, description)
VALUES
    ('Biophysics (related field)', 'Applies principles and methods used in physics to study biological phenomena and systems.'),
    ('Geophysics (related field)', 'Applies the principles and methods of physics to the study of the Earth.'),
    ('Medical Physics (related field)', 'Involves principles of physics in diagnostics and medical therapy, such as x-rays, MRI, and ultrasonic blood flow measurements.')
ON CONFLICT (name) DO NOTHING;

-- Link them to the "Related Fields to Physics" subsection.
INSERT INTO concept_occurrences (canonical_concept_id, subsection_id)
SELECT cc.id, s.id
FROM canonical_concepts cc
JOIN subsections s ON s.title = 'Related Fields to Physics'
JOIN textbook_units tu ON tu.id = s.unit_id
JOIN subjects subj ON subj.id = tu.subject_id
JOIN grades g ON g.id = tu.grade_id
WHERE cc.name IN (
        'Biophysics (related field)',
        'Geophysics (related field)',
        'Medical Physics (related field)'
    )
  AND subj.name = 'Physics'
  AND g.number = 9
  AND tu.unit_number = 1
ON CONFLICT (canonical_concept_id, subsection_id) DO NOTHING;

-- 2. Historical contributors.
INSERT INTO canonical_concepts (name, description)
VALUES
    ('Isaac Newton', 'Laid the foundations for classical physics/ classical mechanics; formulated three laws of motion and the principle of universal gravitation.'),
    ('Michael Faraday', 'Contributed to electromagnetism; in 1821 produced mechanical motion using a permanent magnet and electric current, later invented the world''s first electric generator.'),
    ('James Prescott Joule', 'Studied the nature of heat and its relationship to mechanical work, helping lay the foundation for the laws of thermodynamics and the law of conservation of energy.'),
    ('Marie Curie', 'Conducted pioneering research in nuclear physics and radioactivity; discovered polonium and radium; considered the mother of modern nuclear physics.'),
    ('Albert Einstein', 'Developed the theory of relativity, with profound impact on classical mechanics; also contributed to quantum mechanics theory.')
ON CONFLICT (name) DO NOTHING;

-- Link them to the "Historical Issues and Contributors" subsection.
INSERT INTO concept_occurrences (canonical_concept_id, subsection_id)
SELECT cc.id, s.id
FROM canonical_concepts cc
JOIN subsections s ON s.title = 'Historical Issues and Contributors'
JOIN textbook_units tu ON tu.id = s.unit_id
JOIN subjects subj ON subj.id = tu.subject_id
JOIN grades g ON g.id = tu.grade_id
WHERE cc.name IN (
        'Isaac Newton',
        'Michael Faraday',
        'James Prescott Joule',
        'Marie Curie',
        'Albert Einstein'
    )
  AND subj.name = 'Physics'
  AND g.number = 9
  AND tu.unit_number = 1
ON CONFLICT (canonical_concept_id, subsection_id) DO NOTHING;

-- 3. Classical vs modern physics framing.
INSERT INTO canonical_concepts (name, description)
VALUES ('Classical Physics vs Modern Physics', 'Physics as it developed from the renaissance to the end of the 19th century is called classical physics. Revolutionary discoveries starting in the early 20th century transformed physics into modern physics, modifying many classical laws.')
ON CONFLICT (name) DO NOTHING;

-- Link it to the "Historical Issues and Contributors" subsection.
INSERT INTO concept_occurrences (canonical_concept_id, subsection_id)
SELECT cc.id, s.id
FROM canonical_concepts cc
JOIN subsections s ON s.title = 'Historical Issues and Contributors'
JOIN textbook_units tu ON tu.id = s.unit_id
JOIN subjects subj ON subj.id = tu.subject_id
JOIN grades g ON g.id = tu.grade_id
WHERE cc.name = 'Classical Physics vs Modern Physics'
  AND subj.name = 'Physics'
  AND g.number = 9
  AND tu.unit_number = 1
ON CONFLICT (canonical_concept_id, subsection_id) DO NOTHING;

COMMIT;