-- Seed: Physics Grade 11, Unit 3 "Motion in One and Two Dimensions" (Part 1: Sections 3.1-3.3, pp. 48-69).
-- Requires seed 045 (creates Physics/Grade 11).
-- Reuses existing canonical_concepts: 'Acceleration', 'Deceleration',
-- 'Average acceleration', 'Instantaneous acceleration', 'Uniform acceleration',
-- 'Average velocity', 'Instantaneous velocity',
-- 'Equations of uniformly accelerated motion', 'Uniform motion',
-- 'Position-time graph (uniform acceleration)', 'Slope of a position-time graph',
-- 'Velocity-time graph (uniform acceleration)', 'Slope of a velocity-time graph',
-- 'Area under a velocity-time graph', 'Acceleration-time graph'.
-- Concepts are verbatim/near-verbatim textbook definitions.
-- Idempotent script. Follows the pattern of seeds 024/026/027/029.
-- Safety: aborts (and rolls back) if any link fails to resolve.

BEGIN;

-- 1. Unit 3 row.
INSERT INTO textbook_units (subject_id, grade_id, unit_number, title)
SELECT
    (SELECT id FROM subjects WHERE name = 'Physics'),
    (SELECT id FROM grades WHERE number = 11),
    3,
    'Motion in One and Two Dimensions'
ON CONFLICT (subject_id, grade_id, unit_number) DO NOTHING;

UPDATE textbook_units
SET title = 'Motion in One and Two Dimensions'
WHERE subject_id = (SELECT id FROM subjects WHERE name = 'Physics')
  AND grade_id = (SELECT id FROM grades WHERE number = 11)
  AND unit_number = 3;

-- 2. Subsections (all 5 exact headings without numbers, first printed page).
INSERT INTO subsections (unit_id, title, page_number, body_read)
SELECT
    (SELECT id FROM textbook_units
     WHERE subject_id = (SELECT id FROM subjects WHERE name = 'Physics')
       AND grade_id = (SELECT id FROM grades WHERE number = 11)
       AND unit_number = 3),
    v.title, v.page_number, true
FROM (VALUES
    ('Uniformly Accelerated Motion in 1D', 48),
    ('Equations of Uniformly Accelerated Motion in 1D', 54),
    ('Graphical Representation of Uniformly accelerated Motion in 1 D', 60),
    ('Vertical Motion', 70),
    ('Uniform Circular Motion', 79)
) AS v(title, page_number)
ON CONFLICT (unit_id, title) DO NOTHING;

-- 3. Canonical concepts (reused names are skipped via ON CONFLICT DO NOTHING).
INSERT INTO canonical_concepts (name, description)
VALUES
    ('Acceleration', 'The rate of change of velocity, or change in velocity per unit time. A vector quantity with SI unit m/s^2. An object accelerates when velocity changes in magnitude, direction, or both.'),
    ('Deceleration', 'Slowing down, which occurs when velocity and acceleration have opposite signs. Negative acceleration is not always deceleration.'),
    ('Average acceleration', 'The ratio of the change in velocity (vf - vi) to the time interval (tf - ti): a_av = (vf - vi) / delta t.'),
    ('Instantaneous acceleration', 'The acceleration at a specific instant in time, obtained as the limit of average acceleration as delta t approaches zero: a_ins = lim (delta t -> 0) delta v / delta t.'),
    ('Uniform acceleration', 'Motion with constant acceleration in which velocity changes by equal amounts in equal time intervals; average acceleration equals instantaneous acceleration and v_av = (vi + vf) / 2.'),
    ('Average velocity', 'Velocity representing motion over a time interval: v_av = s / t. For uniformly accelerated motion, v_av = (vi + vf) / 2.'),
    ('Instantaneous velocity', 'The velocity at a particular instant of time (distinct from average velocity over a time interval).'),
    ('Equations of uniformly accelerated motion', 'Vector kinematics equations for constant acceleration in a straight line: vf = vi + at, v_av = (vi + vf)/2, s = ((vi + vf)/2)t, s = vi*t + (1/2)at^2, s = vf*t - (1/2)at^2, vf^2 = vi^2 + 2as.'),
    ('Stopping distance', 'The total distance a moving vehicle travels from detecting a hazard until coming to a stop: stopping distance = reaction distance + braking distance = v*t + v^2 / (2*mu*g).'),
    ('Braking distance', 'The distance a vehicle travels while braking to a stop due to friction: s_braking = v^2 / (2*a_brake) = v^2 / (2*mu*g).'),
    ('Reaction time', 'The time taken for a person to observe, think, and act in response to a sudden event or hazard before beginning to brake or swerve.'),
    ('Reaction distance', 'The distance traveled during reaction time at speed v: s_r = v * t.'),
    ('Uniform motion', 'Motion at constant velocity, represented by a straight line with constant slope on a displacement-time graph (s = vt).'),
    ('Position-time graph (uniform acceleration)', 'A graph showing how displacement/position changes with time (dependent variable on y-axis, time on x-axis); curved parabola for uniformly accelerated motion.'),
    ('Slope of a position-time graph', 'The steepness (rise/run = delta x / delta t) of a position-time graph, which equals the velocity of the motion.'),
    ('Velocity-time graph (uniform acceleration)', 'A graph showing how velocity changes with time; a straight line for constant acceleration.'),
    ('Slope of a velocity-time graph', 'The ratio delta v / delta t on a velocity-time graph, which gives the acceleration of the motion.'),
    ('Area under a velocity-time graph', 'The area between a velocity-time graph line and the time axis, which gives the displacement of the object.'),
    ('Acceleration-time graph', 'A graph showing how acceleration changes with time; for constant acceleration, a line parallel to the time axis.')
