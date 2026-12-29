-- Seed: prerequisite graph edges for Physics Grade 12, Unit 2
-- "Two-dimensional motion".
-- Convention: from_concept = prerequisite, to_concept = dependent concept.
-- Requires seeds 069 and 070 applied. No people as concepts or prerequisites.

BEGIN;

CREATE TEMP TABLE _g12_u2_rel (prereq text, dependent text, rtype text, tier text, notes text) ON COMMIT DROP;

INSERT INTO _g12_u2_rel (prereq, dependent, rtype, tier, notes) VALUES
    -- Section 2.1: Projectile motion
    ('Projectile', 'Projectile motion', 'prerequisite', 'SOURCE_EXPLICIT', 'p.25, motion of a projectile under gravity'),
    ('Projectile motion', 'Trajectory', 'prerequisite', 'SOURCE_EXPLICIT', 'p.25, parabolic path of a projectile'),
    ('Projectile motion', 'Horizontal projection', 'prerequisite', 'SOURCE_EXPLICIT', 'p.26, projectile launched horizontally'),
    ('Projectile motion', 'Inclined projectile motion', 'prerequisite', 'SOURCE_EXPLICIT', 'p.29, projectile launched at angle theta'),
    ('Horizontal projection', 'Time of flight', 'prerequisite', 'SOURCE_EXPLICIT', 'p.27, t = sqrt(2 Delta y / g)'),
    ('Inclined projectile motion', 'Time of flight', 'prerequisite', 'SOURCE_EXPLICIT', 'p.31, t_total = 2 v_0 sin(theta) / g'),
    ('Time of flight', 'Horizontal range', 'prerequisite', 'SOURCE_EXPLICIT', 'p.27, p.32, range computed by substituting time of flight into Delta x'),
    ('Inclined projectile motion', 'Maximum height (projectile)', 'prerequisite', 'SOURCE_EXPLICIT', 'p.33, H = v_0^2 sin^2(theta) / (2g)'),
    ('Acceleration due to gravity', 'Projectile motion', 'prerequisite', 'SOURCE_EXPLICIT', 'p.25, vertical acceleration is g = 9.8 m/s^2 downward'),
    -- Section 2.2: Rotational Motion
    ('Axis of rotation', 'Rotational motion', 'prerequisite', 'SOURCE_EXPLICIT', 'p.39, rotation occurs around a fixed axis'),
    ('Rigid body', 'Angular displacement', 'prerequisite', 'SOURCE_EXPLICIT', 'p.39, every particle on rigid body sweeps same angle Delta theta'),
    ('Radian', 'Angular displacement', 'prerequisite', 'SOURCE_EXPLICIT', 'p.40, angular displacement expressed in radians'),
    ('Radian', 'Arc length', 'prerequisite', 'SOURCE_EXPLICIT', 'p.46, eq 2.14, s = r theta requires theta in radians'),
    ('Angular displacement', 'Arc length', 'prerequisite', 'SOURCE_EXPLICIT', 'p.46, s = r theta'),
    ('Angular velocity', 'Angular acceleration', 'prerequisite', 'SOURCE_EXPLICIT', 'p.40, eq 2.9, alpha = Delta omega / Delta t'),
    ('Angular displacement', 'Equations of uniformly accelerated rotational motion', 'prerequisite', 'SOURCE_EXPLICIT', 'p.41-42, eq 2.12'),
    ('Angular velocity', 'Equations of uniformly accelerated rotational motion', 'prerequisite', 'SOURCE_EXPLICIT', 'p.41-42, eq 2.11-2.13'),
    ('Angular acceleration', 'Equations of uniformly accelerated rotational motion', 'prerequisite', 'SOURCE_EXPLICIT', 'p.41-42, eq 2.10-2.13'),
    ('Arc length', 'Tangential velocity', 'prerequisite', 'SOURCE_EXPLICIT', 'p.47, eq 2.15, v = Delta s / Delta t = r omega'),
    ('Angular acceleration', 'Tangential acceleration', 'prerequisite', 'SOURCE_EXPLICIT', 'p.47, eq 2.17-2.18, a = r alpha'),
    -- Section 2.3: Rotational Dynamics
    ('Axis of rotation', 'Moment of inertia', 'prerequisite', 'SOURCE_EXPLICIT', 'p.51-52, I depends on mass and distance from axis of rotation'),
    ('Torque', 'Newton''s second law for rotation', 'prerequisite', 'SOURCE_EXPLICIT', 'p.52, eq 2.21, tau = I alpha'),
    ('Moment of inertia', 'Newton''s second law for rotation', 'prerequisite', 'SOURCE_EXPLICIT', 'p.52, eq 2.21, tau = I alpha'),
    ('Angular acceleration', 'Newton''s second law for rotation', 'prerequisite', 'SOURCE_EXPLICIT', 'p.52, eq 2.21, tau = I alpha'),
    -- Section 2.4: Planetary motion and Kepler's laws
    ('Geocentric model', 'Heliocentric model', 'continuation', 'SOURCE_SUPPORTED', 'p.54-55, heliocentric replaced geocentric astronomical model'),
    ('Ellipse', 'Kepler''s first law (law of ellipses)', 'prerequisite', 'SOURCE_EXPLICIT', 'p.55, planetary orbits are ellipses with Sun at one focus'),
    ('Perihelion', 'Kepler''s second law (law of equal areas)', 'prerequisite', 'SOURCE_EXPLICIT', 'p.56, planet moves fastest at perihelion'),
    ('Aphelion', 'Kepler''s second law (law of equal areas)', 'prerequisite', 'SOURCE_EXPLICIT', 'p.56, planet moves slowest at aphelion'),
    ('Orbital period', 'Kepler''s third law (law of periods)', 'prerequisite', 'SOURCE_EXPLICIT', 'p.56-57, eq 2.22, T^2 / R^3 = K'),
    ('Kepler''s first law (law of ellipses)', 'Perihelion', 'prerequisite', 'SOURCE_SUPPORTED', 'p.55-56, closest point on elliptical orbit'),
    ('Kepler''s first law (law of ellipses)', 'Aphelion', 'prerequisite', 'SOURCE_SUPPORTED', 'p.55-56, farthest point on elliptical orbit'),
    -- Section 2.5: Newton's law of universal Gravitation
    ('Universal gravitational constant (G)', 'Newton''s law of universal gravitation', 'prerequisite', 'SOURCE_EXPLICIT', 'p.59, eq 2.23, F_g = G m_1 m_2 / r^2'),
    ('Newton''s law of universal gravitation', 'Acceleration due to gravity', 'prerequisite', 'SOURCE_EXPLICIT', 'p.61, eq 2.24-2.25, g = G M_E / r_E^2'),
    ('Newton''s law of universal gravitation', 'Orbital speed', 'prerequisite', 'SOURCE_EXPLICIT', 'p.61-62, eq 2.27-2.28, m v^2 / r = G M m / r^2'),
    ('Centripetal force', 'Orbital speed', 'prerequisite', 'SOURCE_EXPLICIT', 'p.61-62, eq 2.26-2.28, gravity supplies centripetal force'),
    ('Orbital speed', 'Kepler''s third law (law of periods)', 'prerequisite', 'SOURCE_EXPLICIT', 'p.62, eq 2.29-2.30, derives T^2 / r^3 = 4 pi^2 / (G M_s)'),
    ('Orbital period', 'Orbital speed', 'prerequisite', 'SOURCE_EXPLICIT', 'p.62, eq 2.29, v = 2 pi r / T');

INSERT INTO concept_relationships (from_concept_id, to_concept_id, relationship_type, evidence_tier, notes)
SELECT f.id, t.id, r.rtype::relationship_type, r.tier::evidence_tier, r.notes
FROM _g12_u2_rel r
JOIN canonical_concepts f ON f.name = r.prereq
JOIN canonical_concepts t ON t.name = r.dependent
ON CONFLICT (from_concept_id, to_concept_id, relationship_type) DO NOTHING;

DO $$
DECLARE expected int; actual int;
BEGIN
    SELECT count(*) INTO expected FROM _g12_u2_rel;
    SELECT count(*) INTO actual
    FROM _g12_u2_rel r
    JOIN canonical_concepts f ON f.name = r.prereq
    JOIN canonical_concepts t ON t.name = r.dependent
    JOIN concept_relationships cr ON cr.from_concept_id = f.id
        AND cr.to_concept_id = t.id
        AND cr.relationship_type = r.rtype::relationship_type;
    IF actual <> expected THEN
        RAISE EXCEPTION 'G12 Unit 2 seed 071: expected % edges, found % (apply seeds 069-070 first)', expected, actual;
    END IF;
END $$;

COMMIT;
