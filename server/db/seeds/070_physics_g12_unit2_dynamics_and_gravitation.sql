-- Seed: Physics Grade 12, Unit 2 "Two-dimensional motion" (Part 2)
-- Sections 2.3-2.5 (pages 50-68).
-- Reuses existing canonical_concepts:
--   'Torque', 'Acceleration due to gravity', 'Centripetal force'.
-- Requires seed 069 applied (creates Unit 2 and subsections).
-- No people as concepts (Ptolemy, Copernicus, Tycho Brahe, Kepler, Galileo, Newton omitted).

BEGIN;

INSERT INTO canonical_concepts (name, description)
VALUES
    ('Torque', 'The rotational effect of a force causing angular acceleration, with magnitude tau = r F sin(theta) directed along the axis of rotation by the right-hand rule. SI unit: N*m.'),
    ('Moment of inertia', 'Quantitative measure of rotational inertia, I = sum(m_i r_i^2), measuring resistance to changes in angular velocity about a fixed axis. SI unit: kg*m^2.'),
    ('Newton''s second law for rotation', 'The net torque on a rotating rigid body equals its moment of inertia multiplied by its angular acceleration: tau_net = I alpha.'),
    ('Geocentric model', 'Historical astronomical model placing the Earth at the center of the Universe.'),
    ('Heliocentric model', 'Astronomical model placing the Sun at the center of the Solar System with Earth and other planets revolving around it.'),
    ('Ellipse', 'A closed oval curve such that the sum of the distances (r_1 + r_2) from any point on the curve to two fixed points called foci (f_1, f_2) is constant.'),
    ('Perihelion', 'The point in a planet''s elliptical orbit closest to the Sun, where the planet moves fastest.'),
    ('Aphelion', 'The point in a planet''s elliptical orbit farthest from the Sun, where the planet moves slowest.'),
    ('Kepler''s first law (law of ellipses)', 'The orbit of each planet around the Sun is an ellipse with the Sun located at one focus.'),
    ('Kepler''s second law (law of equal areas)', 'An imaginary line drawn from the Sun to a planet sweeps out equal areas in equal intervals of time, so the planet moves fastest at perihelion and slowest at aphelion.'),
    ('Kepler''s third law (law of periods)', 'For all planets orbiting the Sun, the ratio of the square of the orbital period to the cube of the average orbital radius is constant: T^2 / R^3 = K = 4 pi^2 / (G M_s).'),
    ('Orbital period', 'The time T required for a planet or satellite to complete one full revolution around its central body.'),
    ('Newton''s law of universal gravitation', 'Every two masses attract each other along the line joining their centers with a force F_g = G m_1 m_2 / r^2, directly proportional to the product of their masses and inversely proportional to the square of the distance between them.'),
    ('Universal gravitational constant (G)', 'The proportionality constant in Newton''s law of universal gravitation, G = 6.67 x 10^-11 N*m^2/kg^2.'),
    ('Acceleration due to gravity', 'Gravitational acceleration near a planet''s surface, g = G M_E / r_E^2 ≈ 9.8 m/s^2 on Earth.'),
    ('Centripetal force', 'Net inward force directed toward the center of a circular path (F_c = m v^2 / r); gravity supplies the centripetal force for planetary and satellite orbits.'),
    ('Orbital speed', 'The speed v = sqrt(G M / r) = 2 pi r / T of a body moving in a circular orbit of radius r around a central mass M.')
ON CONFLICT (name) DO NOTHING;

CREATE TEMP TABLE _g12_u2b_links (concept_name text, subsection_title text) ON COMMIT DROP;

INSERT INTO _g12_u2b_links (concept_name, subsection_title) VALUES
    ('Torque', 'Rotational Dynamics'),
    ('Moment of inertia', 'Rotational Dynamics'),
    ('Newton''s second law for rotation', 'Rotational Dynamics'),
    ('Geocentric model', 'Planetary motion and Kepler''s laws'),
    ('Heliocentric model', 'Planetary motion and Kepler''s laws'),
    ('Ellipse', 'Planetary motion and Kepler''s laws'),
    ('Perihelion', 'Planetary motion and Kepler''s laws'),
    ('Aphelion', 'Planetary motion and Kepler''s laws'),
    ('Kepler''s first law (law of ellipses)', 'Planetary motion and Kepler''s laws'),
    ('Kepler''s second law (law of equal areas)', 'Planetary motion and Kepler''s laws'),
    ('Kepler''s third law (law of periods)', 'Planetary motion and Kepler''s laws'),
    ('Orbital period', 'Planetary motion and Kepler''s laws'),
    ('Newton''s law of universal gravitation', 'Newton''s law of universal Gravitation'),
    ('Universal gravitational constant (G)', 'Newton''s law of universal Gravitation'),
    ('Acceleration due to gravity', 'Newton''s law of universal Gravitation'),
    ('Centripetal force', 'Newton''s law of universal Gravitation'),
    ('Orbital speed', 'Newton''s law of universal Gravitation');

INSERT INTO concept_occurrences (canonical_concept_id, subsection_id)
SELECT cc.id, s.id
FROM _g12_u2b_links l
JOIN canonical_concepts cc ON cc.name = l.concept_name
JOIN subsections s ON s.title = l.subsection_title
JOIN textbook_units tu ON tu.id = s.unit_id
JOIN subjects subj ON subj.id = tu.subject_id
JOIN grades g ON g.id = tu.grade_id
WHERE subj.name = 'Physics' AND g.number = 12 AND tu.unit_number = 2
ON CONFLICT (canonical_concept_id, subsection_id) DO NOTHING;

DO $$
DECLARE expected int; actual int;
BEGIN
    SELECT count(*) INTO expected FROM _g12_u2b_links;
    SELECT count(*) INTO actual
    FROM _g12_u2b_links l
    JOIN canonical_concepts cc ON cc.name = l.concept_name
    JOIN subsections s ON s.title = l.subsection_title
    JOIN textbook_units tu ON tu.id = s.unit_id
    JOIN subjects subj ON subj.id = tu.subject_id
    JOIN grades g ON g.id = tu.grade_id
    JOIN concept_occurrences co ON co.canonical_concept_id = cc.id AND co.subsection_id = s.id
    WHERE subj.name = 'Physics' AND g.number = 12 AND tu.unit_number = 2;
    IF actual <> expected THEN
        RAISE EXCEPTION 'G12 Unit 2 seed 070: expected % links, found %', expected, actual;
    END IF;
END $$;

COMMIT;
