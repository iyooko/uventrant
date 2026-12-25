-- Seed: Physics Grade 11, Unit 3 "Motion in One and Two Dimensions" (Part 2: Sections 3.4-3.5, pp. 70-90).
-- Requires seed 050 (creates Unit 3 and subsections).
-- Reuses existing canonical_concepts: 'Free fall', 'Acceleration due to gravity',
-- 'Equations of free fall', 'Reaction time', 'Reaction distance'.
-- Concepts are verbatim/near-verbatim textbook definitions.
-- Idempotent script. Follows the pattern of seeds 024/026/027/029.
-- Safety: aborts (and rolls back) if any link fails to resolve.

BEGIN;

-- 1. Canonical concepts (reused names are skipped via ON CONFLICT DO NOTHING).
INSERT INTO canonical_concepts (name, description)
VALUES
    ('Free fall', 'Vertical motion up or down under the influence of gravity alone (regardless of initial motion: thrown upward, downward, or released from rest).'),
    ('Acceleration due to gravity', 'The constant acceleration (g = 9.8 m/s^2 downward near Earth''s surface) experienced by all objects moving freely under gravity when air resistance is negligible.'),
    ('Equations of free fall', 'Constant-acceleration equations with a replaced by g: v = u + gt, y = ut + (1/2)gt^2, v^2 = u^2 + 2gy (using -g for upward positive).'),
    ('Fluid friction (drag force)', 'The resistive force exerted by a fluid (liquid or gas) on a solid body moving through it.'),
    ('Terminal velocity', 'The maximum constant velocity reached by a falling body in a fluid when upward drag force equals downward weight, so acceleration becomes zero.'),
    ('Galileo Galilei', 'Italian physicist and astronomer (1564-1642) who postulated that all bodies falling in vacuum have the same acceleration regardless of mass, discovered the t^2 law of distance from rest, and studied inclined planes, pendulums, and telescopes.'),
    ('Reaction time', 'The time taken for a person to react to a sudden event; measurable by dropping a ruler (t = sqrt(2d/g)).'),
    ('Reaction distance', 'The distance traveled during reaction time: s = vt.'),
    ('Uniform circular motion', 'A special type of curvilinear motion in which an object travels in a circle with constant speed but continuously changing direction of velocity.'),
    ('Angular displacement', 'The angle (theta) swept by the radius of a rotating object: theta = s / r, measured in radians (dimensionless; 1 rev = 2*pi rad = 360 deg).'),
    ('Tangential displacement', 'The distance (s) covered by a rotating object along the curved path (circumference of a circle).'),
    ('Angular velocity', 'The rate at which angular displacement changes: omega = delta theta / delta t, with SI unit rad/s. It is a vector quantity whose direction follows the right-hand rule.'),
    ('Right-hand rule (angular velocity)', 'Hold the axis with the right hand and curl fingers in the direction of rotation; the thumb points in the direction of the angular velocity vector.'),
    ('Tangential velocity', 'The linear velocity along the tangent to the circle: v_t = s / t = 2*pi*r / T = r * omega, with SI unit m/s.'),
    ('Centripetal acceleration', 'Also called radial acceleration: acceleration in circular motion caused by the continuous change in direction of velocity, always directed toward the center of the circle: a_c = v^2 / r = r * omega^2.'),
    ('Centripetal force', 'The force that causes centripetal acceleration, always directed toward the center and perpendicular to the velocity vector: F_c = m * a_c = mv^2 / r.'),
    ('Conical pendulum', 'A mass tied to a string of length L whirled in a horizontal circle of radius r at constant speed with the string at constant angle theta to the vertical: T sin(theta) = mv^2/r, T cos(theta) = mg, tan(theta) = v^2/(rg).'),
    ('Banked road', 'A curved road tilted at angle theta to the horizontal so the horizontal component of normal force provides centripetal force without side-slip: tan(theta) = v^2 / (rg).')
ON CONFLICT (name) DO NOTHING;

-- 2. Links.
CREATE TEMP TABLE _g11_u3b_links (concept_name text, subsection_title text) ON COMMIT DROP;

INSERT INTO _g11_u3b_links (concept_name, subsection_title) VALUES
    ('Free fall', 'Vertical Motion'),
    ('Acceleration due to gravity', 'Vertical Motion'),
    ('Equations of free fall', 'Vertical Motion'),
    ('Fluid friction (drag force)', 'Vertical Motion'),
    ('Terminal velocity', 'Vertical Motion'),
    ('Galileo Galilei', 'Vertical Motion'),
    ('Reaction time', 'Vertical Motion'),
    ('Reaction distance', 'Vertical Motion'),
    ('Uniform circular motion', 'Uniform Circular Motion'),
    ('Angular displacement', 'Uniform Circular Motion'),
    ('Tangential displacement', 'Uniform Circular Motion'),
    ('Angular velocity', 'Uniform Circular Motion'),
    ('Right-hand rule (angular velocity)', 'Uniform Circular Motion'),
    ('Tangential velocity', 'Uniform Circular Motion'),
    ('Centripetal acceleration', 'Uniform Circular Motion'),
    ('Centripetal force', 'Uniform Circular Motion'),
    ('Conical pendulum', 'Uniform Circular Motion'),
    ('Banked road', 'Uniform Circular Motion');

INSERT INTO concept_occurrences (canonical_concept_id, subsection_id)
SELECT cc.id, s.id
FROM _g11_u3b_links l
JOIN canonical_concepts cc ON cc.name = l.concept_name
JOIN subsections s ON s.title = l.subsection_title
JOIN textbook_units tu ON tu.id = s.unit_id
JOIN subjects subj ON subj.id = tu.subject_id
JOIN grades g ON g.id = tu.grade_id
WHERE subj.name = 'Physics' AND g.number = 11 AND tu.unit_number = 3
ON CONFLICT (canonical_concept_id, subsection_id) DO NOTHING;

DO $$
DECLARE expected int; actual int;
BEGIN
    SELECT count(*) INTO expected FROM _g11_u3b_links;
    SELECT count(*) INTO actual
    FROM _g11_u3b_links l
    JOIN canonical_concepts cc ON cc.name = l.concept_name
    JOIN subsections s ON s.title = l.subsection_title
    JOIN textbook_units tu ON tu.id = s.unit_id
    JOIN subjects subj ON subj.id = tu.subject_id
    JOIN grades g ON g.id = tu.grade_id
    JOIN concept_occurrences co ON co.canonical_concept_id = cc.id AND co.subsection_id = s.id
    WHERE subj.name = 'Physics' AND g.number = 11 AND tu.unit_number = 3;
    IF actual <> expected THEN
        RAISE EXCEPTION 'G11 Unit 3 seed 051: expected % links, found % (apply seed 050 first)', expected, actual;
    END IF;
END $$;

COMMIT;
