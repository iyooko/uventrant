-- Seed: Physics Grade 9, Unit 2 "Physical Quantities" — unit, subsections,
-- and first batch of canonical concepts from "Scales, Standards, Units
-- (prefixes)" (page 12).
-- Source: textbook, ISBN 978-99990-0-032-1, GEQIP-E New Curriculum.
-- Concepts are verbatim/near-verbatim textbook definitions.
-- Idempotent script. Follows patterns of seeds 001/002/004/005.

BEGIN;

-- 1. Unit 2 row (subject/grade already exist from seed 001).
INSERT INTO textbook_units (subject_id, grade_id, unit_number, title)
SELECT
    (SELECT id FROM subjects WHERE name = 'Physics'),
    (SELECT id FROM grades WHERE number = 9),
    2,
    'Physical Quantities'
ON CONFLICT (subject_id, grade_id, unit_number) DO NOTHING;

-- Update title in case the placeholder row already exists from a prior run
UPDATE textbook_units
SET title = 'Physical Quantities'
WHERE subject_id = (SELECT id FROM subjects WHERE name = 'Physics')
  AND grade_id = (SELECT id FROM grades WHERE number = 9)
  AND unit_number = 2;

-- 2. Subsections: table of contents only read so far, body_read = false.
INSERT INTO subsections (unit_id, title, page_number, body_read)
SELECT
    (SELECT id FROM textbook_units
     WHERE subject_id = (SELECT id FROM subjects WHERE name = 'Physics')
       AND grade_id = (SELECT id FROM grades WHERE number = 9)
       AND unit_number = 2),
    v.title, v.page_number, false
FROM (VALUES
    ('Scales, Standards, Units (prefixes)', 12),
    ('Measurement and Safety', 20),
    ('Classification of Physical Quantities', 26),
    ('Unit conversion', 29)
) AS v(title, page_number)
ON CONFLICT (unit_id, title) DO NOTHING;

-- 3. Canonical concepts from "Scales, Standards, Units (prefixes)".
INSERT INTO canonical_concepts (name, description)
VALUES
    ('Standard units', 'Conventional units which are used to measure physical quantity scientifically.'),
    ('Meter (unit)', 'A distance travelled by light in vacuum during a time of 1/299792458 seconds.'),
    ('Second (unit)', '9,192,631,770 times the period of vibration of radiation from the cesium-133 atom.'),
    ('Kilogram (unit)', 'Defined via the Planck constant relation: 1 kg corresponds to h = 6.62607015 x 10^-34 J*s.'),
    ('Scientific notation', 'A way of writing measured values that are too large or small for a decimal, in the form d x 10^n, where d is between 0 and 10 and n is an integer exponent.'),
    ('Significant figures', 'In a number, each non-zero digit is significant; zeroes count only if between two non-zero digits or at the end of a decimal part.')
ON CONFLICT (name) DO NOTHING;

-- Link them to the "Scales, Standards, Units (prefixes)" subsection.
INSERT INTO concept_occurrences (canonical_concept_id, subsection_id)
SELECT cc.id, s.id
FROM canonical_concepts cc
JOIN subsections s ON s.title = 'Scales, Standards, Units (prefixes)'
JOIN textbook_units tu ON tu.id = s.unit_id
JOIN subjects subj ON subj.id = tu.subject_id
JOIN grades g ON g.id = tu.grade_id
WHERE cc.name IN (
        'Standard units',
        'Meter (unit)',
        'Second (unit)',
        'Kilogram (unit)',
        'Scientific notation',
        'Significant figures'
    )
  AND subj.name = 'Physics'
  AND g.number = 9
  AND tu.unit_number = 2
ON CONFLICT (canonical_concept_id, subsection_id) DO NOTHING;

COMMIT;
