-- Seed: Physics Grade 11, Unit 4 "Dynamics" (Part 1: Sections 4.1-4.3, pp. 96-127).
-- Requires seed 045 (creates Physics/Grade 11).
-- Reuses existing canonical_concepts: 'Force', 'Contact forces', 'Non-contact forces',
-- 'Isaac Newton', 'Newton''s first law of motion', 'Inertia',
-- 'Newton''s second law of motion', 'Newton''s third law of motion',
-- 'Weight', 'Free-body diagram', 'First condition of equilibrium',
-- 'Dynamic equilibrium'.
-- Concepts are verbatim/near-verbatim textbook definitions.
-- Idempotent script. Follows the pattern of seeds 024/026/027/029.
-- Safety: aborts (and rolls back) if any link fails to resolve.

BEGIN;

-- 1. Unit 4 row.
INSERT INTO textbook_units (subject_id, grade_id, unit_number, title)
SELECT
    (SELECT id FROM subjects WHERE name = 'Physics'),
    (SELECT id FROM grades WHERE number = 11),
    4,
    'Dynamics'
ON CONFLICT (subject_id, grade_id, unit_number) DO NOTHING;

UPDATE textbook_units
SET title = 'Dynamics'
WHERE subject_id = (SELECT id FROM subjects WHERE name = 'Physics')
  AND grade_id = (SELECT id FROM grades WHERE number = 11)
  AND unit_number = 4;

-- 2. Subsections (all 6 exact headings without numbers, first printed page).
INSERT INTO subsections (unit_id, title, page_number, body_read)
SELECT
    (SELECT id FROM textbook_units
     WHERE subject_id = (SELECT id FROM subjects WHERE name = 'Physics')
       AND grade_id = (SELECT id FROM grades WHERE number = 11)
       AND unit_number = 4),
    v.title, v.page_number, true
FROM (VALUES
    ('The Concept of Force and Newton''s Laws of motion', 96),
    ('Frictional Force', 112),
    ('The First Condition of Equilibrium', 126),
    ('Work, Energy and Power', 128),
    ('Conservation of mechanical energy', 144),
    ('Impulse and Linear Momentum', 148)
) AS v(title, page_number)
ON CONFLICT (unit_id, title) DO NOTHING;

-- 3. Canonical concepts (reused names are skipped via ON CONFLICT DO NOTHING).
INSERT INTO canonical_concepts (name, description)
VALUES
    ('Dynamics', 'The subdivision of mechanics that deals with the motion of objects in relation to the physical factor that causes the motion, the force.'),
    ('Force', 'An external agent (push or pull) acting on a body that changes its state of rest or motion, or deforms its shape or size. Vector quantity with SI unit newton (1 N = 1 kg m/s^2).'),
    ('Contact forces', 'Forces that result from physical contact between two bodies, such as stretching a spring, pulling a box, or kicking a ball.'),
    ('Non-contact forces', 'Also called field forces: forces that operate at a distance without physical contact, such as gravitational, electrostatic, and magnetic forces.'),
    ('Four fundamental forces', 'All fundamental forces in nature are field forces, in decreasing strength: strong nuclear force, electromagnetic force, weak nuclear force, and gravitational force.'),
    ('Isaac Newton', 'English physicist and mathematician (1642-1727) who formulated the laws of motion, law of universal gravitation, and calculus.'),
    ('Newton''s first law of motion', 'Also called the law of inertia: an object at rest remains at rest and an object in motion continues along a straight line with constant speed unless an external net force acts upon it.'),
    ('Inertia', 'The tendency of a body to oppose any change in its state of rest or its state of uniform motion. Mass is a measure of inertia.'),
    ('Inertial frame of reference', 'A frame of reference that is at rest or moves with constant velocity, in which Newton''s laws of motion hold true.'),
    ('Non-inertial frame of reference', 'An accelerating frame of reference (speeding up, slowing down, or changing direction), in which Newton''s laws do not hold in standard form.'),
    ('Newton''s second law of motion', 'When an unbalanced force acts on an object of mass m, it accelerates in the direction of the net force with magnitude directly proportional to the net force and inversely proportional to mass: F_net = m * a.'),
    ('Newton''s third law of motion', 'When a body exerts a force (action) on a second body, the second exerts a force (reaction) equal in magnitude and opposite in direction on the first body. Action and reaction act on two different bodies.'),
    ('Weight', 'The gravitational pull on an object: W = m * g, directed downward toward Earth''s center. Unlike mass, weight varies with location (g).'),
    ('Normal force', 'A contact force with which two surfaces push one another, acting perpendicular (normal) to the surface of contact. On a level surface FN = mg; on an incline FN = mg cos(theta).'),
    ('Friction', 'A contact force that opposes the motion or attempted motion of one surface over another, caused by microscopic roughness of contacting surfaces.'),
    ('Static friction', 'Friction between two contacting surfaces at rest relative to each other; takes any value 0 <= F_s <= mu_s * F_N.'),
    ('Kinetic friction', 'Friction between two surfaces while one slides over the other: F_k = mu_k * F_N. Generally smaller than maximum static friction (mu_k < mu_s).'),
    ('Coefficient of friction', 'Dimensionless ratio of the frictional force to the normal force: mu = F_f / F_N (mu_s for static, mu_k for kinetic).'),
    ('Limiting friction', 'The maximum value of static friction (F_s,max = mu_s * F_N) just when a body begins to slide.'),
    ('Free-body diagram', 'A drawing showing only those forces that act directly on the object of interest, with arrow sizes indicating magnitudes and directions indicating force directions.'),
    ('Atwood''s machine', 'Two masses connected by a light cord over a massless, frictionless pulley, sometimes used to measure acceleration due to gravity: a = (m2 - m1)g / (m1 + m2).'),
    ('Tension force', 'The pulling force transmitted along a string or cable when an object attached to it is pulled; acts equally on both ends if the cable mass is negligible.'),
    ('First condition of equilibrium', 'For a body in translational equilibrium (at rest or moving with constant velocity, a = 0), the vector sum of all forces acting on it is zero: sum F = 0 (sum F_x = 0, sum F_y = 0).'),
    ('Dynamic equilibrium', 'A state of translational equilibrium in which a body moves at constant speed in a fixed direction (constant velocity, zero acceleration, zero net force).')
