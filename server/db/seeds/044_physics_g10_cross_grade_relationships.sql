-- Seed: cross-grade (Grade 9 -> Grade 10) and cross-unit (Grade 10)
-- prerequisite relationship edges for Physics.
-- Convention: from_concept = the prerequisite, to_concept = the dependent concept.
-- Tiers: SOURCE_SUPPORTED (textbook references prior grade/unit) or
-- PEDAGOGICAL_INFERENCE (conceptual prerequisite without explicit citation).
-- Requires Grade 9 seeds (001-028) and Grade 10 seeds (029-042) applied.
-- Idempotent. Safety: aborts (and rolls back) if any edge fails to resolve.

BEGIN;

CREATE TEMP TABLE _g10_xg_rel (prereq text, dependent text, rtype text, tier text, notes text) ON COMMIT DROP;

INSERT INTO _g10_xg_rel (prereq, dependent, rtype, tier, notes) VALUES
    -- G9 -> G10 Unit 1 (Vector Quantities)
    ('Vector quantities', 'Algebraic representation of a vector', 'prerequisite', 'SOURCE_SUPPORTED', 'G9 U2 -> G10 U1 p.2-3, recalls Grade 9 vectors/scalars'),
    ('Vector quantities', 'Vector addition', 'prerequisite', 'SOURCE_SUPPORTED', 'G9 U2 -> G10 U1 p.6'),
    ('Scalar quantities', 'Vector addition', 'prerequisite', 'SOURCE_SUPPORTED', 'G9 U2 -> G10 U1 p.6, contrasts scalar vs vector addition'),
    -- G9 -> G10 Unit 2 (Uniformly Accelerated Motion)
    ('Uniform motion', 'Uniform acceleration', 'continuation', 'SOURCE_SUPPORTED', 'G9 U3 -> G10 U2 p.21, opens by recalling Grade 9 uniform motion'),
    ('Distance', 'Position', 'prerequisite', 'PEDAGOGICAL_INFERENCE', 'G9 U3 -> G10 U2 p.22-23'),
    ('Speed', 'Average speed', 'prerequisite', 'SOURCE_SUPPORTED', 'G9 U3 -> G10 U2 p.26, recalls Grade 9 speed'),
    ('Displacement', 'Average velocity', 'prerequisite', 'SOURCE_SUPPORTED', 'G9 U3 -> G10 U2 p.26, recalls Grade 9 displacement'),
    ('Velocity', 'Average acceleration', 'prerequisite', 'SOURCE_SUPPORTED', 'G9 U3 -> G10 U2 p.30-31'),
    ('Acceleration', 'Equations of uniformly accelerated motion', 'prerequisite', 'SOURCE_SUPPORTED', 'G9 U3 -> G10 U2 p.36'),
    ('Acceleration due to gravity', 'Free fall', 'prerequisite', 'SOURCE_SUPPORTED', 'G9 U4 -> G10 U2 p.39'),
    ('Frame of reference', 'Relative motion', 'prerequisite', 'SOURCE_SUPPORTED', 'G9 U3 -> G10 U2 p.50-51'),
    -- G9 -> G10 Unit 3 (Elasticity and Static Equilibrium of Rigid Body)
    ('Force', 'Deforming force', 'prerequisite', 'SOURCE_SUPPORTED', 'G9 U4 -> G10 U3 p.59-60, recalls force effect from Grade 9'),
    ('Mass', 'Density', 'prerequisite', 'SOURCE_SUPPORTED', 'G9 U2 -> G10 U3 p.63, rho = m/V'),
    ('Length', 'Density', 'prerequisite', 'PEDAGOGICAL_INFERENCE', 'G9 U2 -> G10 U3 p.63, volume derives from length'),
    ('Force', 'Stress', 'prerequisite', 'SOURCE_SUPPORTED', 'G9 U4 -> G10 U3 p.67-68, F/A'),
    ('Restoring force', 'Elasticity', 'prerequisite', 'PEDAGOGICAL_INFERENCE', 'G9 U6 -> G10 U3 p.60, spring elasticity connection'),
    ('Spring constant', 'Modulus of elasticity', 'prerequisite', 'PEDAGOGICAL_INFERENCE', 'G9 U6 -> G10 U3 p.69, conceptual parallel to k in Hooke''s law'),
    ('Hooke''s law', 'Young modulus', 'deepening', 'SOURCE_SUPPORTED', 'G9 U6 -> G10 U3 p.69, p.72, extends Hooke''s law to stress/strain'),
    ('Newton''s second law of motion', 'First condition of equilibrium', 'prerequisite', 'SOURCE_SUPPORTED', 'G9 U4 -> G10 U3 p.78, explicitly cites Newton''s second law'),
    ('Force', 'Torque', 'prerequisite', 'SOURCE_SUPPORTED', 'G9 U4 -> G10 U3 p.79, tau = Fr sin(theta)'),
    ('Weight', 'Static equilibrium', 'prerequisite', 'SOURCE_SUPPORTED', 'G9 U4 -> G10 U3 p.80-81, free-body diagram examples use gravity/weight'),
    -- G9 -> G10 Unit 4 (Static and Current Electricity)
    ('Electromagnetism', 'Electricity', 'prerequisite', 'PEDAGOGICAL_INFERENCE', 'G9 U1 -> G10 U4 p.91, branch context'),
    ('Force', 'Coulomb''s law', 'prerequisite', 'SOURCE_SUPPORTED', 'G9 U4 -> G10 U4 p.102, electrostatic force in Newtons'),
    ('Non-contact forces', 'Coulomb''s law', 'prerequisite', 'PEDAGOGICAL_INFERENCE', 'G9 U4 -> G10 U4 p.102, action-at-a-distance force'),
    ('Michael Faraday', 'Electric field lines', 'prerequisite', 'SOURCE_SUPPORTED', 'G9 U1 -> G10 U4 p.104, credits Michael Faraday'),
    ('Time (physical quantity)', 'Electric current', 'prerequisite', 'SOURCE_SUPPORTED', 'G9 U2 -> G10 U4 p.111, I = delta Q / delta t'),
    ('Work', 'Electric potential difference', 'prerequisite', 'SOURCE_SUPPORTED', 'G9 U4 -> G10 U4 p.113, V = W/Q'),
    ('Potential energy', 'Electric potential difference', 'prerequisite', 'SOURCE_SUPPORTED', 'G9 U4 -> G10 U4 p.112-113, electric potential energy'),
    ('Energy', 'Load (electric circuit)', 'prerequisite', 'SOURCE_SUPPORTED', 'G9 U4 -> G10 U4 p.108, dissipates electrical energy'),
    -- G9 -> G10 Unit 5 (Magnetism)
    ('Electromagnetism', 'Magnetism', 'prerequisite', 'PEDAGOGICAL_INFERENCE', 'G9 U1 -> G10 U5 p.151, branch context'),
    ('Non-contact forces', 'Magnetism', 'prerequisite', 'SOURCE_SUPPORTED', 'G9 U4 -> G10 U5 p.151, forces without touching'),
    ('Force', 'Magnetic force on a moving charge', 'prerequisite', 'SOURCE_SUPPORTED', 'G9 U4 -> G10 U5 p.165'),
    ('Energy', 'Electric motor and generator (magnetic principle)', 'prerequisite', 'SOURCE_SUPPORTED', 'G9 U4 -> G10 U5 p.152, p.173, mechanical/electrical energy conversion'),
    -- G9 -> G10 Unit 6 (EM Waves & Geometrical Optics)
    ('Wave', 'Electromagnetic wave', 'prerequisite', 'SOURCE_SUPPORTED', 'G9 U6 -> G10 U6 p.177-178, explicitly recalls Grade 9 wave definition'),
    ('Wave', 'Mechanical wave', 'prerequisite', 'SOURCE_SUPPORTED', 'G9 U6 -> G10 U6 p.178'),
    ('Frequency (f)', 'Electromagnetic spectrum', 'prerequisite', 'SOURCE_SUPPORTED', 'G9 U6 -> G10 U6 p.180'),
    ('Wavelength', 'Electromagnetic spectrum', 'prerequisite', 'SOURCE_SUPPORTED', 'G9 U6 -> G10 U6 p.180'),
    ('Frequency (f)', 'Wave speed equation', 'prerequisite', 'SOURCE_SUPPORTED', 'G9 U6 -> G10 U6 p.187, c = lambda f'),
    ('Wavelength', 'Wave speed equation', 'prerequisite', 'SOURCE_SUPPORTED', 'G9 U6 -> G10 U6 p.187, c = lambda f'),
    ('Optics', 'Geometrical optics', 'deepening', 'SOURCE_SUPPORTED', 'G9 U1 -> G10 U6 p.177'),
    ('Reflection of sound', 'Reflection of light', 'continuation', 'PEDAGOGICAL_INFERENCE', 'G9 U6 -> G10 U6 p.190, parallel wave reflection behavior'),
    ('Refraction of sound', 'Refraction of light', 'continuation', 'PEDAGOGICAL_INFERENCE', 'G9 U6 -> G10 U6 p.192-193, bending from speed change'),
    -- G10 cross-unit links (explicitly referenced across units)
    ('Vector quantities', 'Displacement', 'prerequisite', 'SOURCE_SUPPORTED', 'G10 U1 -> G10 U2 p.23'),
    ('Vector quantities', 'Velocity', 'prerequisite', 'SOURCE_SUPPORTED', 'G10 U1 -> G10 U2 p.26'),
    ('Vector subtraction', 'Relative velocity', 'prerequisite', 'PEDAGOGICAL_INFERENCE', 'G10 U1 -> G10 U2 p.51, v_AB = v_A - v_B'),
    ('Components of a vector', 'First condition of equilibrium', 'prerequisite', 'SOURCE_SUPPORTED', 'G10 U1 -> G10 U3 p.78-79, p.81-82, force resolution'),
    ('Electric field', 'Magnetic field', 'continuation', 'SOURCE_SUPPORTED', 'G10 U4 -> G10 U5 p.155, explicitly recalls Unit 4 electric field'),
    ('Electric field lines', 'Magnetic field lines', 'continuation', 'SOURCE_SUPPORTED', 'G10 U4 -> G10 U5 p.157-158, compares electric and magnetic field lines'),
    ('Electric field', 'Electromagnetic wave', 'prerequisite', 'SOURCE_SUPPORTED', 'G10 U4 -> G10 U6 p.178, EM wave made of oscillating E and B fields'),
    ('Magnetic field', 'Electromagnetic wave', 'prerequisite', 'SOURCE_SUPPORTED', 'G10 U5 -> G10 U6 p.178, EM wave made of oscillating E and B fields'),
    ('Velocity', 'Magnetic force on a moving charge', 'prerequisite', 'SOURCE_SUPPORTED', 'G10 U2 -> G10 U5 p.165, F = qvB sin(theta)'),
    ('Speed of light', 'Dispersion of light', 'prerequisite', 'PEDAGOGICAL_INFERENCE', 'G10 U6 p.192, p.200');

INSERT INTO concept_relationships (from_concept_id, to_concept_id, relationship_type, evidence_tier, notes)
SELECT f.id, t.id, r.rtype::relationship_type, r.tier::evidence_tier, r.notes
FROM _g10_xg_rel r
JOIN canonical_concepts f ON f.name = r.prereq
JOIN canonical_concepts t ON t.name = r.dependent
ON CONFLICT (from_concept_id, to_concept_id, relationship_type) DO NOTHING;

DO $$
DECLARE expected int; actual int;
BEGIN
    SELECT count(*) INTO expected FROM _g10_xg_rel;
    SELECT count(*) INTO actual
    FROM _g10_xg_rel r
    JOIN canonical_concepts f ON f.name = r.prereq
    JOIN canonical_concepts t ON t.name = r.dependent
    JOIN concept_relationships cr ON cr.from_concept_id = f.id
        AND cr.to_concept_id = t.id
        AND cr.relationship_type = r.rtype::relationship_type;
    IF actual <> expected THEN
        RAISE EXCEPTION 'G10 cross-grade seed 044: expected % edges, found % (apply seeds 001-043 first)', expected, actual;
    END IF;
END $$;

COMMIT;
