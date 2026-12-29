-- Seed: Physics Grade 12, Unit 2 "Two-dimensional motion" (Part 1)
-- Sections 2.1-2.2 (pages 24-50).
-- Reuses existing canonical_concepts:
--   'Rigid body', 'Angular displacement', 'Angular velocity',
--   'Right-hand rule (angular velocity)', 'Tangential velocity'.
-- Textbook errors noted in docs/review-g12.md (not propagated into descriptions).

BEGIN;

-- 1. Unit 2 row.
INSERT INTO textbook_units (subject_id, grade_id, unit_number, title)
SELECT
    (SELECT id FROM subjects WHERE name = 'Physics'),
    (SELECT id FROM grades WHERE number = 12),
    2,
    'Two-dimensional motion'
ON CONFLICT (subject_id, grade_id, unit_number) DO NOTHING;

UPDATE textbook_units
SET title = 'Two-dimensional motion'
WHERE subject_id = (SELECT id FROM subjects WHERE name = 'Physics')
  AND grade_id = (SELECT id FROM grades WHERE number = 12)
  AND unit_number = 2;

-- 2. All 5 subsections of Unit 2 (exact headings without numbers, first printed page).
INSERT INTO subsections (unit_id, title, page_number, body_read)
SELECT
    (SELECT id FROM textbook_units
     WHERE subject_id = (SELECT id FROM subjects WHERE name = 'Physics')
       AND grade_id = (SELECT id FROM grades WHERE number = 12)
       AND unit_number = 2),
    v.title, v.page_number, true
FROM (VALUES
    ('Projectile motion', 25),
    ('Rotational Motion', 39),
    ('Rotational Dynamics', 50),
    ('Planetary motion and Kepler''s laws', 54),
    ('Newton''s law of universal Gravitation', 59)
) AS v(title, page_number)
ON CONFLICT (unit_id, title) DO NOTHING;

-- 3. Canonical concepts (reused names skipped via ON CONFLICT DO NOTHING).
INSERT INTO canonical_concepts (name, description)
VALUES
    ('Projectile', 'A thrown, fired, or released object that moves only under the influence of gravitational force (neglecting air resistance).'),
    ('Projectile motion', 'Two-dimensional motion of a projectile combining constant horizontal velocity with constant downward vertical acceleration g = 9.8 m/s^2.'),
    ('Trajectory', 'The curved parabolic path followed by a projectile under uniform gravity when air resistance is negligible.'),
    ('Horizontal projection', 'Projectile motion in which an object is launched horizontally with zero initial vertical velocity (v_0y = 0) and constant horizontal velocity v_x = v_0x.'),
    ('Inclined projectile motion', 'Projectile motion in which an object is launched with initial velocity v_0 at an angle theta to the horizontal, with components v_0x = v_0 cos(theta) and v_0y = v_0 sin(theta).'),
    ('Time of flight', 'The total time a projectile remains in the air before returning to the ground or impact level (t = 2 v_0 sin(theta) / g for level launch and landing; t = sqrt(2 Delta y / g) for horizontal projection).'),
    ('Horizontal range', 'The maximum horizontal displacement traveled by a projectile before landing (R = v_0^2 sin(2 theta) / g for launch and landing on the same level, maximized at theta = 45 deg).'),
    ('Maximum height (projectile)', 'The greatest vertical displacement reached by a projectile where its vertical velocity component v_y = 0 (H = v_0^2 sin^2(theta) / (2g)).'),
    ('Rotational motion', 'The motion of an object in a circle around a fixed axis, where every particle follows a circular path centered on that axis.'),
    ('Rigid body', 'An object with a perfectly defined and unchanging shape in which the distance between any two particles remains constant.'),
    ('Axis of rotation', 'The fixed line around which all particles of a rotating body move in circular paths.'),
    ('Angular displacement', 'The angle Delta theta = theta_f - theta_0 swept out by the line joining a particle on a rotating body to the axis of rotation.'),
    ('Radian', 'Angular unit convenient for rotational motion in which one complete revolution (360 degrees) equals 2 pi radians.'),
    ('Angular velocity', 'The rate of change of angular displacement with respect to time (omega_av = Delta theta / Delta t), measured in rad/s.'),
    ('Angular acceleration', 'The rate of change of angular velocity with respect to time (alpha = Delta omega / Delta t), measured in rad/s^2.'),
    ('Right-hand rule (angular velocity)', 'Convention for vector direction of angular velocity: curling the fingers of the right hand in the direction of rotation makes the extended thumb point along omega.'),
    ('Equations of uniformly accelerated rotational motion', 'Rotational kinematic equations analogous to 1D linear motion: omega_f = omega_0 + alpha t, Delta theta = omega_0 t + (1/2) alpha t^2, and omega_f^2 = omega_0^2 + 2 alpha Delta theta.'),
    ('Arc length', 'The distance s moved along a circular path of radius r when rotating through an angle theta in radians: s = r theta.'),
    ('Tangential velocity', 'The linear velocity vector tangent to the circular path of a point at radius r on a rotating rigid body, with magnitude v = r omega.'),
    ('Tangential acceleration', 'The tangential component of linear acceleration of a point at radius r on a rotating rigid body: a_t = r alpha.')
ON CONFLICT (name) DO NOTHING;

-- 4. Links.
CREATE TEMP TABLE _g12_u2a_links (concept_name text, subsection_title text) ON COMMIT DROP;

INSERT INTO _g12_u2a_links (concept_name, subsection_title) VALUES
    ('Projectile', 'Projectile motion'),
    ('Projectile motion', 'Projectile motion'),
    ('Trajectory', 'Projectile motion'),
    ('Horizontal projection', 'Projectile motion'),
    ('Inclined projectile motion', 'Projectile motion'),
    ('Time of flight', 'Projectile motion'),
    ('Horizontal range', 'Projectile motion'),
    ('Maximum height (projectile)', 'Projectile motion'),
    ('Rotational motion', 'Rotational Motion'),
    ('Rigid body', 'Rotational Motion'),
    ('Axis of rotation', 'Rotational Motion'),
    ('Angular displacement', 'Rotational Motion'),
    ('Radian', 'Rotational Motion'),
    ('Angular velocity', 'Rotational Motion'),
    ('Angular acceleration', 'Rotational Motion'),
    ('Right-hand rule (angular velocity)', 'Rotational Motion'),
    ('Equations of uniformly accelerated rotational motion', 'Rotational Motion'),
    ('Arc length', 'Rotational Motion'),
    ('Tangential velocity', 'Rotational Motion'),
    ('Tangential acceleration', 'Rotational Motion');

INSERT INTO concept_occurrences (canonical_concept_id, subsection_id)
SELECT cc.id, s.id
FROM _g12_u2a_links l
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
    SELECT count(*) INTO expected FROM _g12_u2a_links;
    SELECT count(*) INTO actual
    FROM _g12_u2a_links l
    JOIN canonical_concepts cc ON cc.name = l.concept_name
    JOIN subsections s ON s.title = l.subsection_title
    JOIN textbook_units tu ON tu.id = s.unit_id
    JOIN subjects subj ON subj.id = tu.subject_id
    JOIN grades g ON g.id = tu.grade_id
    JOIN concept_occurrences co ON co.canonical_concept_id = cc.id AND co.subsection_id = s.id
    WHERE subj.name = 'Physics' AND g.number = 12 AND tu.unit_number = 2;
    IF actual <> expected THEN
        RAISE EXCEPTION 'G12 Unit 2 seed 069: expected % links, found %', expected, actual;
    END IF;
END $$;

COMMIT;
