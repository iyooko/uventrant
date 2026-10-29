-- Seed: remaining canonical concepts for Physics Grade 9, Unit 5
-- "Simple Machines".
-- Sources: "Simple Machines and their Purposes" (pages 86-87: work input,
-- work output) and "Mechanical Advantage, Velocity Ratio and Efficiency of
-- Simple Machine" (pages 101-111: lever classes, inclined plane, wedge,
-- screw, wheel and axle).
-- Also fixes the First-class lever link that seed 022 missed (typo in the
-- subsection title).
-- Concepts are verbatim/near-verbatim textbook definitions.
-- Idempotent script. Follows the pattern of seed 022.
-- Safety: aborts (and rolls back) if any link fails to resolve.

BEGIN;

INSERT INTO canonical_concepts (name, description)
VALUES
    ('Work input', 'Work input = effort x distance moved by effort.'),
    ('Work output', 'Work output = load x distance moved by load. A machine provides a work output that may be used to move a load.'),
    ('Second-class lever', 'A lever that has the load in the middle, between the effort and the fulcrum (second order lever). The fulcrum is usually closer to the load, which reduces the force needed to accomplish the work. Examples: wheelbarrow, a pair of nutcrackers, a bottle opener. IMA is always greater than one.'),
    ('Third-class lever', 'A lever that has the effort in the middle, between the load and the fulcrum (third order lever). This arrangement requires large force to move the load but facilitates movement of the load over a long distance with a relatively small movement of the force arm. Examples: a fishing pole, a pair of tweezers, an arm lifting a weight, a broom, a hockey stick, a spade or a shovel. IMA is always less than one.'),
    ('Inclined plane', 'The simplest machine of all the machines: a sloping surface that connects two points together. An inclined plane is another name for a ramp.'),
    ('Wedge', 'A simple machine used to separate two objects or split objects apart. Examples include knives, nails, axes and spears. The load is the force exerted on the object being split and the effort is the force applied to the top of the wedge.'),
    ('Screw', 'Any cylinder with helical thread around it. It includes nuts and bolts. It is used to hold objects together, to dig into the ground and to bore through rocks.'),
    ('Pitch of a screw', 'The distance a screw penetrates into the material in one turn, equal to the separation between the threads; denoted p.'),
    ('Wheel and axle', 'A simple machine comprised of a large wheel secured to a smaller wheel which is called an axle.')
ON CONFLICT (name) DO NOTHING;

CREATE TEMP TABLE _u5c_links (concept_name text, subsection_title text) ON COMMIT DROP;

INSERT INTO _u5c_links (concept_name, subsection_title) VALUES
    ('Work input', 'Simple Machines and their Purposes'),
    ('Work output', 'Simple Machines and their Purposes'),
    ('First-class lever', 'Mechanical Advantage, Velocity Ratio and Efficiency of Simple Machine'),
    ('Second-class lever', 'Mechanical Advantage, Velocity Ratio and Efficiency of Simple Machine'),
    ('Third-class lever', 'Mechanical Advantage, Velocity Ratio and Efficiency of Simple Machine'),
    ('Inclined plane', 'Mechanical Advantage, Velocity Ratio and Efficiency of Simple Machine'),
    ('Wedge', 'Mechanical Advantage, Velocity Ratio and Efficiency of Simple Machine'),
    ('Screw', 'Mechanical Advantage, Velocity Ratio and Efficiency of Simple Machine'),
    ('Pitch of a screw', 'Mechanical Advantage, Velocity Ratio and Efficiency of Simple Machine'),
    ('Wheel and axle', 'Mechanical Advantage, Velocity Ratio and Efficiency of Simple Machine');

INSERT INTO concept_occurrences (canonical_concept_id, subsection_id)
SELECT cc.id, s.id
FROM _u5c_links l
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
    SELECT count(*) INTO expected FROM _u5c_links;
    SELECT count(*) INTO actual
    FROM _u5c_links l
    JOIN canonical_concepts cc ON cc.name = l.concept_name
    JOIN subsections s ON s.title = l.subsection_title
    JOIN textbook_units tu ON tu.id = s.unit_id
    JOIN subjects subj ON subj.id = tu.subject_id
    JOIN grades g ON g.id = tu.grade_id
    JOIN concept_occurrences co ON co.canonical_concept_id = cc.id AND co.subsection_id = s.id
    WHERE subj.name = 'Physics' AND g.number = 9 AND tu.unit_number = 5;
    IF actual <> expected THEN
        RAISE EXCEPTION 'Unit 5 seed 024: expected % links, found % (check subsection titles / earlier seeds applied)', expected, actual;
    END IF;
END $$;

COMMIT;
