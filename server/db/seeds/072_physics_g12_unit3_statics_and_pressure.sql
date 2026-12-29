-- Seed: Physics Grade 12, Unit 3 "Fluid Mechanics" (Part 1)
-- Sections 3.1-3.2 (pages 69-96).
-- Reuses existing canonical_concepts:
--   'Shear stress', 'Density', 'Specific gravity'.
-- No people as concepts (Pascal, Torricelli omitted).
-- Textbook errors noted in docs/review-g12.md.

BEGIN;

-- 1. Unit 3 row.
INSERT INTO textbook_units (subject_id, grade_id, unit_number, title)
SELECT
    (SELECT id FROM subjects WHERE name = 'Physics'),
    (SELECT id FROM grades WHERE number = 12),
    3,
    'Fluid Mechanics'
ON CONFLICT (subject_id, grade_id, unit_number) DO NOTHING;

UPDATE textbook_units
SET title = 'Fluid Mechanics'
WHERE subject_id = (SELECT id FROM subjects WHERE name = 'Physics')
  AND grade_id = (SELECT id FROM grades WHERE number = 12)
  AND unit_number = 3;

-- 2. All 5 subsections of Unit 3.
INSERT INTO subsections (unit_id, title, page_number, body_read)
SELECT
    (SELECT id FROM textbook_units
     WHERE subject_id = (SELECT id FROM subjects WHERE name = 'Physics')
       AND grade_id = (SELECT id FROM grades WHERE number = 12)
       AND unit_number = 3),
    v.title, v.page_number, true
FROM (VALUES
    ('Fluid Statics', 69),
    ('Pressure in fluids at rest', 82),
    ('Archimedes'' principle', 96),
    ('Fluid flow', 103),
    ('Safety and high pressure', 107)
) AS v(title, page_number)
ON CONFLICT (unit_id, title) DO NOTHING;

-- 3. Canonical concepts (reused skipped via ON CONFLICT DO NOTHING).
INSERT INTO canonical_concepts (name, description)
VALUES
    ('Fluid', 'A substance (liquid or gas) that lacks rigidity against shear deformation and flows under the action of a shearing force.'),
    ('Fluid mechanics', 'The study of fluid behavior at rest (fluid statics) and in motion (fluid dynamics).'),
    ('Fluid statics', 'The study of fluids at rest, where there is no relative motion between adjacent fluid layers and shear stress is zero so the only stress is normal stress (pressure).'),
    ('Normal stress', 'The normal (perpendicular) component of a force acting on a surface per unit area, F_n / Delta A; in a fluid at rest this is pressure.'),
    ('Shear stress', 'The tangential component of a force acting on a surface per unit area, F_t / Delta A; zero for a fluid at rest.'),
    ('Pressure', 'A scalar quantity defined as the normal force exerted per unit contact area: P = F / A. SI unit: N/m^2 (pascal, Pa).'),
    ('Pascal (unit)', 'The SI unit of pressure, equal to one newton per square meter (1 Pa = 1 N/m^2); standard atmospheric pressure is 1 atm = 101.3 kPa = 760 mmHg = 760 torr = 14.7 psi.'),
    ('Gas pressure', 'Force per unit area exerted on container walls by continual random collisions of gas particles.'),
    ('Absolute pressure', 'The actual pressure at a given point measured relative to absolute vacuum (zero pressure): P_abs = P_atm + P_gauge.'),
    ('Gauge pressure', 'Pressure measured relative to local atmospheric pressure: P_gauge = P_abs - P_atm.'),
    ('Atmospheric pressure', 'Pressure exerted by the weight of the overlying column of Earth''s atmosphere per unit area; decreases with altitude and equals about 101.3 kPa at sea level.'),
    ('Density', 'The mass per unit volume of a substance: rho = m / V. SI unit: kg/m^3.'),
    ('Specific gravity', 'Relative density; the dimensionless ratio of the density of a substance to the density of a standard substance (usually water at 4 deg C, 1000 kg/m^3): SG = rho / rho_H2O.'),
    ('Ideal gas equation', 'Equation of state relating gas pressure, density (or volume), and absolute temperature: PV = nRT = m R_specific T, or P = rho R_specific T, where R = 8.314 J/(mol*K).'),
    ('Pascal''s principle', 'A change in pressure applied to an enclosed static fluid is transmitted undiminished to every point of the fluid and to the walls of the container.'),
    ('Hydraulic press', 'A force-multiplying device based on Pascal''s principle using connected pistons of areas A_1 and A_2: F_2 = (A_2 / A_1) F_1, while work input equals work output (neglecting friction).'),
    ('Hydrostatic pressure', 'Pressure in a static incompressible fluid increases with depth h below the surface according to P = P_0 + rho g h, independent of container shape or size.'),
    ('Barometer', 'Instrument that measures atmospheric pressure by balancing it against a column of liquid (typically mercury): P_atm = rho g h.'),
    ('Manometer', 'U-tube instrument used to measure trapped gas pressure relative to vacuum (closed-end, P_gas = rho g h) or relative to atmospheric pressure (open-end, P_gas = P_atm +/- rho g h).')
ON CONFLICT (name) DO NOTHING;

-- 4. Links.
CREATE TEMP TABLE _g12_u3a_links (concept_name text, subsection_title text) ON COMMIT DROP;

INSERT INTO _g12_u3a_links (concept_name, subsection_title) VALUES
    ('Fluid', 'Fluid Statics'),
    ('Fluid mechanics', 'Fluid Statics'),
    ('Fluid statics', 'Fluid Statics'),
    ('Normal stress', 'Fluid Statics'),
    ('Shear stress', 'Fluid Statics'),
    ('Pressure', 'Fluid Statics'),
    ('Pascal (unit)', 'Fluid Statics'),
    ('Gas pressure', 'Fluid Statics'),
    ('Absolute pressure', 'Fluid Statics'),
    ('Gauge pressure', 'Fluid Statics'),
    ('Atmospheric pressure', 'Fluid Statics'),
    ('Density', 'Fluid Statics'),
    ('Specific gravity', 'Fluid Statics'),
    ('Ideal gas equation', 'Fluid Statics'),
    ('Pascal''s principle', 'Pressure in fluids at rest'),
    ('Hydraulic press', 'Pressure in fluids at rest'),
    ('Hydrostatic pressure', 'Pressure in fluids at rest'),
    ('Barometer', 'Pressure in fluids at rest'),
    ('Manometer', 'Pressure in fluids at rest');

INSERT INTO concept_occurrences (canonical_concept_id, subsection_id)
SELECT cc.id, s.id
FROM _g12_u3a_links l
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
    SELECT count(*) INTO expected FROM _g12_u3a_links;
    SELECT count(*) INTO actual
    FROM _g12_u3a_links l
    JOIN canonical_concepts cc ON cc.name = l.concept_name
    JOIN subsections s ON s.title = l.subsection_title
    JOIN textbook_units tu ON tu.id = s.unit_id
    JOIN subjects subj ON subj.id = tu.subject_id
    JOIN grades g ON g.id = tu.grade_id
    JOIN concept_occurrences co ON co.canonical_concept_id = cc.id AND co.subsection_id = s.id
    WHERE subj.name = 'Physics' AND g.number = 12 AND tu.unit_number = 3;
    IF actual <> expected THEN
        RAISE EXCEPTION 'G12 Unit 3 seed 072: expected % links, found %', expected, actual;
    END IF;
END $$;

COMMIT;
