-- Seed: Physics Grade 11, Unit 4 "Dynamics" (Part 2: Sections 4.4-4.6, pp. 128-166).
-- Requires seed 053 (creates Unit 4 and subsections).
-- Reuses existing canonical_concepts: 'Work', 'Energy', 'Kinetic energy',
-- 'Potential energy', 'Gravitational potential energy', 'Mechanical energy',
-- 'Power'.
-- Concepts are verbatim/near-verbatim textbook definitions.
-- Idempotent script. Follows the pattern of seeds 024/026/027/029.
-- Safety: aborts (and rolls back) if any link fails to resolve.

BEGIN;

-- 1. Canonical concepts (reused names are skipped via ON CONFLICT DO NOTHING).
INSERT INTO canonical_concepts (name, description)
VALUES
    ('Work', 'A means of transferring or transforming energy; done when a force acts on an object undergoing displacement: W = F . S = F S cos(theta). SI unit: joule (1 J = 1 N m = 10^7 erg).'),
    ('Work done by a variable force', 'Work calculated by summing infinitesimal works over a displacement, equal to the area under the force-versus-displacement (F vs S) graph. For a spring: W = (1/2)k(x2^2 - x1^2).'),
    ('Energy', 'The capacity to do work; exists in different forms and converts from one form to another with the total amount remaining constant.'),
    ('Kinetic energy', 'The energy a body possesses due to its motion: KE = (1/2)mv^2. Scalar quantity with SI unit joule.'),
    ('Work-energy theorem', 'The work done by the net force in displacing a particle equals the change in its kinetic energy: W_net = delta KE = (1/2)mv_f^2 - (1/2)mv_i^2.'),
    ('Potential energy', 'The energy of a body due to its relative position or shape.'),
    ('Gravitational potential energy', 'Potential energy due to the relative vertical position of a body: PE = mgh (change U = -W_g).'),
    ('Elastic potential energy', 'Potential energy stored due to a change in shape, such as a stretched or compressed spring: PE = (1/2)kx^2.'),
    ('Mechanical energy', 'The sum of the kinetic energy and potential energy of a body: ME = KE + PE.'),
    ('Conservative force', 'A force for which the work done between any two points is independent of the path taken, and zero around any closed path (examples: gravity, spring force).'),
    ('Non-conservative force', 'Also called dissipative force: a force whose work depends on the path taken and changes the mechanical energy of a system (W_d = delta ME), e.g., friction.'),
    ('Power', 'The rate of doing work or rate of energy conversion: P_av = W / t = F * v_av. SI unit: watt (1 W = 1 J/s); 1 horsepower = 746 W.'),
    ('Instantaneous power', 'The rate of doing work at a specific instant, written as the scalar product of force and instantaneous velocity: P = F . v.'),
    ('Law of conservation of mechanical energy', 'In the absence of dissipative forces like friction and air resistance, the total mechanical energy of a system remains unchanged: KE_i + PE_i = KE_f + PE_f (delta ME = 0).'),
    ('Linear momentum', 'The product of a body''s mass and its velocity: p = m * v. Vector quantity with SI unit kg m/s directed along velocity. Newton''s second law: F_net = delta p / delta t.'),
    ('Impulse', 'The product of the net force and the time interval during which it acts: J = F * delta t = delta p (also equal to the area under the net force-vs-time graph).'),
    ('Impulse-momentum theorem', 'The change in momentum of a particle during a time interval equals the impulse of the net force acting on it during that interval: J = F * delta t = delta p.'),
    ('Law of conservation of linear momentum', 'If no external net force acts on a system of interacting bodies, the total linear momentum remains constant: p_i = p_f (m1*v1i + m2*v2i = m1*v1f + m2*v2f).'),
    ('Collision', 'An event during which two particles come close to each other and interact by means of strong short-duration forces.'),
    ('Elastic collision', 'A collision in which both total linear momentum and total kinetic energy are conserved.'),
    ('Inelastic collision', 'A collision in which total linear momentum is conserved, but total kinetic energy is not conserved.'),
    ('Perfectly inelastic collision', 'An inelastic collision in which the colliding objects stick together after impact and move with a common velocity: m1*v1i + m2*v2i = (m1 + m2)v.'),
    ('Ballistic pendulum', 'A device used to determine the speed of a bullet by firing it into a suspended wooden block (perfectly inelastic collision followed by swing converting KE to gravitational PE): v = ((m1 + m2)/m1) sqrt(2gh).'),
    ('Center of mass', 'The point where the total mass of a body or system of objects is assumed to be concentrated and moves as if all external forces acted there: x_cm = sum(m_i x_i) / sum(m_i).'),
    ('Velocity of the center of mass', 'The total linear momentum divided by the total mass M of a system: v_cm = sum(m_i v_i) / M, so p_cm = M * v_cm.')
