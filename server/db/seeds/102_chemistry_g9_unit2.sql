-- Seed: Chemistry Grade 9, Unit 2 "Measurements and Scientific Methods"
-- Sections 2.1-2.2 with subsections 2.1.1-2.1.7 and 2.2.1-2.2.3 (printed pages 18-50).
-- Reuses existing Grade 9 (number = 9) and existing canonical_concepts:
--   Measurement, Physical quantity, Standard units, Fundamental physical quantities,
--   Derived physical quantities, Prefix, Unit conversion, Significant figures,
--   Scientific notation, Scientific method, Temperature, Heat, Mass, Length, Density,
--   Substance, Energy, Speed, Acceleration, Force, Ammeter, Meter (unit),
--   Kilogram (unit), Second (unit), Property of a substance.
-- Excludes people, institutions, history, and careers.
-- Safety: aborts (and rolls back) if any link fails to resolve.

BEGIN;

-- 1. Unit 2 row (subject and grade already exist).
INSERT INTO textbook_units (subject_id, grade_id, unit_number, title)
SELECT
    (SELECT id FROM subjects WHERE name = 'Chemistry'),
    (SELECT id FROM grades WHERE number = 9),
    2,
    'Measurements and Scientific Methods'
ON CONFLICT (subject_id, grade_id, unit_number) DO NOTHING;

UPDATE textbook_units
SET title = 'Measurements and Scientific Methods'
WHERE subject_id = (SELECT id FROM subjects WHERE name = 'Chemistry')
  AND grade_id = (SELECT id FROM grades WHERE number = 9)
  AND unit_number = 2;

-- 2. Subsections (textbook section headings without numbers, first printed page).
INSERT INTO subsections (unit_id, title, page_number, body_read)
SELECT
    (SELECT id FROM textbook_units
     WHERE subject_id = (SELECT id FROM subjects WHERE name = 'Chemistry')
       AND grade_id = (SELECT id FROM grades WHERE number = 9)
       AND unit_number = 2),
    v.title, v.page_number, true
FROM (VALUES
    ('Measurements and Units in Chemistry', 19),
    ('SI Units (The International System of Units)', 21),
    ('Derived Units', 24),
    ('Common Prefixes Used in SI Units', 26),
    ('Uncertainty in Measurements', 27),
    ('Precision and Accuracy', 31),
    ('Significant Figures', 32),
    ('Scientific Notation and Decimal Places', 35),
    ('Chemistry as Experimental Science', 36),
    ('The Scientific Method', 37),
    ('Some Experimental Skills in Chemistry', 38),
    ('Writing a Laboratory Report', 41)
) AS v(title, page_number)
ON CONFLICT (unit_id, title) DO NOTHING;

