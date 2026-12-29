-- Seed: Physics Grade 12, Unit 3 "Fluid Mechanics" (Part 2)
-- Sections 3.3-3.5 (pages 96-116).
-- Requires seed 072 applied (creates Unit 3 and subsections).
-- No people as concepts (Archimedes, Bernoulli omitted).

BEGIN;

INSERT INTO canonical_concepts (name, description)
VALUES
    ('Buoyant force', 'The net upward force (upthrust) exerted by a fluid on an immersed object due to the increase of fluid pressure with depth: F_B = rho_fluid g V_disp.'),
    ('Archimedes'' principle', 'The buoyant force acting on an object immersed in a fluid equals the weight of the fluid displaced by the object: F_B = W_fluid = M_disp g.'),
    ('Floating object', 'An object of density less than the fluid density resting partially submerged in equilibrium where buoyant force equals weight, so V_disp / V_obj = rho_obj / rho_fluid.'),
    ('Steady (laminar) flow', 'Fluid flow in which particles follow smooth, non-crossing paths (streamlines) and every particle reaching a given point has the same velocity.'),
    ('Turbulent flow', 'Irregular fluid flow above a critical speed characterized by crossing layers, swirling regions, and random zigzag particle motion.'),
    ('Viscosity', 'Internal friction between adjacent layers of a moving fluid that converts part of the fluid''s kinetic energy into internal energy.'),
    ('Streamline', 'The smooth path followed by a fluid particle during steady flow; particle velocity is always tangent to the streamline at each point.'),
    ('Flow rate', 'Volume of fluid passing through a cross-section per unit time: Q = V / t = A v. SI unit: m^3/s.'),
    ('Equation of continuity', 'For an incompressible fluid flowing through a rigid pipe, volume flow rate is constant at all cross-sections: Q_1 = Q_2, or A_1 v_1 = A_2 v_2.'),
    ('Bernoulli''s principle', 'In steady fluid flow, as a fluid''s speed increases, the pressure it exerts on a surface decreases.'),
    ('High-pressure system', 'Industrial, scientific, or domestic equipment operating far above atmospheric pressure (commonly above 50 atm), such as compressors, pressure vessels, gas cylinders, and pressure washers.'),
    ('Pascalization', 'Application of high pressure to biological or food products to suppress microorganism activity and extend shelf life.'),
    ('Pressure vessel', 'A housing designed and constructed to safely contain fluids under pressure, including attached valves, discs, and gauges.'),
    ('Compressor (pump)', 'Mechanical device that increases the pressure of a gas by reducing its volume (or raises fluid pressure and transports it through pipes).')
ON CONFLICT (name) DO NOTHING;

CREATE TEMP TABLE _g12_u3b_links (concept_name text, subsection_title text) ON COMMIT DROP;

INSERT INTO _g12_u3b_links (concept_name, subsection_title) VALUES
    ('Buoyant force', 'Archimedes'' principle'),
    ('Archimedes'' principle', 'Archimedes'' principle'),
    ('Floating object', 'Archimedes'' principle'),
    ('Steady (laminar) flow', 'Fluid flow'),
    ('Turbulent flow', 'Fluid flow'),
    ('Viscosity', 'Fluid flow'),
    ('Streamline', 'Fluid flow'),
    ('Flow rate', 'Fluid flow'),
    ('Equation of continuity', 'Fluid flow'),
    ('Bernoulli''s principle', 'Fluid flow'),
    ('High-pressure system', 'Safety and high pressure'),
    ('Pascalization', 'Safety and high pressure'),
    ('Pressure vessel', 'Safety and high pressure'),
    ('Compressor (pump)', 'Safety and high pressure');

INSERT INTO concept_occurrences (canonical_concept_id, subsection_id)
SELECT cc.id, s.id
FROM _g12_u3b_links l
JOIN canonical_concepts cc ON cc.name = l.concept_name
JOIN subsections s ON s.title = l.subsection_title
JOIN textbook_units tu ON tu.id = s.unit_id
JOIN subjects subj ON subj.id = tu.subject_id
JOIN grades g ON g.id = tu.grade_id
WHERE subj.name = 'Physics' AND g.number = 12 AND tu.unit_number = 3
ON CONFLICT (canonical_concept_id, subsection_id) DO NOTHING;

DO $$
DECLARE expected int; actual int;
BEGIN
    SELECT count(*) INTO expected FROM _g12_u3b_links;
    SELECT count(*) INTO actual
    FROM _g12_u3b_links l
    JOIN canonical_concepts cc ON cc.name = l.concept_name
    JOIN subsections s ON s.title = l.subsection_title
    JOIN textbook_units tu ON tu.id = s.unit_id
    JOIN subjects subj ON subj.id = tu.subject_id
    JOIN grades g ON g.id = tu.grade_id
    JOIN concept_occurrences co ON co.canonical_concept_id = cc.id AND co.subsection_id = s.id
    WHERE subj.name = 'Physics' AND g.number = 12 AND tu.unit_number = 3;
    IF actual <> expected THEN
        RAISE EXCEPTION 'G12 Unit 3 seed 073: expected % links, found %', expected, actual;
    END IF;
END $$;

COMMIT;
