-- Seed: Physics Grade 10, Unit 2 "Uniformly Accelerated Motion"
-- Sections 2.1-2.6 (pages 21-55).
-- Reuses existing Grade 9 canonical_concepts: 'Frame of reference', 'Position',
-- 'Distance', 'Displacement', 'Average speed', 'Velocity', 'Average velocity',
-- 'Instantaneous velocity', 'Instantaneous speed', 'Acceleration',
-- 'Deceleration', 'Acceleration due to gravity', 'Slope of a position-time graph'.
-- Concepts are verbatim/near-verbatim textbook definitions.
-- Idempotent script. Follows the pattern of seeds 024/026/027.
-- Safety: aborts (and rolls back) if any link fails to resolve.

BEGIN;

-- 1. Unit 2 row (subject exists; grade 10 ensured by seed 029).
INSERT INTO textbook_units (subject_id, grade_id, unit_number, title)
SELECT
    (SELECT id FROM subjects WHERE name = 'Physics'),
    (SELECT id FROM grades WHERE number = 10),
    2,
    'Uniformly Accelerated Motion'
ON CONFLICT (subject_id, grade_id, unit_number) DO NOTHING;

UPDATE textbook_units
SET title = 'Uniformly Accelerated Motion'
WHERE subject_id = (SELECT id FROM subjects WHERE name = 'Physics')
  AND grade_id = (SELECT id FROM grades WHERE number = 10)
  AND unit_number = 2;

-- 2. Subsections (exact TOC / section headings without numbers, first printed page).
INSERT INTO subsections (unit_id, title, page_number, body_read)
SELECT
    (SELECT id FROM textbook_units
     WHERE subject_id = (SELECT id FROM subjects WHERE name = 'Physics')
       AND grade_id = (SELECT id FROM grades WHERE number = 10)
       AND unit_number = 2),
    v.title, v.page_number, true
FROM (VALUES
    ('Position and Displacement', 22),
    ('Average velocity and instantaneous velocity', 25),
    ('Acceleration', 30),
    ('Equations of motion with constant acceleration', 36),
    ('Graphical representation of uniformly accelerated motion', 42),
    ('Relative velocity in one dimension', 50)
) AS v(title, page_number)
ON CONFLICT (unit_id, title) DO NOTHING;

-- 3. Canonical concepts (reused G9 names are skipped via ON CONFLICT DO NOTHING).
INSERT INTO canonical_concepts (name, description)
VALUES
    ('Frame of reference', 'An arbitrary set of axes from which the position and motion of an object are described.'),
    ('Position', 'The location of an object in a frame of reference (with reference to an origin).'),
    ('Distance', 'The total length of the actual path travelled by a moving body from the initial position to the final position. It is a scalar.'),
    ('Displacement', 'The difference between the final and initial positions of a body (delta s = s - s0). It is the shortest straight-line distance between two positions in a given direction and is a vector quantity.'),
    ('Average speed', 'The total distance traveled divided by the total time taken.'),
    ('Velocity', 'The physical quantity that describes how a moving object''s displacement changes with time; a vector quantity.'),
    ('Average velocity', 'The body''s displacement divided by the time interval during which that displacement occurs: v_av = (s - s0) / (t - t0).'),
    ('Instantaneous velocity', 'The velocity at a specific instant in time (or over an infinitesimally small time interval): the rate of change in displacement as change in time approaches zero.'),
    ('Instantaneous speed', 'The magnitude of instantaneous velocity.'),
    ('Acceleration', 'The rate of change of velocity in a given time interval. It occurs whenever an object speeds up, slows down, or changes direction.'),
    ('Deceleration', 'Occurs whenever the magnitude of the velocity is decreasing; the velocity and acceleration point in opposite directions.'),
    ('Average acceleration', 'The change in an object''s velocity divided by the time interval in which the change occurs: a_av = (v - v0) / (t - t0). SI unit: m/s^2.'),
    ('Instantaneous acceleration', 'The rate at which an object is changing its velocity at a specific instant in time (or over an infinitesimally small time interval): a = delta v / delta t as delta t approaches 0.'),
    ('Uniform acceleration', 'Motion in a straight line in which the velocity increases or decreases by equal amounts in equal intervals of time. Average and instantaneous acceleration are equal.'),
    ('Equations of uniformly accelerated motion', 'Equations relating displacement, time, initial velocity, final velocity, and constant acceleration: v = v0 + at, v_av = (v0 + v)/2, s = ((v0 + v)/2)t, s = v0 t + (1/2) a t^2, and v^2 = v0^2 + 2as.'),
    ('Free fall', 'The motion of any object moving freely under the influence of gravity alone, neglecting air resistance, regardless of its initial motion.'),
    ('Acceleration due to gravity', 'The constant downward acceleration experienced by a freely falling object near the Earth''s surface, denoted g (approximately 9.80 m/s^2 at the Earth''s surface).'),
    ('Equations of free fall', 'The constant-acceleration equations modified by replacing a with g and s with h: v = v0 + gt, h = v0 t + (1/2) g t^2, and v^2 = v0^2 + 2gh.'),
    ('Position-time graph (uniform acceleration)', 'A graph with position s on the y-axis and time t on the x-axis. For uniformly accelerated motion, s = v0 t + (1/2) a t^2 is quadratic, so the graph is a parabola.'),
    ('Tangent line', 'A straight line that touches a curve at a single point and has the same slope as the curve at that point.'),
    ('Slope of a position-time graph', 'The slope of the tangent to the position-time graph at a specific instant gives the instantaneous velocity at that time.'),
    ('Velocity-time graph (uniform acceleration)', 'A graph with velocity on the y-axis and time on the x-axis. For uniformly accelerated motion, the graph is a straight line (positive slope for acceleration, negative slope for retardation).'),
    ('Area under a velocity-time graph', 'The area under the curve in a velocity-time graph equals the change in position (total displacement) during that time interval.'),
    ('Slope of a velocity-time graph', 'The slope of the line on a velocity-time graph equals the acceleration of the particle: a = (v - v0) / t.'),
    ('Acceleration-time graph', 'A graph plotting acceleration on the y-axis and time on the x-axis. For uniformly accelerated motion, it is a straight line parallel to the time axis (slope zero).'),
    ('Area under an acceleration-time graph', 'The area under the line on an acceleration-time graph equals the change in velocity during that time interval.'),
    ('Relative motion', 'Motion as observed depending on the location (frame of reference) of the observer.'),
    ('Relative velocity', 'The velocity of an object with respect to another object or observer: v_AB = v_A - v_B. In 1D, magnitude is |v_A - v_B| for same direction and v_A + v_B for opposite directions.')
