-- Seed: Physics Grade 11, Unit 5 "Heat Conduction and Calorimetry" (Part 1: Sections 5.1-5.4, pp. 176-195).
-- Requires seed 045 (creates Physics/Grade 11).
-- Concepts are verbatim/near-verbatim textbook definitions.
-- Idempotent script. Follows the pattern of seeds 024/026/027/029.
-- Safety: aborts (and rolls back) if any link fails to resolve.

BEGIN;

-- 1. Unit 5 row.
INSERT INTO textbook_units (subject_id, grade_id, unit_number, title)
SELECT
    (SELECT id FROM subjects WHERE name = 'Physics'),
    (SELECT id FROM grades WHERE number = 11),
    5,
    'Heat Conduction and Calorimetry'
ON CONFLICT (subject_id, grade_id, unit_number) DO NOTHING;

UPDATE textbook_units
SET title = 'Heat Conduction and Calorimetry'
WHERE subject_id = (SELECT id FROM subjects WHERE name = 'Physics')
  AND grade_id = (SELECT id FROM grades WHERE number = 11)
  AND unit_number = 5;

-- 2. Subsections (all 6 exact headings without numbers, first printed page).
INSERT INTO subsections (unit_id, title, page_number, body_read)
SELECT
    (SELECT id FROM textbook_units
     WHERE subject_id = (SELECT id FROM subjects WHERE name = 'Physics')
       AND grade_id = (SELECT id FROM grades WHERE number = 11)
       AND unit_number = 5),
    v.title, v.page_number, true
FROM (VALUES
    ('The Concept of Heat', 176),
    ('Heat transfer mechanisms', 179),
    ('Heat Capacity and Specific Heat Capacity', 183),
    ('Thermal expansion', 186),
    ('Change of phase', 196),
    ('Calorimetry', 203)
) AS v(title, page_number)
ON CONFLICT (unit_id, title) DO NOTHING;

-- 3. Canonical concepts.
INSERT INTO canonical_concepts (name, description)
VALUES
    ('Temperature', 'A fundamental physical quantity related to the average kinetic energy of the particles of a substance.'),
    ('Heat', 'Energy in transit spontaneously from a hotter region/body to a cooler one as a result of a difference in temperature. SI unit: joule (J). Process variable, not stored in a body.'),
    ('Thermal equilibrium', 'The state reached when two objects in thermal contact have equal temperatures, so no net heat transfer occurs between them.'),
    ('Internal energy', 'The sum of internal kinetic energy due to molecular motion (translational, rotational, vibrational) and internal potential energy due to molecular attractive forces.'),
    ('Thermodynamic work', 'The quantity of mechanical energy transferred from one system to another (e.g., by an expanding gas moving a piston).'),
    ('Conduction (heat transfer)', 'The process by which heat energy is transmitted through collisions between neighboring atoms or molecules, with no net drift of molecules.'),
    ('Thermal conductor', 'A material, such as a metal, that conducts heat very well.'),
    ('Thermal insulator', 'A poor conductor of heat (such as wood, rock wool, fiberglass, or aerogel) that slows down heat transfer considerably.'),
    ('Convection', 'The transfer of heat from one place to another due to the movement (currents) of a heated fluid (liquid or gas).'),
    ('Radiation (heat transfer)', 'Heat transfer occurring via electromagnetic waves (radiant energy); unlike conduction and convection, it does not require a medium for transmission.'),
    ('Heat capacity', 'The amount of heat required to change the temperature of a given object by 1 degree C or 1 K: C = Q / delta T. SI unit: J/K (equals J/deg C).'),
    ('Specific heat capacity', 'The amount of heat absorbed or released by 1 kg of a substance to change its temperature by 1 degree C (or 1 K): c = C / m = Q / (m delta T). SI unit: J/(kg K).'),
    ('Thermal expansion', 'The change in size (length, area, or volume) of matter in response to a change in its temperature.'),
    ('Linear expansion', 'The change in length along one dimension of a solid due to a temperature change: delta L = alpha * L0 * delta T.'),
    ('Coefficient of linear expansion', 'A material property (alpha) measuring fractional length change per unit temperature change: unit deg C^-1 or K^-1.'),
    ('Area expansion', 'The change in surface area of a solid plate due to a temperature change: delta A = beta * A0 * delta T, where beta = 2 * alpha.'),
    ('Volume expansion', 'The three-dimensional change in volume of matter due to a temperature change: delta V = gamma * V0 * delta T, where gamma = 3 * alpha for solids.'),
    ('Anomalous expansion of water', 'The peculiarity of water that its volume decreases (density increases) as its temperature rises from 0 to 4 degrees C, reaching maximum density at 4 degrees C.'),
    ('Real and apparent expansion coefficients', 'For a liquid heated in a container, the observed (apparent) cubic expansion coefficient differs from the real value due to container expansion: gamma_r = gamma_a + gamma_c.'),
    ('Bimetallic strip', 'Two metals with different coefficients of linear expansion bonded together so that heating causes the strip to bend toward the metal with the smaller alpha.'),
    ('Thermostat', 'A temperature-activated switch in an electric circuit, commonly using a bimetallic strip to turn current on and off according to temperature.')
