-- Seed: cross-grade (Grade 9/10 -> Grade 11) and cross-unit (Grade 11)
-- prerequisite relationship edges for Physics.
-- Convention: from_concept = the prerequisite, to_concept = the dependent concept.
-- Tiers: SOURCE_SUPPORTED (textbook references prior grade/unit) or
-- PEDAGOGICAL_INFERENCE (conceptual prerequisite without explicit citation).
-- Requires Grade 9-10 seeds (001-044) and Grade 11 seeds (045-065) applied.
-- Idempotent. Safety: aborts (and rolls back) if any edge fails to resolve.
-- Verified zero duplicate (from, to, type) and zero same-pair-different-type
-- conflicts against all existing DB edges and G11 unit relationship seeds.

BEGIN;

CREATE TEMP TABLE _g11_xg_rel (prereq text, dependent text, rtype text, tier text, notes text) ON COMMIT DROP;

INSERT INTO _g11_xg_rel (prereq, dependent, rtype, tier, notes) VALUES
    -- G9/G10 -> G11 Unit 1 (Physics and Human Society)
    ('Speed of light', 'Gravitational wave', 'prerequisite', 'SOURCE_SUPPORTED', 'G10 U6 -> G11 U1 p.12, gravitational waves travel at c'),
    ('Electromagnetic wave', 'Black hole', 'prerequisite', 'SOURCE_SUPPORTED', 'G10 U6 -> G11 U1 p.11, gravity so strong light (EM wave) cannot escape'),
    ('Albert Einstein', 'Gravitational wave', 'prerequisite', 'SOURCE_SUPPORTED', 'G9 U1 -> G11 U1 p.12, predicted by Einstein''s theory of gravity (1916)'),
    -- G9/G10 -> G11 Unit 2 (Vectors)
    ('Scalar (dot) product', 'Work', 'deepening', 'SOURCE_SUPPORTED', 'G11 U2 p.43 Ex 2.14, W = F . S'),
    ('Scalar (dot) product', 'Power', 'deepening', 'SOURCE_SUPPORTED', 'G11 U2 p.43 Ex 2.15, P = F . v'),
    -- G9/G10 -> G11 Unit 3 (Motion in 1D and 2D)
    ('Coefficient of friction', 'Braking distance', 'prerequisite', 'SOURCE_SUPPORTED', 'G11 U4 p.114 -> G11 U3 p.57, s = v^2 / (2 mu g)'),
    ('Velocity', 'Tangential velocity', 'prerequisite', 'SOURCE_SUPPORTED', 'G10 U2 -> G11 U3 p.81'),
    ('Period (T)', 'Tangential velocity', 'prerequisite', 'SOURCE_SUPPORTED', 'G9 U6 -> G11 U3 p.82, v_t = 2 pi r / T'),
    ('Force', 'Centripetal force', 'prerequisite', 'SOURCE_SUPPORTED', 'G9 U4 -> G11 U3 p.85, F_c = m a_c'),
    ('Newton''s second law of motion', 'Centripetal force', 'prerequisite', 'SOURCE_SUPPORTED', 'G9 U4 -> G11 U3 p.85, applies F = ma to circular motion'),
    ('Friction', 'Centripetal force', 'prerequisite', 'SOURCE_SUPPORTED', 'G11 U4 -> G11 U3 p.88, friction provides centripetal force on roundabout'),
    ('Tension force', 'Conical pendulum', 'prerequisite', 'SOURCE_SUPPORTED', 'G11 U4 -> G11 U3 p.89, horizontal tension provides centripetal force'),
    ('Normal force', 'Banked road', 'prerequisite', 'SOURCE_SUPPORTED', 'G11 U4 -> G11 U3 p.89-90, normal force provides centripetal force'),
    -- G9/G10 -> G11 Unit 4 (Dynamics)
    ('Frame of reference', 'Inertial frame of reference', 'prerequisite', 'SOURCE_SUPPORTED', 'G10 U2 -> G11 U4 p.102'),
    ('Acceleration due to gravity', 'Weight', 'prerequisite', 'SOURCE_SUPPORTED', 'G10 U2 -> G11 U4 p.108, W = mg'),
    ('Hooke''s law', 'Elastic potential energy', 'prerequisite', 'SOURCE_SUPPORTED', 'G9 U6 -> G11 U4 p.136, p.138, PE = (1/2)kx^2'),
    ('Spring constant', 'Elastic potential energy', 'prerequisite', 'SOURCE_SUPPORTED', 'G9 U6 -> G11 U4 p.136, p.138, PE = (1/2)kx^2'),
    ('Hooke''s law', 'Work done by a variable force', 'prerequisite', 'SOURCE_SUPPORTED', 'G9 U6 -> G11 U4 p.135-136, spring extension work'),
    ('Velocity', 'Linear momentum', 'prerequisite', 'SOURCE_SUPPORTED', 'G10 U2 -> G11 U4 p.148, p = mv'),
    ('Mass', 'Linear momentum', 'prerequisite', 'SOURCE_SUPPORTED', 'G9 U2 -> G11 U4 p.148, p = mv'),
    ('Scalar (dot) product', 'Instantaneous power', 'prerequisite', 'SOURCE_SUPPORTED', 'G11 U2 p.43 -> G11 U4 p.141, P = F . v'),
    ('Force', 'Impulse', 'prerequisite', 'SOURCE_SUPPORTED', 'G9 U4 -> G11 U4 p.150, J = F delta t'),
    -- G9/G10 -> G11 Unit 5 (Heat Conduction and Calorimetry)
    ('Thermodynamics', 'Heat', 'prerequisite', 'PEDAGOGICAL_INFERENCE', 'G9 U1 -> G11 U5 p.176, branch context'),
    ('Thermodynamics', 'Internal energy', 'prerequisite', 'PEDAGOGICAL_INFERENCE', 'G9 U1 -> G11 U5 p.177, branch context'),
    ('Electromagnetic wave', 'Radiation (heat transfer)', 'prerequisite', 'SOURCE_SUPPORTED', 'G10 U6 -> G11 U5 p.179, p.182, radiation transfers heat via EM waves'),
    ('Radiant energy', 'Radiation (heat transfer)', 'prerequisite', 'SOURCE_SUPPORTED', 'G10 U6 -> G11 U5 p.182, radiant heat is radiant energy'),
    ('Kinetic energy', 'Temperature', 'prerequisite', 'SOURCE_SUPPORTED', 'G10 U4/G9 U4 -> G11 U5 p.176, related to average kinetic energy of particles'),
    ('Density', 'Anomalous expansion of water', 'prerequisite', 'SOURCE_SUPPORTED', 'G10 U3 -> G11 U5 p.190, water density maximum at 4 deg C'),
    ('Power', 'Calorimetry', 'prerequisite', 'SOURCE_SUPPORTED', 'G9 U4/G10 -> G11 U5 p.205, electrical heating E = Pt'),
    -- G9/G10 -> G11 Unit 6 (Electrostatics and Electric Circuit)
    ('Coulomb''s law', 'Electric potential', 'prerequisite', 'SOURCE_SUPPORTED', 'G10 U4 -> G11 U6 p.233-234, V = kQ/r'),
    ('Work', 'Electric potential', 'prerequisite', 'SOURCE_SUPPORTED', 'G9 U4 -> G11 U6 p.233, V = W/q'),
    ('Magnetic field', 'Galvanometer', 'prerequisite', 'SOURCE_SUPPORTED', 'G10 U5 -> G11 U6 p.254, coil deflects in constant magnetic field'),
    ('Magnetic force on a current-carrying wire', 'Galvanometer', 'prerequisite', 'PEDAGOGICAL_INFERENCE', 'G10 U5 -> G11 U6 p.254, torque on current-carrying coil'),
    ('Ohm''s law', 'Potential divider', 'prerequisite', 'SOURCE_SUPPORTED', 'G10 U4 -> G11 U6 p.257, V_1 = I R_1'),
    ('Parallel circuit', 'Capacitors in parallel', 'prerequisite', 'SOURCE_SUPPORTED', 'G10 U4 -> G11 U6 p.275, parallel connection analogy'),
    ('Series circuit', 'Capacitors in series', 'prerequisite', 'SOURCE_SUPPORTED', 'G10 U4 -> G11 U6 p.276, series connection analogy'),
    ('Electric potential difference', 'Heating element', 'prerequisite', 'PEDAGOGICAL_INFERENCE', 'G10 U4 -> G11 U6 p.281, mains 220-240V heating appliances'),
    -- G9/G10/G11 -> G11 Unit 7 (Nuclear Physics)
    ('Nuclear Physics', 'Atomic nucleus', 'prerequisite', 'PEDAGOGICAL_INFERENCE', 'G9 U1 -> G11 U7 p.287, branch context'),
    ('Coulomb''s law', 'Strong nuclear force', 'prerequisite', 'SOURCE_SUPPORTED', 'G10 U4 -> G11 U7 p.294, overcomes electrostatic proton repulsion'),
    ('Four fundamental forces', 'Strong nuclear force', 'continuation', 'SOURCE_SUPPORTED', 'G11 U4 p.97 -> G11 U7 p.294, revisits strong force'),
    ('Four fundamental forces', 'Weak nuclear force', 'continuation', 'SOURCE_SUPPORTED', 'G11 U4 p.97 -> G11 U7 p.294, revisits weak force'),
    ('Speed of light', 'Nuclear binding energy', 'prerequisite', 'SOURCE_SUPPORTED', 'G10 U6 -> G11 U7 p.295, BE = delta m c^2'),
    ('Albert Einstein', 'Nuclear binding energy', 'prerequisite', 'SOURCE_SUPPORTED', 'G9 U1 -> G11 U7 p.295, special relativity E = mc^2'),
    ('Electromagnetic wave', 'Gamma rays', 'prerequisite', 'SOURCE_SUPPORTED', 'G10 U6 -> G11 U7 p.302, high-energy EM radiation'),
    ('Magnetic Resonance Imaging (MRI)', 'Positron Emission Tomography (PET)', 'continuation', 'SOURCE_SUPPORTED', 'G10 U5 -> G11 U7 p.312-313, PET combined with CT/MRI');

INSERT INTO concept_relationships (from_concept_id, to_concept_id, relationship_type, evidence_tier, notes)
SELECT f.id, t.id, r.rtype::relationship_type, r.tier::evidence_tier, r.notes
FROM _g11_xg_rel r
JOIN canonical_concepts f ON f.name = r.prereq
JOIN canonical_concepts t ON t.name = r.dependent
ON CONFLICT (from_concept_id, to_concept_id, relationship_type) DO NOTHING;

DO $$
DECLARE expected int; actual int;
BEGIN
    SELECT count(*) INTO expected FROM _g11_xg_rel;
    SELECT count(*) INTO actual
    FROM _g11_xg_rel r
    JOIN canonical_concepts f ON f.name = r.prereq
    JOIN canonical_concepts t ON t.name = r.dependent
    JOIN concept_relationships cr ON cr.from_concept_id = f.id
        AND cr.to_concept_id = t.id
        AND cr.relationship_type = r.rtype::relationship_type;
    IF actual <> expected THEN
        RAISE EXCEPTION 'G11 cross-grade seed 066: expected % edges, found % (apply seeds 001-065 first)', expected, actual;
    END IF;
END $$;

COMMIT;