ON CONFLICT (name) DO NOTHING;

-- 4. Links.
CREATE TEMP TABLE _g11_u4a_links (concept_name text, subsection_title text) ON COMMIT DROP;

INSERT INTO _g11_u4a_links (concept_name, subsection_title) VALUES
    ('Dynamics', 'The Concept of Force and Newton''s Laws of motion'),
    ('Force', 'The Concept of Force and Newton''s Laws of motion'),
    ('Contact forces', 'The Concept of Force and Newton''s Laws of motion'),
    ('Non-contact forces', 'The Concept of Force and Newton''s Laws of motion'),
    ('Four fundamental forces', 'The Concept of Force and Newton''s Laws of motion'),
    ('Isaac Newton', 'The Concept of Force and Newton''s Laws of motion'),
    ('Newton''s first law of motion', 'The Concept of Force and Newton''s Laws of motion'),
    ('Inertia', 'The Concept of Force and Newton''s Laws of motion'),
    ('Inertial frame of reference', 'The Concept of Force and Newton''s Laws of motion'),
    ('Non-inertial frame of reference', 'The Concept of Force and Newton''s Laws of motion'),
    ('Newton''s second law of motion', 'The Concept of Force and Newton''s Laws of motion'),
    ('Newton''s third law of motion', 'The Concept of Force and Newton''s Laws of motion'),
    ('Weight', 'The Concept of Force and Newton''s Laws of motion'),
    ('Normal force', 'The Concept of Force and Newton''s Laws of motion'),
    ('Friction', 'Frictional Force'),
    ('Static friction', 'Frictional Force'),
    ('Kinetic friction', 'Frictional Force'),
    ('Coefficient of friction', 'Frictional Force'),
    ('Limiting friction', 'Frictional Force'),
    ('Free-body diagram', 'Frictional Force'),
    ('Atwood''s machine', 'Frictional Force'),
    ('Tension force', 'Frictional Force'),
    ('First condition of equilibrium', 'The First Condition of Equilibrium'),
    ('Dynamic equilibrium', 'The First Condition of Equilibrium');

INSERT INTO concept_occurrences (canonical_concept_id, subsection_id)
SELECT cc.id, s.id
FROM _g11_u4a_links l
JOIN canonical_concepts cc ON cc.name = l.concept_name
JOIN subsections s ON s.title = l.subsection_title
JOIN textbook_units tu ON tu.id = s.unit_id
JOIN subjects subj ON subj.id = tu.subject_id
JOIN grades g ON g.id = tu.grade_id
WHERE subj.name = 'Physics' AND g.number = 11 AND tu.unit_number = 4
ON CONFLICT (canonical_concept_id, subsection_id) DO NOTHING;

DO $$
DECLARE expected int; actual int;
BEGIN
    SELECT count(*) INTO expected FROM _g11_u4a_links;
    SELECT count(*) INTO actual
    FROM _g11_u4a_links l
    JOIN canonical_concepts cc ON cc.name = l.concept_name
    JOIN subsections s ON s.title = l.subsection_title
    JOIN textbook_units tu ON tu.id = s.unit_id
    JOIN subjects subj ON subj.id = tu.subject_id
    JOIN grades g ON g.id = tu.grade_id
    JOIN concept_occurrences co ON co.canonical_concept_id = cc.id AND co.subsection_id = s.id
    WHERE subj.name = 'Physics' AND g.number = 11 AND tu.unit_number = 4;
    IF actual <> expected THEN
        RAISE EXCEPTION 'G11 Unit 4 seed 053: expected % links, found % (check subsection titles / concept names)', expected, actual;
    END IF;
END $$;

COMMIT;
