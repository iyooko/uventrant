-- Seed: Physics Grade 9, Unit 6 "Mechanical Oscillation and Sound Wave"
-- Sections 6.1-6.3 (pages 120-131) and the start of 6.4 (pages 131-133:
-- sound waves, medium, speed of sound in air).
-- Concepts are verbatim/near-verbatim textbook definitions.
-- Idempotent script. Follows the pattern of seeds 020 and 024.
-- Safety: aborts (and rolls back) if any link fails to resolve.

BEGIN;

-- 1. Unit 6 row (subject/grade already exist from seed 001).
INSERT INTO textbook_units (subject_id, grade_id, unit_number, title)
SELECT
    (SELECT id FROM subjects WHERE name = 'Physics'),
    (SELECT id FROM grades WHERE number = 9),
    6,
    'Mechanical Oscillation and Sound Wave'
ON CONFLICT (subject_id, grade_id, unit_number) DO NOTHING;

UPDATE textbook_units
SET title = 'Mechanical Oscillation and Sound Wave'
WHERE subject_id = (SELECT id FROM subjects WHERE name = 'Physics')
  AND grade_id = (SELECT id FROM grades WHERE number = 9)
  AND unit_number = 6;

-- 2. Subsections (6.4 is only partly read, so body_read stays false for it).
INSERT INTO subsections (unit_id, title, page_number, body_read)
SELECT
    (SELECT id FROM textbook_units
     WHERE subject_id = (SELECT id FROM subjects WHERE name = 'Physics')
       AND grade_id = (SELECT id FROM grades WHERE number = 9)
       AND unit_number = 6),
    v.title, v.page_number, v.body_read
FROM (VALUES
    ('Common Characteristics of Waves', 120, true),
    ('String, Pendulum and Spring', 122, true),
    ('Propagation of Waves and Energy Transmission', 129, true),
    ('Sound Waves', 131, false)
) AS v(title, page_number, body_read)
ON CONFLICT (unit_id, title) DO NOTHING;

-- 3. Canonical concepts.
INSERT INTO canonical_concepts (name, description)
VALUES
    ('Rest position', 'The undisturbed position of particles when they are not vibrating.'),
    ('Displacement (wave)', 'The distance that a certain point in the medium has moved from its rest position.'),
    ('Trough', 'The lowest point below the rest position.'),
    ('Crest', 'The highest point above the rest position.'),
    ('Period (T)', 'The time for one complete cycle of the periodic motion. It is also defined as the time taken for one complete wave to pass a given point.'),
    ('Frequency (f)', 'The number of complete waves passing a given point per unit time. A common unit is one cycle per second, defined as one Hertz (Hz).'),
    ('Amplitude (A)', 'The maximum displacement from equilibrium position, measured in meters (m).'),
    ('Wave speed (v)', 'The distance the wave travels in one second, measured in meters per second.'),
    ('Wavelength', 'The distance between identical points on adjacent waves, for example the distance between two adjacent crests or troughs. Denoted by the Greek letter lambda.'),
    ('Relation between period and frequency', 'The period is the reciprocal of the frequency: f = 1/T or T = 1/f.'),
    ('Wave speed equation', 'Wave speed = frequency x wavelength, v = lambda x f.'),
    ('Pulse', 'A single traveling disturbance created by flicking a string once either up or down. A wave is a series/train of pulses traveling in a medium.'),
    ('Periodic motion', 'A to-and-fro movement that repeats itself over and over in a fixed time interval. Examples: the beating of the heart, the ticking of a clock, a child on a swing.'),
    ('Simple pendulum', 'A point mass (the bob) suspended by a massless, un-stretchable string.'),
    ('Period of a simple pendulum', 'T = 2 pi sqrt(L/g), where L is the length of the pendulum and g is the acceleration due to gravity. The period depends only on length and g, not on the mass of the bob.'),
    ('Restoring force', 'The force exerted by a spring that pulls or pushes an object back toward the equilibrium position. It always acts to return the object to equilibrium.'),
    ('Hooke''s law', 'The restoring force (the force exerted by the spring) is directly proportional to the displacement of the object from the equilibrium position: F_res = -kx.'),
    ('Spring constant', 'The proportionality constant k (the stiffness) of a spring. Its SI unit is N/m. It can be measured as k = F_app / x.'),
    ('Period of a spring-mass system', 'T = 2 pi sqrt(m/k), where m is the mass of the object and k is the spring constant. The period depends only on the mass and the spring constant.'),
    ('Wave', 'A disturbance propagating in space or in matter.'),
    ('Mechanical wave', 'A wave that requires a material medium for its propagation. Examples: sound waves, water waves, waves in strings.'),
    ('Electromagnetic wave', 'A wave comprised of vibrating electric and magnetic fields that does not require a material medium and can travel through a vacuum. Examples: light, radio waves, x-rays.'),
    ('Transverse wave', 'A wave in which the direction of propagation of the wave is perpendicular to the direction of vibrations of particles of the medium. Examples: all electromagnetic waves, waves on strings.'),
    ('Longitudinal wave', 'A wave in which the direction of propagation of the wave is parallel to the direction of vibrations of particles of the medium. Examples: sound waves, pressure waves.'),
    ('Compression', 'A region of a longitudinal wave where the particles are pushed together; the longitudinal version of a crest.'),
    ('Rarefaction', 'A region of a longitudinal wave where the particles move apart; the longitudinal version of a trough.'),
    ('Sound wave', 'The most common example of a longitudinal wave. It travels through any material medium with a speed that depends on the properties of the medium and is generated by the series of vibrations of an object.'),
    ('Medium', 'The material through which sound travels and reaches the ear.'),
    ('Speed of sound in air', 'About 331 m/s at 0 degrees Celsius. At air temperature Tc in degrees Celsius: v = 331 m/s x sqrt(1 + Tc/273).')
