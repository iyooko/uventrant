-- Seed: pulley, wheel-and-axle formulas and design activity concepts for
-- Physics Grade 9, Unit 5 "Simple Machines".
-- Sources: "The Pulley System" (pages 111-113, still under the 5.5 running
-- header), wheel and axle (page 111) and "Designing Simple Machine"
-- (pages 113-114).
-- Concepts are near-verbatim textbook definitions.
-- Idempotent script. Follows the pattern of seed 024.
-- Safety: aborts (and rolls back) if any link fails to resolve.

BEGIN;

INSERT INTO canonical_concepts (name, description)
VALUES
    ('Pulley', 'A circular body (wheel) with a groove surface that is free to rotate about its center. The kinds of pulleys are fixed pulley, movable pulley and compound pulley.'),
    ('Fixed pulley', 'A pulley comprising a fixed axle with the rope looped over the top. It is used to change the direction of the force. It is the only pulley that, when used individually, uses more effort than the load to lift the load. When attached to an unmovable object such as a ceiling or wall, it acts as a first class lever with the fulcrum at the axis, except that the bar becomes a rope. Its advantage is that you do not have to pull or push the pulley up and down; its disadvantage is that you have to apply more effort than the load.'),
    ('Movable pulley', 'A pulley whose axle is free to move up and down. If one end of the rope is fixed, applying an effort to the other end effectively provides about 2 times the force. A movable pulley has V.R = 2: to lift the load 1 m you have to pull 2 m of rope through the pulley. Its main advantage is that you use less effort to pull the load; its main disadvantage is that you have to pull or push the pulley up or down. For both fixed and movable pulleys there are energy losses due to friction, so M.A is always less than V.R.'),
    ('Compound pulley', 'The combination of a fixed and a movable pulley, sometimes called a block and tackle. The effort needed to lift the load is less than half the weight of the load. Its main disadvantage is that the effort travels a very long distance.'),
    ('Windlass', 'A device in which a rope is wrapped around a supported wheel and an effort is applied to the end of the rope, causing the wheel and axle to rotate. The effort has to move a long distance whereas the load moves a small distance, because the circumference of the wheel is much larger than the circumference of the axle. This is helpful to lift large loads.'),
    ('Mechanical advantage of wheel and axle', 'M.A = L / E, the ratio of the load to the effort. When the force is applied to the axle, the mechanical advantage is less than one and the output force is less than the input force. When the force is applied to the wheel, a small force on the wheel creates a stronger force on the axle.'),
    ('Velocity ratio of wheel and axle', 'V.R = distance moved by the effort / distance moved by the load = 2R / 2r = R / r, where R is the radius of the wheel and r is the radius of the axle. If there are no energy losses, V.R = M.A = I.M.A = R / r.'),
    ('Designing a simple machine', 'An activity in which learners list activities in their community that need simple machines, prioritize and select one activity in a group, collect the necessary materials, and design a machine that includes at least two simple machines.')
ON CONFLICT (name) DO NOTHING;

CREATE TEMP TABLE _u5d_links (concept_name text, subsection_title text) ON COMMIT DROP;

INSERT INTO _u5d_links (concept_name, subsection_title) VALUES
    ('Pulley', 'Mechanical Advantage, Velocity Ratio and Efficiency of Simple Machine'),
    ('Fixed pulley', 'Mechanical Advantage, Velocity Ratio and Efficiency of Simple Machine'),
    ('Movable pulley', 'Mechanical Advantage, Velocity Ratio and Efficiency of Simple Machine'),
    ('Compound pulley', 'Mechanical Advantage, Velocity Ratio and Efficiency of Simple Machine'),
    ('Windlass', 'Mechanical Advantage, Velocity Ratio and Efficiency of Simple Machine'),
    ('Mechanical advantage of wheel and axle', 'Mechanical Advantage, Velocity Ratio and Efficiency of Simple Machine'),
    ('Velocity ratio of wheel and axle', 'Mechanical Advantage, Velocity Ratio and Efficiency of Simple Machine'),
    ('Designing a simple machine', 'Designing Simple Machine');

INSERT INTO concept_occurrences (canonical_concept_id, subsection_id)
SELECT cc.id, s.id
FROM _u5d_links l
JOIN canonical_concepts cc ON cc.name = l.concept_name
JOIN subsections s ON s.title = l.subsection_title
JOIN textbook_units tu ON tu.id = s.unit_id
JOIN subjects subj ON subj.id = tu.subject_id
JOIN grades g ON g.id = tu.grade_id
WHERE subj.name = 'Physics' AND g.number = 9 AND tu.unit_number = 5
ON CONFLICT (canonical_concept_id, subsection_id) DO NOTHING;

DO $$
DECLARE expected int; actual int;
BEGIN
    SELECT count(*) INTO expected FROM _u5d_links;
    SELECT count(*) INTO actual
    FROM _u5d_links l
    JOIN canonical_concepts cc ON cc.name = l.concept_name
    JOIN subsections s ON s.title = l.subsection_title
    JOIN textbook_units tu ON tu.id = s.unit_id
    JOIN subjects subj ON subj.id = tu.subject_id
    JOIN grades g ON g.id = tu.grade_id
    JOIN concept_occurrences co ON co.canonical_concept_id = cc.id AND co.subsection_id = s.id
    WHERE subj.name = 'Physics' AND g.number = 9 AND tu.unit_number = 5;
    IF actual <> expected THEN
        RAISE EXCEPTION 'Unit 5 seed 025: expected % links, found % (check subsection titles / earlier seeds applied)', expected, actual;
    END IF;
END $$;

COMMIT;
