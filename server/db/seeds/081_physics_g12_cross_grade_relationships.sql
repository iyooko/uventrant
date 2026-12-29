-- Seed: cross-grade (Grade 9-11 -> Grade 12) and cross-unit (Grade 12)
-- relationship edges for Physics.
-- Convention: from_concept = prerequisite, to_concept = dependent concept.
-- No people as concepts or prerequisites.
-- Requires seeds 001-080 applied. Idempotent.

BEGIN;

CREATE TEMP TABLE _g12_xg_rel (prereq text, dependent text, rtype text, tier text, notes text) ON COMMIT DROP;

INSERT INTO _g12_xg_rel (prereq, dependent, rtype, tier, notes) VALUES
    -- G9-G11 -> G12 Unit 1 (Application of physics in other fields)
    ('Electromagnetic wave', 'Spectroscopy', 'prerequisite', 'SOURCE_SUPPORTED', 'G9 U6 / G10 U6 -> G12 U1 p.2-3, matter-EM radiation interaction'),
    ('Center of mass', 'Center of gravity', 'continuation', 'SOURCE_SUPPORTED', 'G11 U4 p.164 -> G12 U1 p.3-4, weight effectively acts at center of gravity'),
    ('Speed of light', 'Light year', 'prerequisite', 'SOURCE_SUPPORTED', 'G10 U6 -> G12 U1 p.7, distance light travels in one year'),
    ('Speed of light', 'Radar (Radio Detection and Ranging)', 'prerequisite', 'SOURCE_SUPPORTED', 'G10 U6 -> G12 U1 p.17-18, R = ct / 2'),
    ('Sound wave', 'Stethoscope', 'prerequisite', 'SOURCE_SUPPORTED', 'G9 U6 -> G12 U1 p.15, acoustic transmission of body sounds'),
    ('Sound wave', 'Ultrasound', 'prerequisite', 'SOURCE_SUPPORTED', 'G9 U6 -> G12 U1 p.15, sound waves above 20 kHz'),
    ('Reflection of sound', 'Ultrasound', 'prerequisite', 'SOURCE_SUPPORTED', 'G9 U6 -> G12 U1 p.15-16, echo reflections form ultrasound images'),
    ('Magnetic field', 'Magnetic Resonance Imaging (MRI)', 'prerequisite', 'SOURCE_SUPPORTED', 'G10 U5 -> G12 U1 p.13, strong magnetic field aligns hydrogen protons'),
    ('Linear momentum', 'Missile', 'prerequisite', 'SOURCE_SUPPORTED', 'G11 U4 -> G12 U1 p.18-19, rocket/jet thrust propulsion'),
    ('Projectile motion', 'Missile', 'prerequisite', 'SOURCE_SUPPORTED', 'G12 U2 p.25 -> G12 U1 p.19, ballistic missile follows projectile arc'),
    -- G9-G11 -> G12 Unit 2 (Two-dimensional motion)
    ('Free fall', 'Projectile motion', 'prerequisite', 'SOURCE_SUPPORTED', 'G10 U2 / G11 U3 -> G12 U2 p.25, vertical component is free fall'),
    ('Components of a vector', 'Inclined projectile motion', 'prerequisite', 'SOURCE_SUPPORTED', 'G10 U1 / G11 U2 -> G12 U2 p.29, v_0x = v_0 cos(theta), v_0y = v_0 sin(theta)'),
    ('Equations of uniformly accelerated motion', 'Projectile motion', 'prerequisite', 'SOURCE_SUPPORTED', 'G10 U2 / G11 U3 -> G12 U2 p.26-31, applies kinematic equations to x and y'),
    ('Equations of uniformly accelerated motion', 'Equations of uniformly accelerated rotational motion', 'continuation', 'SOURCE_SUPPORTED', 'G10 U2 / G11 U3 -> G12 U2 p.41-42, direct rotational analogue'),
    ('Uniform circular motion', 'Rotational motion', 'continuation', 'SOURCE_SUPPORTED', 'G11 U3 p.79 -> G12 U2 p.39, extends point circular motion to rigid body rotation'),
    ('Inertia', 'Moment of inertia', 'continuation', 'SOURCE_SUPPORTED', 'G9 U4 / G11 U4 -> G12 U2 p.51-52, rotational analogue of mass/inertia'),
    ('Newton''s second law of motion', 'Newton''s second law for rotation', 'continuation', 'SOURCE_SUPPORTED', 'G9 U4 / G11 U4 -> G12 U2 p.52, tau = I alpha analogue of F = ma'),
    ('Four fundamental forces', 'Newton''s law of universal gravitation', 'continuation', 'SOURCE_SUPPORTED', 'G11 U4 p.97 -> G12 U2 p.59, gravitational force between masses'),
    ('Period (T)', 'Orbital period', 'continuation', 'SOURCE_SUPPORTED', 'G9 U6 -> G12 U2 p.56-57, period applied to orbital revolution'),
    -- G9-G11 -> G12 Unit 3 (Fluid Mechanics)
    ('Force', 'Pressure', 'prerequisite', 'SOURCE_SUPPORTED', 'G9 U4 -> G12 U3 p.73, P = F / A'),
    ('Weight', 'Atmospheric pressure', 'prerequisite', 'SOURCE_SUPPORTED', 'G9 U4 / G11 U4 -> G12 U3 p.90, weight of overlying air column'),
    ('Temperature', 'Ideal gas equation', 'prerequisite', 'SOURCE_SUPPORTED', 'G11 U5 p.176 -> G12 U3 p.80-81, PV = nRT uses absolute temperature'),
    ('Acceleration due to gravity', 'Hydrostatic pressure', 'prerequisite', 'SOURCE_SUPPORTED', 'G9 U4 / G10 U2 -> G12 U3 p.88, P = P_0 + rho g h'),
    ('Weight', 'Archimedes'' principle', 'prerequisite', 'SOURCE_SUPPORTED', 'G9 U4 / G11 U4 -> G12 U3 p.97, F_B = weight of displaced fluid'),
    ('Friction', 'Viscosity', 'continuation', 'SOURCE_SUPPORTED', 'G11 U4 -> G12 U3 p.104, internal friction between fluid layers'),
    ('Phase (state of matter)', 'Fluid', 'prerequisite', 'SOURCE_SUPPORTED', 'G11 U5 p.196 -> G12 U3 p.69, liquids and gases are fluids'),
    -- G9-G11 -> G12 Unit 4 (Electromagnetism)
    ('Electric current', 'Ampere''s law', 'prerequisite', 'SOURCE_SUPPORTED', 'G10 U4 -> G12 U4 p.122, magnetic field around loop proportional to current'),
    ('Resistance', 'Induced current', 'prerequisite', 'SOURCE_SUPPORTED', 'G10 U4 -> G12 U4 p.130 Ex 4.3, I = emf / R'),
    ('Ohm''s law', 'Induced current', 'prerequisite', 'SOURCE_SUPPORTED', 'G10 U4 -> G12 U4 p.130 Ex 4.3, I = emf / R'),
    ('Efficiency', 'Transformer', 'prerequisite', 'SOURCE_SUPPORTED', 'G9 U5 -> G12 U4 p.132, eta = P_out / P_in x 100%'),
    ('Power', 'Transformer', 'prerequisite', 'SOURCE_SUPPORTED', 'G9 U4 / G11 U4 -> G12 U4 p.132, efficiency defined via input/output power'),
    -- G9-G11 / G12 U4 -> G12 Unit 5 (Basics of electronics)
    ('Conductivity', 'Semiconductor', 'prerequisite', 'SOURCE_SUPPORTED', 'G10 U4 / G11 U6 -> G12 U5 p.143, conductivity between conductor and insulator'),
    ('Electric field', 'Barrier potential', 'prerequisite', 'SOURCE_SUPPORTED', 'G10 U4 / G11 U6 -> G12 U5 p.148, fixed-ion E-field creates barrier potential'),
    ('Alternating current (AC)', 'Rectification', 'prerequisite', 'SOURCE_SUPPORTED', 'G12 U4 p.131 -> G12 U5 p.151, rectifier converts AC to DC'),
    ('Transformer', 'Rectifier', 'prerequisite', 'SOURCE_SUPPORTED', 'G12 U4 p.133 -> G12 U5 p.151-152, charger steps down AC before rectifying to DC'),
    ('Capacitor', 'Full-wave bridge rectifier', 'prerequisite', 'SOURCE_SUPPORTED', 'G11 U6 p.270 -> G12 U5 p.152-153, smoothing capacitor reduces ripple'),
    ('Photon', 'Light-emitting diode (LED)', 'prerequisite', 'SOURCE_SUPPORTED', 'G12 U1 p.7 -> G12 U5 p.153, LED emits photons across junction'),
    ('Photon', 'Photodiode', 'prerequisite', 'SOURCE_SUPPORTED', 'G12 U1 p.7 -> G12 U5 p.153, absorbed photons generate photocurrent'),
    ('Resistance', 'Integrated circuit (IC)', 'prerequisite', 'SOURCE_SUPPORTED', 'G10 U4 -> G12 U5 p.162, IC integrates resistors'),
    ('Capacitor', 'Integrated circuit (IC)', 'prerequisite', 'SOURCE_SUPPORTED', 'G11 U6 p.270 -> G12 U5 p.162, IC integrates capacitors');

INSERT INTO concept_relationships (from_concept_id, to_concept_id, relationship_type, evidence_tier, notes)
SELECT f.id, t.id, r.rtype::relationship_type, r.tier::evidence_tier, r.notes
FROM _g12_xg_rel r
JOIN canonical_concepts f ON f.name = r.prereq
JOIN canonical_concepts t ON t.name = r.dependent
ON CONFLICT (from_concept_id, to_concept_id, relationship_type) DO NOTHING;

DO $$
DECLARE expected int; actual int;
BEGIN
    SELECT count(*) INTO expected FROM _g12_xg_rel;
    SELECT count(*) INTO actual
    FROM _g12_xg_rel r
    JOIN canonical_concepts f ON f.name = r.prereq
    JOIN canonical_concepts t ON t.name = r.dependent
    JOIN concept_relationships cr ON cr.from_concept_id = f.id
        AND cr.to_concept_id = t.id
        AND cr.relationship_type = r.rtype::relationship_type;
    IF actual <> expected THEN
        RAISE EXCEPTION 'G12 cross-grade seed 081: expected % edges, found % (apply seeds 001-080 first)', expected, actual;
    END IF;
END $$;

COMMIT;
