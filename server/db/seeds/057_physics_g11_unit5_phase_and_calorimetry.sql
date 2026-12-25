-- Seed: Physics Grade 11, Unit 5 "Heat Conduction and Calorimetry" (Part 2: Sections 5.5-5.6, pp. 196-212).
-- Requires seed 056 (creates Unit 5 and subsections).
-- Concepts are verbatim/near-verbatim textbook definitions.
-- Idempotent script. Follows the pattern of seeds 024/026/027/029.
-- Safety: aborts (and rolls back) if any link fails to resolve.

BEGIN;

-- 1. Canonical concepts.
INSERT INTO canonical_concepts (name, description)
VALUES
    ('Phase (state of matter)', 'A specific state of matter—such as solid, liquid, or gas—determined by temperature and pressure.'),
    ('Phase change', 'Also called phase transition: the transition of matter from one phase to another (e.g., melting, evaporation) at constant temperature as heat changes molecular bonds/internal energy.'),
    ('Latent heat', 'The energy absorbed or released by a substance during a change in phase that occurs without changing its temperature: Q = mL. SI unit: J/kg.'),
    ('Latent heat of fusion', 'The amount of heat absorbed by 1 kg of a substance to change its state from solid to liquid without any change in temperature (L_f). Equal in magnitude to heat of solidification.'),
    ('Melting point', 'The specific temperature (at a given pressure) at which fusion (melting) takes place (0 degrees C for water at standard pressure).'),
    ('Latent heat of vaporization', 'The quantity of heat transferred to change 1 kg of a substance from liquid state to gaseous state keeping temperature constant (L_v).'),
    ('Boiling point', 'The temperature (at a given pressure) at which a liquid changes to vapor/gas (100 degrees C for water at standard atmospheric pressure; decreases with lower pressure).'),
    ('Phase diagram', 'A pressure-vs-temperature graph showing the physical states of a substance and the phase equilibrium curves (fusion, vaporization, sublimation).'),
    ('Triple point', 'The unique combination of temperature and pressure at which all three phases (solid, liquid, and gas) coexist in stable equilibrium (for water: 273.1600 K and 611.657 Pa).'),
    ('Sublimation', 'A phase change proceeding directly from the solid phase to the vapor (gas) phase without first passing through the liquid state.'),
    ('Critical point', 'The temperature and pressure on a phase diagram where liquid and gaseous phases merge into a single phase (for water: ~647 K and 22 MPa).'),
    ('Supercritical fluid', 'The merged single phase of a substance beyond its critical temperature, where it cannot be liquefied regardless of applied pressure.'),
    ('Calorimetry', 'The experimental measurement of the quantity of heat exchanged between substances, heat capacities, and heat changes during physical or chemical processes.'),
    ('Calorimeter', 'An insulated device used to measure specific heat capacity and specific latent heat of solids or liquids.'),
    ('Law of calorimetry (heat exchange)', 'For an isolated system, the heat energy lost by the hot body equals the heat energy gained by the cold body: Q_gained = Q_lost.')
ON CONFLICT (name) DO NOTHING;

-- 2. Links.
CREATE TEMP TABLE _g11_u5b_links (concept_name text, subsection_title text) ON COMMIT DROP;

INSERT INTO _g11_u5b_links (concept_name, subsection_title) VALUES
    ('Phase (state of matter)', 'Change of phase'),
    ('Phase change', 'Change of phase'),
    ('Latent heat', 'Change of phase'),
    ('Latent heat of fusion', 'Change of phase'),
    ('Melting point', 'Change of phase'),
    ('Latent heat of vaporization', 'Change of phase'),
    ('Boiling point', 'Change of phase'),
    ('Phase diagram', 'Change of phase'),
    ('Triple point', 'Change of phase'),
    ('Sublimation', 'Change of phase'),
    ('Critical point', 'Change of phase'),
    ('Supercritical fluid', 'Change of phase'),
    ('Calorimetry', 'Calorimetry'),
    ('Calorimeter', 'Calorimetry'),
    ('Law of calorimetry (heat exchange)', 'Calorimetry');

INSERT INTO concept_occurrences (canonical_concept_id, subsection_id)
SELECT cc.id, s.id
FROM _g11_u5b_links l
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
    SELECT count(*) INTO expected FROM _g11_u5b_links;
    SELECT count(*) INTO actual
    FROM _g11_u5b_links l
    JOIN canonical_concepts cc ON cc.name = l.concept_name
    JOIN subsections s ON s.title = l.subsection_title
    JOIN textbook_units tu ON tu.id = s.unit_id
    JOIN subjects subj ON subj.id = tu.subject_id
    JOIN grades g ON g.id = tu.grade_id
    JOIN concept_occurrences co ON co.canonical_concept_id = cc.id AND co.subsection_id = s.id
    WHERE subj.name = 'Physics' AND g.number = 11 AND tu.unit_number = 5;
    IF actual <> expected THEN
        RAISE EXCEPTION 'G11 Unit 5 seed 057: expected % links, found % (apply seed 056 first)', expected, actual;
    END IF;
END $$;

COMMIT;