-- 3. Canonical concepts (reused names such as 'Measurement' are skipped via ON CONFLICT DO NOTHING).
INSERT INTO canonical_concepts (name, description)
VALUES
    ('International System of Units (SI)', 'The revised metric system proposed by the General Conference of Weights and Measures in 1960 as the international authority on units; it employs seven base units (meter, kilogram, second, ampere, kelvin, mole, candela) combined with prefixes to obtain units of various sizes, from which other units are derived.'),
    ('Ampere (unit)', 'The SI base unit of electric current (symbol A), listed among the seven SI base units.'),
    ('Kelvin (unit)', 'The SI base unit of temperature (symbol K, called kelvin, not degrees Kelvin); every kelvin temperature is 273.15 units above the corresponding Celsius temperature, and a temperature change has the same numerical value on the Celsius and Kelvin scales.'),
    ('Mole (unit)', 'The SI base unit of the amount of substance (symbol mol), listed among the seven SI base units.'),
    ('Candela (unit)', 'The SI base unit of luminous intensity (symbol cd), listed among the seven SI base units.'),
    ('Volume', 'The space a substance occupies, defined as length cubed with SI unit the cubic meter (m^3); in laboratory work volume is measured in cubic decimeters or cubic centimeters, where 1 L = 1 dm^3 and 1 mL = 1 cm^3.'),
    ('Celsius scale', 'A temperature scale on which the interval between the freezing point and the boiling point of water is 100 degrees; related to the Kelvin scale by K = degrees Celsius + 273.15.'),
    ('Kelvin scale', 'The SI temperature scale, whose degree is the same size as the Celsius degree but whose zero point is 273.15 units below the Celsius zero; temperatures are expressed simply as K (kelvins), not degrees Kelvin.'),
    ('Fahrenheit scale', 'A temperature scale on which the interval between the freezing and boiling points of water is 180 degrees, so one Fahrenheit degree is smaller than one Celsius degree (180 Fahrenheit degrees cover the same interval as 100 Celsius degrees); converting to Celsius requires subtracting 32 to reach the Celsius zero point.'),
    ('Uncertainty (measurement)', 'The margin of error inherent in every measurement, understood as an interval within which the result is found; it can be reported as the absolute uncertainty in the last digit or as percent uncertainty (absolute uncertainty divided by the measurement, times 100).'),
    ('Systematic error', 'An uncertainty that consistently causes the measured value to be too large or too small, caused for example by reaction time, inaccurate meter sticks, optical parallax, or miscalibrated balances; in principle it can be eliminated if it is known to exist.'),
    ('Random error', 'An uncertainty arising from variations in measurements that occur without a predictable pattern, originating from the estimated part of the measurement; it can be reduced but never eliminated.'),
    ('Percent error', 'The absolute value of the difference between the true value and the experimental value divided by the true value, multiplied by 100; also called relative error, it is a measure of the accuracy of a result.'),
    ('Accuracy', 'The closeness of a single measured value to its true value.'),
    ('Precision', 'The closeness of the set of values obtained from identical measurements of a quantity to one another, that is, the reproducibility of the results.'),
    ('Exact number', 'A number obtained from a definition (such as 1 ft = 12 in) or by counting objects, which can be considered to have an infinite number of significant figures.'),
    ('Measured number', 'A number obtained by measurement, which always involves some uncertainty; its significant figures indicate the exactness of the measurement, with the last digit uncertain.'),
    ('Calibration', 'The checking and adjustment of a measuring instrument or vessel against a standard, such as zeroing a balance before weighing or calibrating a pipet; miscalibrated instruments are a source of systematic uncertainty.'),
    ('Hypothesis', 'A tentative cause, effect, or relation formulated from observation and collected data, which must be tested by experiments; confidence in it increases or decreases according to the experimental results, and it cannot be proved or disproved by one experiment.'),
    ('Scientific theory', 'A hypothesis that has been tested repeatedly until there are no discrepancies in the data and results, and is therefore accepted beyond doubt.'),
    ('Intensive property', 'A property of a material that is independent of the quantity of material measured, such as density, which is the ratio of the mass of an object to its volume.'),
    ('Extensive property', 'A property of a material that depends on the quantity of material measured, such as mass or volume.'),
    ('Laboratory safety', 'The set of rules that keep work in the chemical laboratory safe, including responsible behavior, approved eye protection at all times, no unauthorized experiments, no eating or drinking, careful heating of liquids, pouring acids into water, never pipetting by mouth, and proper disposal of reagents.'),
    ('Laboratory equipment', 'The common apparatus of a chemistry laboratory, including the beaker, Erlenmeyer flask, Florence flask, graduated cylinder, funnel, evaporating dish, crucible and cover, wash bottle, test tube with holder and rack, burette, pipettes, watch glass, Bunsen burner, and supporting hardware such as ring stands and clamps.'),
    ('Laboratory report', 'The written communication of an experiment, consisting of a pre-laboratory report prepared before the experiment and a final report presenting data with correct units and significant figures, labeled computations, complete sentences, and clearly drawn graphs.'),
    ('Balance (measuring instrument)', 'A laboratory instrument that measures the mass of a substance, such as the top loading balance (typical uncertainty 0.05 g) or the analytical balance; it must be zeroed after cleaning the pan before each weighing.'),
    ('Thermometer', 'An instrument that measures temperature, commonly graduated in degrees Celsius (or Fahrenheit) in the laboratory.'),
    ('Burette', 'A long graduated tube fitted with a stopcock, designed to accurately deliver and measure the volume of liquid dispensed from it, readable to the hundredths place.'),
    ('Pipette', 'A calibrated tube used to transfer exact volumes of liquid; most volumetric pipettes are designed to deliver the specified volume (marked TD) and must be filled with a suction device, never by mouth.'),
    ('Graduated cylinder', 'A tall cylindrical vessel with scale divisions used to measure liquid volume, read at the lowest point of the meniscus and estimated to one digit beyond the smallest scale division.'),
    ('Volumetric flask', 'Laboratory glassware calibrated to hold a fixed volume, one of the devices used to measure volume in the chemistry laboratory.'),
    ('Beaker', 'A common cylindrical laboratory container with a spout, used for mixing, stirring, and heating chemicals; its volume markings are not a precise way to measure liquids.'),
    ('Erlenmeyer flask', 'A laboratory flask with a conical body and narrow neck, used to hold, mix, and weigh liquids, for example in determining the density of a salt solution.'),
    ('Bunsen burner', 'A gas burner used in the chemical laboratory as a heat source; flammable liquids must never be heated over its open flame.')
