-- Seed: more canonical concepts for Physics Grade 9, Unit 2
-- "Physical Quantities".
-- Sources: "Scales, Standards, Units (prefixes)" (page 12) and
-- "Measurement and Safety" (page 20).
-- Concepts are verbatim/near-verbatim textbook definitions.
-- Idempotent script. Follows the pattern of seed 007.

BEGIN;

INSERT INTO canonical_concepts (name, description)
VALUES
    ('Prefix', 'A letter or a syllable which is written directly before a unit name with no space.'),
    ('Measurement', 'The process of comparing an unknown quantity with another quantity of its kind, called the unit of measurement.'),
    ('Length', 'The fundamental physical quantity that describes the distance between two points. The SI unit of length is meter (m).'),
    ('Mass', 'A basic physical quantity. It is defined as the amount of matter contained in a body. The SI unit of mass is the kilogram (kg).'),
    ('Time (physical quantity)', 'The basic physical quantity that describes the duration between the beginning and end of an event. The SI unit of time is second (s).')
ON CONFLICT (name) DO NOTHING;

-- Link "Prefix" to "Scales, Standards, Units (prefixes)" (page 12),
-- the rest to "Measurement and Safety" (page 20).
INSERT INTO concept_occurrences (canonical_concept_id, subsection_id)
SELECT cc.id, s.id
FROM canonical_concepts cc
JOIN (VALUES
    ('Prefix', 'Scales, Standards, Units (prefixes)'),
    ('Measurement', 'Measurement and Safety'),
    ('Length', 'Measurement and Safety'),
    ('Mass', 'Measurement and Safety'),
    ('Time (physical quantity)', 'Measurement and Safety')
) AS v(concept_name, subsection_title)
    ON cc.name = v.concept_name
JOIN subsections s ON s.title = v.subsection_title
JOIN textbook_units tu ON tu.id = s.unit_id
JOIN subjects subj ON subj.id = tu.subject_id
JOIN grades g ON g.id = tu.grade_id
WHERE subj.name = 'Physics'
  AND g.number = 9
  AND tu.unit_number = 2
ON CONFLICT (canonical_concept_id, subsection_id) DO NOTHING;

COMMIT;