ON CONFLICT (name) DO NOTHING;

-- 4. Links.
CREATE TEMP TABLE _g11_u3a_links (concept_name text, subsection_title text) ON COMMIT DROP;

INSERT INTO _g11_u3a_links (concept_name, subsection_title) VALUES
    ('Acceleration', 'Uniformly Accelerated Motion in 1D'),
    ('Deceleration', 'Uniformly Accelerated Motion in 1D'),
    ('Average acceleration', 'Uniformly Accelerated Motion in 1D'),
    ('Instantaneous acceleration', 'Uniformly Accelerated Motion in 1D'),
    ('Uniform acceleration', 'Uniformly Accelerated Motion in 1D'),
    ('Average velocity', 'Uniformly Accelerated Motion in 1D'),
    ('Instantaneous velocity', 'Equations of Uniformly Accelerated Motion in 1D'),
    ('Equations of uniformly accelerated motion', 'Equations of Uniformly Accelerated Motion in 1D'),
    ('Stopping distance', 'Equations of Uniformly Accelerated Motion in 1D'),
    ('Braking distance', 'Equations of Uniformly Accelerated Motion in 1D'),
    ('Reaction time', 'Equations of Uniformly Accelerated Motion in 1D'),
    ('Reaction distance', 'Equations of Uniformly Accelerated Motion in 1D'),
    ('Uniform motion', 'Graphical Representation of Uniformly accelerated Motion in 1 D'),
    ('Position-time graph (uniform acceleration)', 'Graphical Representation of Uniformly accelerated Motion in 1 D'),
    ('Slope of a position-time graph', 'Graphical Representation of Uniformly accelerated Motion in 1 D'),
    ('Velocity-time graph (uniform acceleration)', 'Graphical Representation of Uniformly accelerated Motion in 1 D'),
    ('Slope of a velocity-time graph', 'Graphical Representation of Uniformly accelerated Motion in 1 D'),
    ('Area under a velocity-time graph', 'Graphical Representation of Uniformly accelerated Motion in 1 D'),
    ('Acceleration-time graph', 'Graphical Representation of Uniformly accelerated Motion in 1 D');

INSERT INTO concept_occurrences (canonical_concept_id, subsection_id)
SELECT cc.id, s.id
FROM _g11_u3a_links l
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
    SELECT count(*) INTO expected FROM _g11_u3a_links;
    SELECT count(*) INTO actual
    FROM _g11_u3a_links l
    JOIN canonical_concepts cc ON cc.name = l.concept_name
    JOIN subsections s ON s.title = l.subsection_title
    JOIN textbook_units tu ON tu.id = s.unit_id
    JOIN subjects subj ON subj.id = tu.subject_id
    JOIN grades g ON g.id = tu.grade_id
    JOIN concept_occurrences co ON co.canonical_concept_id = cc.id AND co.subsection_id = s.id
    WHERE subj.name = 'Physics' AND g.number = 11 AND tu.unit_number = 3;
    IF actual <> expected THEN
        RAISE EXCEPTION 'G11 Unit 3 seed 050: expected % links, found % (check subsection titles / concept names)', expected, actual;
    END IF;
END $$;

COMMIT;
