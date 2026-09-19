-- Seed: canonical concepts for Physics Grade 9, Unit 2,
-- "Classification of Physical Quantities".
-- Concepts are verbatim/near-verbatim textbook definitions.
-- Idempotent script. Follows the pattern of seed 008.

BEGIN;

INSERT INTO canonical_concepts (name, description)
VALUES
    ('Physical quantity', 'Anything that you can measure and describe by a number and unit.'),
    ('Fundamental physical quantities', 'Physical quantities which can be measured directly. There are seven: length, mass, time, temperature, current, amount of substance, luminous intensity.'),
    ('Derived physical quantities', 'Physical quantities which depend on one or more fundamental quantities for their measurement. Examples: area, volume, density, speed.'),
    ('Scalar quantities', 'Physical quantities that are described only by their magnitude. Examples: distance, mass, time, temperature, energy.'),
    ('Vector quantities', 'Physical quantities that are described by both magnitude and direction. Examples: displacement, velocity, acceleration, force.')
ON CONFLICT (name) DO NOTHING;

-- Link all five concepts to "Classification of Physical Quantities".
INSERT INTO concept_occurrences (canonical_concept_id, subsection_id)
SELECT cc.id, s.id
FROM canonical_concepts cc
JOIN (VALUES
    ('Physical quantity', 'Classification of Physical Quantities'),
    ('Fundamental physical quantities', 'Classification of Physical Quantities'),
    ('Derived physical quantities', 'Classification of Physical Quantities'),
    ('Scalar quantities', 'Classification of Physical Quantities'),
    ('Vector quantities', 'Classification of Physical Quantities')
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
