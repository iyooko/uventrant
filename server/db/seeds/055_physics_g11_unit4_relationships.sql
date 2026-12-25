-- Seed: prerequisite graph edges for Physics Grade 11, Unit 4 "Dynamics".
-- Convention: from_concept = the prerequisite, to_concept = the dependent concept.
-- Tiers follow migration 002: SOURCE_EXPLICIT / SOURCE_SUPPORTED / PEDAGOGICAL_INFERENCE / UNRESOLVED.
-- Requires seeds 053 and 054 applied. Idempotent.
-- Safety: aborts (and rolls back) if any edge fails to resolve.
-- NOTE: Omits edges already present in Grade 9/10 seeds (028, 034, 044).

BEGIN;

CREATE TEMP TABLE _g11_u4_rel (prereq text, dependent text, rtype text, tier text, notes text) ON COMMIT DROP;

INSERT INTO _g11_u4_rel (prereq, dependent, rtype, tier, notes) VALUES
    -- Section 4.1: Force and Newton's Laws (pp. 96-110)
    ('Force', 'Dynamics', 'prerequisite', 'SOURCE_EXPLICIT', 'p.95, p.97, dynamics studies motion in relation to force'),
    ('Force', 'Contact forces', 'prerequisite', 'SOURCE_EXPLICIT', 'p.97, type of force'),
    ('Force', 'Non-contact forces', 'prerequisite', 'SOURCE_EXPLICIT', 'p.97, field forces type of force'),
    ('Non-contact forces', 'Four fundamental forces', 'prerequisite', 'SOURCE_EXPLICIT', 'p.97, all fundamental forces are field forces'),
    ('Isaac Newton', 'Newton''s first law of motion', 'prerequisite', 'SOURCE_SUPPORTED', 'p.97-99, formulated by Newton'),
    ('Newton''s first law of motion', 'Inertia', 'prerequisite', 'SOURCE_EXPLICIT', 'p.99, law of inertia defines inertia'),
    ('Newton''s first law of motion', 'Inertial frame of reference', 'prerequisite', 'SOURCE_EXPLICIT', 'p.102, frame where Newton''s laws hold true'),
    ('Inertial frame of reference', 'Non-inertial frame of reference', 'prerequisite', 'SOURCE_EXPLICIT', 'p.102, accelerating frame contrasted with inertial'),
    ('Newton''s first law of motion', 'Newton''s second law of motion', 'prerequisite', 'SOURCE_EXPLICIT', 'p.103, consequence of first law'),
    ('Force', 'Newton''s second law of motion', 'prerequisite', 'SOURCE_EXPLICIT', 'p.104, F_net = ma'),
    ('Force', 'Newton''s third law of motion', 'prerequisite', 'SOURCE_EXPLICIT', 'p.106-107, action-reaction pairs'),
    ('Newton''s second law of motion', 'Weight', 'prerequisite', 'SOURCE_EXPLICIT', 'p.108, W = mg from second law'),
    ('Contact forces', 'Normal force', 'prerequisite', 'SOURCE_EXPLICIT', 'p.109, normal force is a contact force'),
    ('Weight', 'Normal force', 'prerequisite', 'SOURCE_SUPPORTED', 'p.109-110, FN = mg on level, mg cos(theta) on incline'),
    -- Section 4.2: Friction (pp. 112-124)
    ('Contact forces', 'Friction', 'prerequisite', 'SOURCE_EXPLICIT', 'p.112, p.169, contact force opposing motion'),
    ('Friction', 'Static friction', 'prerequisite', 'SOURCE_EXPLICIT', 'p.113, type of friction'),
    ('Friction', 'Kinetic friction', 'prerequisite', 'SOURCE_EXPLICIT', 'p.113, type of friction'),
    ('Normal force', 'Coefficient of friction', 'prerequisite', 'SOURCE_EXPLICIT', 'p.114, mu = F_f / F_N'),
    ('Friction', 'Coefficient of friction', 'prerequisite', 'SOURCE_EXPLICIT', 'p.114, mu = F_f / F_N'),
    ('Static friction', 'Limiting friction', 'prerequisite', 'SOURCE_EXPLICIT', 'p.114, maximum value of static friction'),
    ('Coefficient of friction', 'Limiting friction', 'prerequisite', 'SOURCE_EXPLICIT', 'p.114, F_s,max = mu_s F_N'),
    ('Coefficient of friction', 'Kinetic friction', 'prerequisite', 'SOURCE_EXPLICIT', 'p.114, F_k = mu_k F_N'),
    ('Newton''s second law of motion', 'Free-body diagram', 'prerequisite', 'SOURCE_EXPLICIT', 'p.119-120, most important step in applying second law'),
    ('Free-body diagram', 'Atwood''s machine', 'prerequisite', 'SOURCE_SUPPORTED', 'p.121-122, solved via FBD for each mass'),
    ('Newton''s second law of motion', 'Tension force', 'prerequisite', 'SOURCE_SUPPORTED', 'p.123-124, static and accelerating string tension'),
    -- Section 4.4-4.5: Work, Energy, Power (pp. 128-145)
    ('Force', 'Work', 'prerequisite', 'SOURCE_EXPLICIT', 'p.129, W = F . S'),
    ('Work', 'Work done by a variable force', 'prerequisite', 'SOURCE_EXPLICIT', 'p.134, area under F vs S graph'),
    ('Work', 'Energy', 'prerequisite', 'SOURCE_EXPLICIT', 'p.129, energy defined as capacity to do work'),
    ('Energy', 'Kinetic energy', 'prerequisite', 'SOURCE_EXPLICIT', 'p.136, energy due to motion'),
    ('Work', 'Work-energy theorem', 'prerequisite', 'SOURCE_EXPLICIT', 'p.137-138, W_net = delta KE'),
    ('Kinetic energy', 'Work-energy theorem', 'prerequisite', 'SOURCE_EXPLICIT', 'p.137-138, W_net = delta KE'),
    ('Energy', 'Potential energy', 'prerequisite', 'SOURCE_EXPLICIT', 'p.138, energy due to position or shape'),
    ('Potential energy', 'Gravitational potential energy', 'prerequisite', 'SOURCE_EXPLICIT', 'p.138, PE = mgh'),
    ('Potential energy', 'Elastic potential energy', 'prerequisite', 'SOURCE_EXPLICIT', 'p.138, PE = (1/2)kx^2'),
    ('Kinetic energy', 'Mechanical energy', 'prerequisite', 'SOURCE_EXPLICIT', 'p.138, ME = KE + PE'),
    ('Potential energy', 'Mechanical energy', 'prerequisite', 'SOURCE_EXPLICIT', 'p.138, ME = KE + PE'),
    ('Work', 'Conservative force', 'prerequisite', 'SOURCE_EXPLICIT', 'p.139, work path-independent'),
    ('Conservative force', 'Non-conservative force', 'prerequisite', 'SOURCE_EXPLICIT', 'p.139, does not satisfy conservative properties'),
    ('Friction', 'Non-conservative force', 'prerequisite', 'SOURCE_SUPPORTED', 'p.140, typical dissipative force'),
    ('Work', 'Power', 'prerequisite', 'SOURCE_EXPLICIT', 'p.140, P = W / t'),
    ('Power', 'Instantaneous power', 'prerequisite', 'SOURCE_EXPLICIT', 'p.141, P = F . v'),
    ('Mechanical energy', 'Law of conservation of mechanical energy', 'prerequisite', 'SOURCE_EXPLICIT', 'p.144, delta ME = 0 without dissipative forces'),
    ('Non-conservative force', 'Law of conservation of mechanical energy', 'prerequisite', 'SOURCE_SUPPORTED', 'p.144, holds in absence of dissipative forces'),
    -- Section 4.6: Impulse and Linear Momentum (pp. 148-166)
    ('Newton''s second law of motion', 'Linear momentum', 'prerequisite', 'SOURCE_SUPPORTED', 'p.150, F_net = delta p / delta t'),
    ('Linear momentum', 'Impulse', 'prerequisite', 'SOURCE_EXPLICIT', 'p.150-151, J = F delta t = delta p'),
    ('Impulse', 'Impulse-momentum theorem', 'prerequisite', 'SOURCE_EXPLICIT', 'p.150-151, impulse equals change in momentum'),
    ('Linear momentum', 'Impulse-momentum theorem', 'prerequisite', 'SOURCE_EXPLICIT', 'p.150-151, impulse equals change in momentum'),
    ('Newton''s third law of motion', 'Law of conservation of linear momentum', 'prerequisite', 'SOURCE_EXPLICIT', 'p.155, derived from F21 = -F12'),
    ('Impulse', 'Law of conservation of linear momentum', 'prerequisite', 'SOURCE_EXPLICIT', 'p.155, delta p1 = -delta p2'),
    ('Law of conservation of linear momentum', 'Collision', 'prerequisite', 'SOURCE_SUPPORTED', 'p.155, momentum conserved during isolated collision'),
    ('Collision', 'Elastic collision', 'prerequisite', 'SOURCE_EXPLICIT', 'p.155-156, type of collision'),
    ('Kinetic energy', 'Elastic collision', 'prerequisite', 'SOURCE_EXPLICIT', 'p.156, KE conserved in elastic collision'),
    ('Collision', 'Inelastic collision', 'prerequisite', 'SOURCE_EXPLICIT', 'p.155-156, type of collision'),
    ('Inelastic collision', 'Perfectly inelastic collision', 'prerequisite', 'SOURCE_EXPLICIT', 'p.156, p.159, objects stick together'),
    ('Perfectly inelastic collision', 'Ballistic pendulum', 'prerequisite', 'SOURCE_EXPLICIT', 'p.161-162, bullet embeds in block'),
    ('Law of conservation of mechanical energy', 'Ballistic pendulum', 'prerequisite', 'SOURCE_SUPPORTED', 'p.163, swing converts KE to mgh'),
    ('Law of conservation of linear momentum', 'Center of mass', 'prerequisite', 'SOURCE_EXPLICIT', 'p.164, restates conservation of momentum'),
    ('Center of mass', 'Velocity of the center of mass', 'prerequisite', 'SOURCE_EXPLICIT', 'p.165-166, v_cm from time rate of position of CM'),
    ('Linear momentum', 'Velocity of the center of mass', 'prerequisite', 'SOURCE_SUPPORTED', 'p.166, p_cm = M v_cm');

INSERT INTO concept_relationships (from_concept_id, to_concept_id, relationship_type, evidence_tier, notes)
SELECT f.id, t.id, r.rtype::relationship_type, r.tier::evidence_tier, r.notes
FROM _g11_u4_rel r
JOIN canonical_concepts f ON f.name = r.prereq
JOIN canonical_concepts t ON t.name = r.dependent
ON CONFLICT (from_concept_id, to_concept_id, relationship_type) DO NOTHING;

DO $$
DECLARE expected int; actual int;
BEGIN
    SELECT count(*) INTO expected FROM _g11_u4_rel;
    SELECT count(*) INTO actual
    FROM _g11_u4_rel r
    JOIN canonical_concepts f ON f.name = r.prereq
    JOIN canonical_concepts t ON t.name = r.dependent
    JOIN concept_relationships cr ON cr.from_concept_id = f.id
        AND cr.to_concept_id = t.id
        AND cr.relationship_type = r.rtype::relationship_type;
    IF actual <> expected THEN
        RAISE EXCEPTION 'G11 Unit 4 seed 055: expected % edges, found % (apply seeds 053-054 first)', expected, actual;
    END IF;
END $$;

COMMIT;