ON CONFLICT (name) DO NOTHING;

-- 4. Links.
CREATE TEMP TABLE _chem_g9_u2_links (concept_name text, subsection_title text) ON COMMIT DROP;

INSERT INTO _chem_g9_u2_links (concept_name, subsection_title) VALUES
    ('Measurement', 'Measurements and Units in Chemistry'),
    ('Physical quantity', 'Measurements and Units in Chemistry'),
    ('Standard units', 'Measurements and Units in Chemistry'),
    ('Length', 'Measurements and Units in Chemistry'),
    ('Mass', 'Measurements and Units in Chemistry'),
    ('Temperature', 'Measurements and Units in Chemistry'),
    ('Volume', 'Measurements and Units in Chemistry'),
    ('Unit conversion', 'Measurements and Units in Chemistry'),
    ('Thermometer', 'Measurements and Units in Chemistry'),
    ('Balance (measuring instrument)', 'Measurements and Units in Chemistry'),
    ('Burette', 'Measurements and Units in Chemistry'),
    ('Pipette', 'Measurements and Units in Chemistry'),
    ('Graduated cylinder', 'Measurements and Units in Chemistry'),
    ('Volumetric flask', 'Measurements and Units in Chemistry'),
    ('International System of Units (SI)', 'SI Units (The International System of Units)'),
    ('Fundamental physical quantities', 'SI Units (The International System of Units)'),
    ('Meter (unit)', 'SI Units (The International System of Units)'),
    ('Kilogram (unit)', 'SI Units (The International System of Units)'),
    ('Second (unit)', 'SI Units (The International System of Units)'),
    ('Ampere (unit)', 'SI Units (The International System of Units)'),
    ('Kelvin (unit)', 'SI Units (The International System of Units)'),
    ('Mole (unit)', 'SI Units (The International System of Units)'),
    ('Candela (unit)', 'SI Units (The International System of Units)'),
    ('Temperature', 'SI Units (The International System of Units)'),
    ('Heat', 'SI Units (The International System of Units)'),
    ('Celsius scale', 'SI Units (The International System of Units)'),
    ('Kelvin scale', 'SI Units (The International System of Units)'),
    ('Fahrenheit scale', 'SI Units (The International System of Units)'),
    ('Derived physical quantities', 'Derived Units'),
    ('International System of Units (SI)', 'Derived Units'),
    ('Volume', 'Derived Units'),
    ('Mass', 'Derived Units'),
    ('Density', 'Derived Units'),
    ('Substance', 'Derived Units'),
    ('Speed', 'Derived Units'),
    ('Acceleration', 'Derived Units'),
    ('Force', 'Derived Units'),
    ('Energy', 'Derived Units'),
    ('Prefix', 'Common Prefixes Used in SI Units'),
    ('International System of Units (SI)', 'Common Prefixes Used in SI Units'),
    ('Uncertainty (measurement)', 'Uncertainty in Measurements'),
    ('Systematic error', 'Uncertainty in Measurements'),
    ('Random error', 'Uncertainty in Measurements'),
    ('Calibration', 'Uncertainty in Measurements'),
    ('Significant figures', 'Uncertainty in Measurements'),
    ('Graduated cylinder', 'Uncertainty in Measurements'),
    ('Balance (measuring instrument)', 'Uncertainty in Measurements'),
    ('Ammeter', 'Uncertainty in Measurements'),
    ('Accuracy', 'Precision and Accuracy'),
    ('Precision', 'Precision and Accuracy'),
    ('Significant figures', 'Significant Figures'),
    ('Exact number', 'Significant Figures'),
    ('Measured number', 'Significant Figures'),
    ('Scientific notation', 'Significant Figures'),
    ('Scientific notation', 'Scientific Notation and Decimal Places'),
    ('Unit conversion', 'Scientific Notation and Decimal Places'),
    ('Scientific method', 'Chemistry as Experimental Science'),
    ('Scientific method', 'The Scientific Method'),
    ('Hypothesis', 'The Scientific Method'),
    ('Scientific theory', 'The Scientific Method'),
    ('Laboratory safety', 'Some Experimental Skills in Chemistry'),
    ('Laboratory equipment', 'Some Experimental Skills in Chemistry'),
    ('Beaker', 'Some Experimental Skills in Chemistry'),
    ('Erlenmeyer flask', 'Some Experimental Skills in Chemistry'),
    ('Bunsen burner', 'Some Experimental Skills in Chemistry'),
    ('Laboratory report', 'Writing a Laboratory Report'),
    ('Significant figures', 'Writing a Laboratory Report'),
    ('Density', 'Writing a Laboratory Report'),
    ('Mass', 'Writing a Laboratory Report'),
    ('Volume', 'Writing a Laboratory Report'),
    ('Accuracy', 'Writing a Laboratory Report'),
    ('Precision', 'Writing a Laboratory Report'),
    ('Percent error', 'Writing a Laboratory Report'),
    ('Calibration', 'Writing a Laboratory Report'),
    ('Intensive property', 'Writing a Laboratory Report'),
    ('Extensive property', 'Writing a Laboratory Report'),
    ('Balance (measuring instrument)', 'Writing a Laboratory Report'),
    ('Pipette', 'Writing a Laboratory Report'),
    ('Graduated cylinder', 'Writing a Laboratory Report'),
    ('Beaker', 'Writing a Laboratory Report'),
    ('Erlenmeyer flask', 'Writing a Laboratory Report');