ON CONFLICT (name) DO NOTHING;

-- 4. Links.
CREATE TEMP TABLE _g11_u5a_links (concept_name text, subsection_title text) ON COMMIT DROP;

INSERT INTO _g11_u5a_links (concept_name, subsection_title) VALUES
    ('Temperature', 'The Concept of Heat'),
    ('Heat', 'The Concept of Heat'),
    ('Thermal equilibrium', 'The Concept of Heat'),
    ('Internal energy', 'The Concept of Heat'),
    ('Thermodynamic work', 'The Concept of Heat'),
    ('Conduction (heat transfer)', 'Heat transfer mechanisms'),
    ('Thermal conductor', 'Heat transfer mechanisms'),
    ('Thermal insulator', 'Heat transfer mechanisms'),
    ('Convection', 'Heat transfer mechanisms'),
    ('Radiation (heat transfer)', 'Heat transfer mechanisms'),
    ('Heat capacity', 'Heat Capacity and Specific Heat Capacity'),
    ('Specific heat capacity', 'Heat Capacity and Specific Heat Capacity'),
    ('Thermal expansion', 'Thermal expansion'),
    ('Linear expansion', 'Thermal expansion'),
    ('Coefficient of linear expansion', 'Thermal expansion'),
    ('Area expansion', 'Thermal expansion'),
    ('Volume expansion', 'Thermal expansion'),
    ('Anomalous expansion of water', 'Thermal expansion'),
    ('Real and apparent expansion coefficients', 'Thermal expansion'),
    ('Bimetallic strip', 'Thermal expansion'),
    ('Thermostat', 'Thermal expansion');

INSERT INTO concept_occurrences (canonical_concept_id, subsection_id)
SELECT cc.id, s.id
FROM _g11_u5a_links l
JOIN canonical_concepts cc ON cc.name = l.concept_name
JOIN subsections s ON s.title = l.subsection_title
JOIN textbook_units tu ON tu.id = s.unit_id
JOIN subjects subj ON subj.id = tu.subject_id
JOIN grades g ON g.id = tu.grade_id
WHERE subj.name = 'Physics' AND g.number = 11 AND tu.unit_number = 5
ON CONFLICT (canonical_concept_id, subsection_id) DO NOTHING;

DO $$
DECLARE expected int; actual int;
BEGIN
    SELECT count(*) INTO expected FROM _g11_u5a_links;
    SELECT count(*) INTO actual
    FROM _g11_u5a_links l
    JOIN canonical_concepts cc ON cc.name = l.concept_name
    JOIN subsections s ON s.title = l.subsection_title
    JOIN textbook_units tu ON tu.id = s.unit_id
    JOIN subjects subj ON subj.id = tu.subject_id
    JOIN grades g ON g.id = tu.grade_id
    JOIN concept_occurrences co ON co.canonical_concept_id = cc.id AND co.subsection_id = s.id
    WHERE subj.name = 'Physics' AND g.number = 11 AND tu.unit_number = 5;
    IF actual <> expected THEN
        RAISE EXCEPTION 'G11 Unit 5 seed 056: expected % links, found % (check subsection titles / concept names)', expected, actual;
    END IF;
END $$;

COMMIT;
