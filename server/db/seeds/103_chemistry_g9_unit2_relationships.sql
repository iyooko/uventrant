-- Seed: prerequisite graph edges for Chemistry Grade 9, Unit 2 "Measurements and Scientific Methods".
-- Convention: from_concept = the prerequisite, to_concept = the dependent concept.
-- Tiers follow migration 002: SOURCE_EXPLICIT / SOURCE_SUPPORTED / PEDAGOGICAL_INFERENCE / UNRESOLVED.
-- Requires seed 102 applied. Idempotent.
-- Checked against live DB: no duplicate pairs, no same-pair-different-type, no self-loops.
-- ('Mass','Density') already exists from Physics G9 Unit 2, so it is NOT re-added here.
-- Safety: aborts (and rolls back) if any edge fails to resolve.

BEGIN;

CREATE TEMP TABLE _chem_g9_u2_rel (prereq text, dependent text, rtype text, tier text, notes text) ON COMMIT DROP;

INSERT INTO _chem_g9_u2_rel (prereq, dependent, rtype, tier, notes) VALUES
    ('Standard units', 'Measurement', 'prerequisite', 'SOURCE_EXPLICIT', 'p.19, measurement is the comparison of a physical quantity with a unit of measurement, a fixed standard of measurement'),
    ('Physical quantity', 'Measurement', 'prerequisite', 'SOURCE_EXPLICIT', 'p.19, measurement compares the physical quantity to be measured with a unit of measurement'),
    ('Measurement', 'Uncertainty (measurement)', 'prerequisite', 'SOURCE_EXPLICIT', 'p.27, whenever you measure something, there is always some uncertainty'),
    ('Uncertainty (measurement)', 'Systematic error', 'prerequisite', 'SOURCE_EXPLICIT', 'p.27, two categories of uncertainty: systematic (consistently too large or too small) and random'),
    ('Uncertainty (measurement)', 'Random error', 'prerequisite', 'SOURCE_EXPLICIT', 'p.27, two categories of uncertainty: systematic and random (variations without a predictable pattern)'),
    ('Calibration', 'Systematic error', 'prerequisite', 'SOURCE_SUPPORTED', 'p.27, miscalibrated balances listed among the causes of systematic uncertainty'),
    ('Uncertainty (measurement)', 'Significant figures', 'prerequisite', 'SOURCE_EXPLICIT', 'p.28, the margin of error in a measurement is indicated by the number of significant figures; the last digit is uncertain'),
    ('Measured number', 'Significant figures', 'prerequisite', 'SOURCE_EXPLICIT', 'p.28, significant figures are the meaningful digits in a measured or calculated quantity'),
    ('Uncertainty (measurement)', 'Precision', 'prerequisite', 'SOURCE_EXPLICIT', 'p.31, repeated measurements vary because each is subject to experimental error; precision is the closeness of the set of values'),
    ('Measurement', 'Accuracy', 'prerequisite', 'SOURCE_EXPLICIT', 'p.31, accuracy is the closeness of a single measurement to its true value'),
    ('Accuracy', 'Percent error', 'prerequisite', 'SOURCE_EXPLICIT', 'p.43, relative error is a measure of accuracy; percent error formula given on p.49-50'),
    ('Exact number', 'Significant figures', 'prerequisite', 'SOURCE_EXPLICIT', 'p.34, exact numbers from definitions or counting have an infinite number of significant figures'),
    ('Significant figures', 'Scientific notation', 'prerequisite', 'SOURCE_EXPLICIT', 'p.33, scientific notation is used to avoid ambiguity in the significant figures of trailing zeros'),
    ('Measurement', 'International System of Units (SI)', 'prerequisite', 'SOURCE_SUPPORTED', 'p.21, the SI is the revised metric system scientists adopted to record measurements'),
    ('Fundamental physical quantities', 'International System of Units (SI)', 'prerequisite', 'SOURCE_SUPPORTED', 'p.21, Table 2.1 defines the seven SI base units for the base quantities'),
    ('International System of Units (SI)', 'Derived physical quantities', 'prerequisite', 'SOURCE_EXPLICIT', 'p.24, all other SI units are derived from base units using equations that define other physical quantities'),
    ('International System of Units (SI)', 'Prefix', 'prerequisite', 'SOURCE_EXPLICIT', 'p.26, SI units are modified in decimal fashion by a series of prefixes'),
    ('International System of Units (SI)', 'Unit conversion', 'prerequisite', 'SOURCE_SUPPORTED', 'p.26, factor label method used for solving problems and making conversion of SI units'),
    ('Volume', 'Density', 'prerequisite', 'SOURCE_EXPLICIT', 'p.25, density is the mass per unit volume (d = m/V)'),
    ('Property of a substance', 'Density', 'prerequisite', 'SOURCE_EXPLICIT', 'p.25, density is an important characteristic property of a material'),
    ('Temperature', 'Celsius scale', 'prerequisite', 'SOURCE_SUPPORTED', 'p.22, temperature is expressed on the Celsius, Kelvin, and Fahrenheit scales'),
    ('Celsius scale', 'Kelvin scale', 'prerequisite', 'SOURCE_EXPLICIT', 'p.22, K = Celsius + 273.15; every kelvin temperature is 273.15 units above the corresponding Celsius temperature'),
    ('Celsius scale', 'Fahrenheit scale', 'prerequisite', 'SOURCE_EXPLICIT', 'p.22-23, 180 Fahrenheit degrees cover the same interval as 100 Celsius degrees; conversion requires subtracting 32 to reach the Celsius zero point'),
    ('Hypothesis', 'Scientific theory', 'prerequisite', 'SOURCE_EXPLICIT', 'p.38, a hypothesis tested repeatedly without discrepancies is accepted as a theory'),
    ('Hypothesis', 'Scientific method', 'prerequisite', 'SOURCE_EXPLICIT', 'p.38, data collection and hypothesis (step ii) and testing the hypothesis (step iii) are steps of the scientific method');

INSERT INTO concept_relationships (from_concept_id, to_concept_id, relationship_type, evidence_tier, notes)
SELECT f.id, t.id, r.rtype::relationship_type, r.tier::evidence_tier, r.notes
FROM _chem_g9_u2_rel r
JOIN canonical_concepts f ON f.name = r.prereq
JOIN canonical_concepts t ON t.name = r.dependent
ON CONFLICT (from_concept_id, to_concept_id, relationship_type) DO NOTHING;

DO $$
DECLARE expected int; actual int;
BEGIN
    SELECT count(*) INTO expected FROM _chem_g9_u2_rel;
    SELECT count(*) INTO actual
    FROM _chem_g9_u2_rel r
    JOIN canonical_concepts f ON f.name = r.prereq
    JOIN canonical_concepts t ON t.name = r.dependent
    JOIN concept_relationships cr ON cr.from_concept_id = f.id
        AND cr.to_concept_id = t.id
        AND cr.relationship_type = r.rtype::relationship_type;
    IF actual <> expected THEN
        RAISE EXCEPTION 'Chemistry G9 Unit 2 seed 103: expected % edges, found % (apply seed 102 first)', expected, actual;
    END IF;
END $$;

COMMIT;
