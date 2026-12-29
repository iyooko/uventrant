-- Seed: prerequisite graph edges for Physics Grade 12, Unit 3 "Fluid Mechanics".
-- Convention: from_concept = prerequisite, to_concept = dependent concept.
-- Requires seeds 072 and 073 applied. No people as concepts or prerequisites.

BEGIN;

CREATE TEMP TABLE _g12_u3_rel (prereq text, dependent text, rtype text, tier text, notes text) ON COMMIT DROP;

INSERT INTO _g12_u3_rel (prereq, dependent, rtype, tier, notes) VALUES
    -- Section 3.1: Fluid Statics
    ('Fluid', 'Fluid mechanics', 'prerequisite', 'SOURCE_EXPLICIT', 'p.69, fluid mechanics studies fluid behavior at rest and in motion'),
    ('Fluid', 'Fluid statics', 'prerequisite', 'SOURCE_EXPLICIT', 'p.72, fluid statics studies fluids at rest'),
    ('Fluid mechanics', 'Fluid statics', 'prerequisite', 'SOURCE_EXPLICIT', 'p.69, p.72, branch of fluid mechanics'),
    ('Normal stress', 'Pressure', 'prerequisite', 'SOURCE_EXPLICIT', 'p.72-73, for fluid at rest, normal stress is pressure'),
    ('Shear stress', 'Fluid', 'prerequisite', 'SOURCE_SUPPORTED', 'p.69, p.72, fluid cannot resist shear stress at rest'),
    ('Pressure', 'Pascal (unit)', 'prerequisite', 'SOURCE_EXPLICIT', 'p.73, eq 3.2, SI unit of pressure'),
    ('Pressure', 'Gas pressure', 'prerequisite', 'SOURCE_EXPLICIT', 'p.75-76, pressure exerted by colliding gas particles'),
    ('Pressure', 'Absolute pressure', 'prerequisite', 'SOURCE_EXPLICIT', 'p.76-77, actual pressure relative to vacuum'),
    ('Absolute pressure', 'Gauge pressure', 'prerequisite', 'SOURCE_EXPLICIT', 'p.77, eq 3.4, P_gauge = P_abs - P_atm'),
    ('Atmospheric pressure', 'Gauge pressure', 'prerequisite', 'SOURCE_EXPLICIT', 'p.77, eq 3.4, P_gauge = P_abs - P_atm'),
    ('Absolute pressure', 'Ideal gas equation', 'prerequisite', 'SOURCE_EXPLICIT', 'p.80-81, eq 3.6, P = rho R_specific T uses absolute pressure'),
    ('Density', 'Ideal gas equation', 'prerequisite', 'SOURCE_EXPLICIT', 'p.80-81, eq 3.6, relates density and gas pressure'),
    -- Section 3.2: Pressure in fluids at rest
    ('Fluid statics', 'Pascal''s principle', 'prerequisite', 'SOURCE_EXPLICIT', 'p.83, pressure change transmitted in static fluid'),
    ('Pressure', 'Pascal''s principle', 'prerequisite', 'SOURCE_EXPLICIT', 'p.83, change in applied pressure transmitted undiminished'),
    ('Pascal''s principle', 'Hydraulic press', 'prerequisite', 'SOURCE_EXPLICIT', 'p.85, eq 3.7-3.8, hydraulic press applies Pascal''s principle'),
    ('Density', 'Hydrostatic pressure', 'prerequisite', 'SOURCE_EXPLICIT', 'p.88, eq 3.9, P = P_0 + rho g h'),
    ('Atmospheric pressure', 'Hydrostatic pressure', 'prerequisite', 'SOURCE_EXPLICIT', 'p.88, eq 3.9, P_0 is surface atmospheric pressure'),
    ('Hydrostatic pressure', 'Barometer', 'prerequisite', 'SOURCE_EXPLICIT', 'p.93, eq 3.10, P_atm = rho g h'),
    ('Atmospheric pressure', 'Barometer', 'prerequisite', 'SOURCE_EXPLICIT', 'p.93, barometer measures atmospheric pressure'),
    ('Hydrostatic pressure', 'Manometer', 'prerequisite', 'SOURCE_EXPLICIT', 'p.94-95, P_gas = P_atm +/- rho g h'),
    ('Gauge pressure', 'Manometer', 'prerequisite', 'SOURCE_SUPPORTED', 'p.95-96, open-end manometer measures pressure difference relative to P_atm'),
    -- Section 3.3: Archimedes' principle
    ('Hydrostatic pressure', 'Buoyant force', 'prerequisite', 'SOURCE_EXPLICIT', 'p.97-98, pressure difference top vs bottom creates upward force'),
    ('Buoyant force', 'Archimedes'' principle', 'prerequisite', 'SOURCE_EXPLICIT', 'p.97-98, eq 3.11-3.13, F_B = W_disp'),
    ('Density', 'Archimedes'' principle', 'prerequisite', 'SOURCE_EXPLICIT', 'p.98, eq 3.12, F_B = rho_fluid g V_disp'),
    ('Archimedes'' principle', 'Floating object', 'prerequisite', 'SOURCE_EXPLICIT', 'p.99, eq 3.14, F_B = F_g gives V_disp / V_obj = rho_obj / rho_fluid'),
    -- Section 3.4: Fluid flow
    ('Fluid', 'Steady (laminar) flow', 'prerequisite', 'SOURCE_EXPLICIT', 'p.103, smooth non-crossing fluid motion'),
    ('Steady (laminar) flow', 'Turbulent flow', 'continuation', 'SOURCE_EXPLICIT', 'p.103, transition above critical speed to irregular flow'),
    ('Steady (laminar) flow', 'Streamline', 'prerequisite', 'SOURCE_EXPLICIT', 'p.104, path taken by fluid particle in steady flow'),
    ('Flow rate', 'Equation of continuity', 'prerequisite', 'SOURCE_EXPLICIT', 'p.104-105, eq 3.15-3.16, Q_1 = Q_2 gives A_1 v_1 = A_2 v_2'),
    ('Steady (laminar) flow', 'Bernoulli''s principle', 'prerequisite', 'SOURCE_SUPPORTED', 'p.106, higher flow speed corresponds to lower fluid pressure'),
    ('Pressure', 'Bernoulli''s principle', 'prerequisite', 'SOURCE_EXPLICIT', 'p.106, pressure decreases as fluid speed increases'),
    -- Section 3.5: Safety and high pressure
    ('Pressure', 'High-pressure system', 'prerequisite', 'SOURCE_EXPLICIT', 'p.107, systems operating far above 1 atm'),
    ('High-pressure system', 'Pascalization', 'prerequisite', 'SOURCE_EXPLICIT', 'p.108, food preservation using high pressure'),
    ('High-pressure system', 'Pressure vessel', 'prerequisite', 'SOURCE_EXPLICIT', 'p.108-109, component containing fluids under high pressure'),
    ('High-pressure system', 'Compressor (pump)', 'prerequisite', 'SOURCE_EXPLICIT', 'p.108, device increasing gas pressure by reducing volume');

INSERT INTO concept_relationships (from_concept_id, to_concept_id, relationship_type, evidence_tier, notes)
SELECT f.id, t.id, r.rtype::relationship_type, r.tier::evidence_tier, r.notes
FROM _g12_u3_rel r
JOIN canonical_concepts f ON f.name = r.prereq
JOIN canonical_concepts t ON t.name = r.dependent
ON CONFLICT (from_concept_id, to_concept_id, relationship_type) DO NOTHING;

DO $$
DECLARE expected int; actual int;
BEGIN
    SELECT count(*) INTO expected FROM _g12_u3_rel;
    SELECT count(*) INTO actual
    FROM _g12_u3_rel r
    JOIN canonical_concepts f ON f.name = r.prereq
    JOIN canonical_concepts t ON t.name = r.dependent
    JOIN concept_relationships cr ON cr.from_concept_id = f.id
        AND cr.to_concept_id = t.id
        AND cr.relationship_type = r.rtype::relationship_type;
    IF actual <> expected THEN
        RAISE EXCEPTION 'G12 Unit 3 seed 074: expected % edges, found % (apply seeds 072-073 first)', expected, actual;
    END IF;
END $$;

COMMIT;