INSERT INTO concept_occurrences (canonical_concept_id, subsection_id)
SELECT cc.id, s.id
FROM _chem_g9_u2_links l
JOIN canonical_concepts cc ON cc.name = l.concept_name
JOIN subsections s ON s.title = l.subsection_title
JOIN textbook_units tu ON tu.id = s.unit_id
JOIN subjects subj ON subj.id = tu.subject_id
JOIN grades g ON g.id = tu.grade_id
WHERE subj.name = 'Chemistry' AND g.number = 9 AND tu.unit_number = 2
ON CONFLICT (canonical_concept_id, subsection_id) DO NOTHING;

DO $$
DECLARE expected int; actual int;
BEGIN
    SELECT count(*) INTO expected FROM _chem_g9_u2_links;
    SELECT count(*) INTO actual
    FROM _chem_g9_u2_links l
    JOIN canonical_concepts cc ON cc.name = l.concept_name
    JOIN subsections s ON s.title = l.subsection_title
    JOIN textbook_units tu ON tu.id = s.unit_id
    JOIN subjects subj ON subj.id = tu.subject_id
    JOIN grades g ON g.id = tu.grade_id
    JOIN concept_occurrences co ON co.canonical_concept_id = cc.id AND co.subsection_id = s.id
    WHERE subj.name = 'Chemistry' AND g.number = 9 AND tu.unit_number = 2;
    IF actual <> expected THEN
        RAISE EXCEPTION 'Chemistry G9 Unit 2 seed 102: expected % links, found % (check subsection titles / concept names)', expected, actual;
    END IF;
END $$;

COMMIT;