ON CONFLICT (name) DO NOTHING;

-- 2. Links.
CREATE TEMP TABLE _g11_u4b_links (concept_name text, subsection_title text) ON COMMIT DROP;

INSERT INTO _g11_u4b_links (concept_name, subsection_title) VALUES
    ('Work', 'Work, Energy and Power'),
    ('Work done by a variable force', 'Work, Energy and Power'),
    ('Energy', 'Work, Energy and Power'),
    ('Kinetic energy', 'Work, Energy and Power'),
    ('Work-energy theorem', 'Work, Energy and Power'),
    ('Potential energy', 'Work, Energy and Power'),
    ('Gravitational potential energy', 'Work, Energy and Power'),
    ('Elastic potential energy', 'Work, Energy and Power'),
    ('Mechanical energy', 'Work, Energy and Power'),
    ('Conservative force', 'Work, Energy and Power'),
    ('Non-conservative force', 'Work, Energy and Power'),
    ('Power', 'Work, Energy and Power'),
    ('Instantaneous power', 'Work, Energy and Power'),
    ('Mechanical energy', 'Conservation of mechanical energy'),
    ('Law of conservation of mechanical energy', 'Conservation of mechanical energy'),
    ('Linear momentum', 'Impulse and Linear Momentum'),
    ('Impulse', 'Impulse and Linear Momentum'),
    ('Impulse-momentum theorem', 'Impulse and Linear Momentum'),
    ('Law of conservation of linear momentum', 'Impulse and Linear Momentum'),
    ('Collision', 'Impulse and Linear Momentum'),
    ('Elastic collision', 'Impulse and Linear Momentum'),
    ('Inelastic collision', 'Impulse and Linear Momentum'),
    ('Perfectly inelastic collision', 'Impulse and Linear Momentum'),
    ('Ballistic pendulum', 'Impulse and Linear Momentum'),
    ('Center of mass', 'Impulse and Linear Momentum'),
    ('Velocity of the center of mass', 'Impulse and Linear Momentum');

INSERT INTO concept_occurrences (canonical_concept_id, subsection_id)
SELECT cc.id, s.id
FROM _g11_u4b_links l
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
    SELECT count(*) INTO expected FROM _g11_u4b_links;
    SELECT count(*) INTO actual
    FROM _g11_u4b_links l
    JOIN canonical_concepts cc ON cc.name = l.concept_name
    JOIN subsections s ON s.title = l.subsection_title
    JOIN textbook_units tu ON tu.id = s.unit_id
    JOIN subjects subj ON subj.id = tu.subject_id
    JOIN grades g ON g.id = tu.grade_id
    JOIN concept_occurrences co ON co.canonical_concept_id = cc.id AND co.subsection_id = s.id
    WHERE subj.name = 'Physics' AND g.number = 11 AND tu.unit_number = 4;
    IF actual <> expected THEN
        RAISE EXCEPTION 'G11 Unit 4 seed 054: expected % links, found % (apply seed 053 first)', expected, actual;
    END IF;
END $$;

COMMIT;