ON CONFLICT (name) DO NOTHING;

-- 4. Links.
CREATE TEMP TABLE _g10_u2_links (concept_name text, subsection_title text) ON COMMIT DROP;

INSERT INTO _g10_u2_links (concept_name, subsection_title) VALUES
    ('Frame of reference', 'Position and Displacement'),
    ('Position', 'Position and Displacement'),
    ('Distance', 'Position and Displacement'),
    ('Displacement', 'Position and Displacement'),
    ('Average speed', 'Average velocity and instantaneous velocity'),
    ('Velocity', 'Average velocity and instantaneous velocity'),
    ('Average velocity', 'Average velocity and instantaneous velocity'),
    ('Instantaneous velocity', 'Average velocity and instantaneous velocity'),
    ('Instantaneous speed', 'Average velocity and instantaneous velocity'),
    ('Acceleration', 'Acceleration'),
    ('Deceleration', 'Acceleration'),
    ('Average acceleration', 'Acceleration'),
    ('Instantaneous acceleration', 'Acceleration'),
    ('Uniform acceleration', 'Equations of motion with constant acceleration'),
    ('Equations of uniformly accelerated motion', 'Equations of motion with constant acceleration'),
    ('Free fall', 'Equations of motion with constant acceleration'),
    ('Acceleration due to gravity', 'Equations of motion with constant acceleration'),
    ('Equations of free fall', 'Equations of motion with constant acceleration'),
    ('Position-time graph (uniform acceleration)', 'Graphical representation of uniformly accelerated motion'),
    ('Tangent line', 'Graphical representation of uniformly accelerated motion'),
    ('Slope of a position-time graph', 'Graphical representation of uniformly accelerated motion'),
    ('Velocity-time graph (uniform acceleration)', 'Graphical representation of uniformly accelerated motion'),
    ('Area under a velocity-time graph', 'Graphical representation of uniformly accelerated motion'),
    ('Slope of a velocity-time graph', 'Graphical representation of uniformly accelerated motion'),
    ('Acceleration-time graph', 'Graphical representation of uniformly accelerated motion'),
    ('Area under an acceleration-time graph', 'Graphical representation of uniformly accelerated motion'),
    ('Relative motion', 'Relative velocity in one dimension'),
    ('Relative velocity', 'Relative velocity in one dimension');

INSERT INTO concept_occurrences (canonical_concept_id, subsection_id)
SELECT cc.id, s.id
FROM _g10_u2_links l
JOIN canonical_concepts cc ON cc.name = l.concept_name
JOIN subsections s ON s.title = l.subsection_title
JOIN textbook_units tu ON tu.id = s.unit_id
JOIN subjects subj ON subj.id = tu.subject_id
JOIN grades g ON g.id = tu.grade_id
WHERE subj.name = 'Physics' AND g.number = 10 AND tu.unit_number = 2
ON CONFLICT (canonical_concept_id, subsection_id) DO NOTHING;

DO $$
DECLARE expected int; actual int;
BEGIN
    SELECT count(*) INTO expected FROM _g10_u2_links;
    SELECT count(*) INTO actual
    FROM _g10_u2_links l
    JOIN canonical_concepts cc ON cc.name = l.concept_name
    JOIN subsections s ON s.title = l.subsection_title
    JOIN textbook_units tu ON tu.id = s.unit_id
    JOIN subjects subj ON subj.id = tu.subject_id
    JOIN grades g ON g.id = tu.grade_id
    JOIN concept_occurrences co ON co.canonical_concept_id = cc.id AND co.subsection_id = s.id
    WHERE subj.name = 'Physics' AND g.number = 10 AND tu.unit_number = 2;
    IF actual <> expected THEN
        RAISE EXCEPTION 'G10 Unit 2 seed 031: expected % links, found % (check subsection titles / concept names)', expected, actual;
    END IF;
END $$;

COMMIT;