ON CONFLICT (name) DO NOTHING;

-- 4. Links.
CREATE TEMP TABLE _u6a_links (concept_name text, subsection_title text) ON COMMIT DROP;

INSERT INTO _u6a_links (concept_name, subsection_title) VALUES
    ('Rest position', 'Common Characteristics of Waves'),
    ('Displacement (wave)', 'Common Characteristics of Waves'),
    ('Trough', 'Common Characteristics of Waves'),
    ('Crest', 'Common Characteristics of Waves'),
    ('Period (T)', 'Common Characteristics of Waves'),
    ('Frequency (f)', 'Common Characteristics of Waves'),
    ('Amplitude (A)', 'Common Characteristics of Waves'),
    ('Wave speed (v)', 'Common Characteristics of Waves'),
    ('Wavelength', 'Common Characteristics of Waves'),
    ('Relation between period and frequency', 'Common Characteristics of Waves'),
    ('Wave speed equation', 'Common Characteristics of Waves'),
    ('Pulse', 'String, Pendulum and Spring'),
    ('Periodic motion', 'String, Pendulum and Spring'),
    ('Simple pendulum', 'String, Pendulum and Spring'),
    ('Period of a simple pendulum', 'String, Pendulum and Spring'),
    ('Restoring force', 'String, Pendulum and Spring'),
    ('Hooke''s law', 'String, Pendulum and Spring'),
    ('Spring constant', 'String, Pendulum and Spring'),
    ('Period of a spring-mass system', 'String, Pendulum and Spring'),
    ('Wave', 'Propagation of Waves and Energy Transmission'),
    ('Mechanical wave', 'Propagation of Waves and Energy Transmission'),
    ('Electromagnetic wave', 'Propagation of Waves and Energy Transmission'),
    ('Transverse wave', 'Propagation of Waves and Energy Transmission'),
    ('Longitudinal wave', 'Propagation of Waves and Energy Transmission'),
    ('Compression', 'Propagation of Waves and Energy Transmission'),
    ('Rarefaction', 'Propagation of Waves and Energy Transmission'),
    ('Sound wave', 'Sound Waves'),
    ('Medium', 'Sound Waves'),
    ('Speed of sound in air', 'Sound Waves');

INSERT INTO concept_occurrences (canonical_concept_id, subsection_id)
SELECT cc.id, s.id
FROM _u6a_links l
JOIN canonical_concepts cc ON cc.name = l.concept_name
JOIN subsections s ON s.title = l.subsection_title
JOIN textbook_units tu ON tu.id = s.unit_id
JOIN subjects subj ON subj.id = tu.subject_id
JOIN grades g ON g.id = tu.grade_id
WHERE subj.name = 'Physics' AND g.number = 9 AND tu.unit_number = 6
ON CONFLICT (canonical_concept_id, subsection_id) DO NOTHING;

DO $$
DECLARE expected int; actual int;
BEGIN
    SELECT count(*) INTO expected FROM _u6a_links;
    SELECT count(*) INTO actual
    FROM _u6a_links l
    JOIN canonical_concepts cc ON cc.name = l.concept_name
    JOIN subsections s ON s.title = l.subsection_title
    JOIN textbook_units tu ON tu.id = s.unit_id
    JOIN subjects subj ON subj.id = tu.subject_id
    JOIN grades g ON g.id = tu.grade_id
    JOIN concept_occurrences co ON co.canonical_concept_id = cc.id AND co.subsection_id = s.id
    WHERE subj.name = 'Physics' AND g.number = 9 AND tu.unit_number = 6;
    IF actual <> expected THEN
        RAISE EXCEPTION 'Unit 6 seed 026: expected % links, found % (check subsection titles)', expected, actual;
    END IF;
END $$;

COMMIT;
