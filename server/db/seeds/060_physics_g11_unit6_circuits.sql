-- Seed: Physics Grade 11, Unit 6 "Electrostatics and Electric Circuit" (Part 2: Section 6.4, pp. 240-268).
-- Requires seed 059 (creates Unit 6 and subsections).
-- Reuses existing canonical_concepts: 'Electric current', 'Resistance', 'Ohm''s law',
-- 'Ohmic materials', 'Non-ohmic materials', 'Resistivity', 'Conductivity',
-- 'Series circuit', 'Parallel circuit', 'Equivalent resistance',
-- 'Ammeter', 'Voltmeter'.
-- Concepts are verbatim/near-verbatim textbook definitions.
-- Idempotent script. Follows the pattern of seeds 024/026/027/029.
-- Safety: aborts (and rolls back) if any link fails to resolve.

BEGIN;

-- 1. Canonical concepts (reused names are skipped via ON CONFLICT DO NOTHING).
INSERT INTO canonical_concepts (name, description)
VALUES
    ('Electric current', 'The rate of flow of charge through a cross-sectional area: I = delta q / delta t. SI unit: ampere (1 A = 1 C/s).'),
    ('Current density', 'The electric current per unit cross-sectional area: J = I / A = sigma * E = E / rho. Vector quantity with SI unit A/m^2.'),
    ('Drift velocity', 'The average velocity with which free electrons drift through a conductor under an applied electric field: I = n A v_d e, J = n v_d e.'),
    ('Resistance', 'A measure of the opposition to current flow in an electrical circuit: R = V / I. SI unit: ohm (1 ohm = 1 V/A).'),
    ('Ohm''s law', 'The current in a metal wire is directly proportional to the potential difference across its ends, provided physical conditions such as temperature remain constant: V = I R.'),
    ('Ohmic materials', 'Conductors (wires and resistors at constant temperature) that obey Ohm''s law, giving a straight-line I-V graph through the origin.'),
    ('Non-ohmic materials', 'Conductors such as filament lamps for which current is not directly proportional to potential difference because resistance changes with temperature.'),
    ('Resistivity', 'The reciprocal of conductivity (rho = 1 / sigma), with SI unit ohm-meter (ohm m).'),
    ('Conductivity', 'A measure of a conductor''s ability to conduct electricity (sigma = 1 / rho), with SI unit siemens per meter (S/m or ohm^-1 m^-1).'),
    ('Series circuit', 'Components connected end-to-end in a single path: same current throughout (I = I1 = I2 = ...), voltages add, R_eq = R1 + R2 + R3 + ...'),
    ('Parallel circuit', 'Components connected between the same set of electrically common points: same voltage across each branch, currents add, 1/R_eq = 1/R1 + 1/R2 + 1/R3 + ...'),
    ('Equivalent resistance', 'The single resistance that replaces a series, parallel, or combined network of resistors.'),
    ('Ammeter', 'A low-resistance device connected in series to measure electric current in a circuit.'),
    ('Voltmeter', 'A very high-resistance device connected in parallel to measure potential difference between two points in a circuit.'),
    ('Galvanometer', 'A sensitive instrument (commonly moving-coil) that measures small electric currents by deflecting a pointer in a constant magnetic field.'),
    ('Shunt resistance', 'A very low resistance connected in parallel with a galvanometer to convert it into an ammeter: R_sh = (I_g / (I - I_g)) R_g.'),
    ('Multiplier resistance', 'A very high resistance connected in series with a galvanometer to convert it into a voltmeter: R_M = (V / I_g) - R_g.'),
    ('Potential divider', 'Two or more resistors connected in series across a fixed voltage source so the source voltage divides among them: V1 = V * R1 / (R1 + R2).'),
    ('Potentiometer', 'A three-terminal variable resistor/voltage divider with a sliding contact along a uniform wire; used via a null method to measure or compare cell emfs and internal resistance.'),
    ('Wheatstone bridge', 'A four-resistor bridge circuit with a galvanometer between opposite junctions, used to precisely measure unknown resistance when balanced: R1/R2 = R3/R4.'),
    ('Lumen (luminous brightness)', 'The unit measuring the amount of light emitted by a bulb (brightness), distinct from wattage which measures electrical power consumption.'),
    ('Kirchhoff''s first rule (junction rule)', 'Based on conservation of charge: at any junction in a circuit, the total current entering equals the total current leaving.'),
    ('Kirchhoff''s second rule (loop rule)', 'Based on conservation of energy: for any complete loop of a circuit, the sum of the emfs equals the sum of the potential drops around the loop.')
ON CONFLICT (name) DO NOTHING;

-- 2. Links.
CREATE TEMP TABLE _g11_u6b_links (concept_name text, subsection_title text) ON COMMIT DROP;

INSERT INTO _g11_u6b_links (concept_name, subsection_title) VALUES
    ('Electric current', 'Electric Current, Resistance and ohm''s law'),
    ('Current density', 'Electric Current, Resistance and ohm''s law'),
    ('Drift velocity', 'Electric Current, Resistance and ohm''s law'),
    ('Resistance', 'Electric Current, Resistance and ohm''s law'),
    ('Ohm''s law', 'Electric Current, Resistance and ohm''s law'),
    ('Ohmic materials', 'Electric Current, Resistance and ohm''s law'),
    ('Non-ohmic materials', 'Electric Current, Resistance and ohm''s law'),
    ('Resistivity', 'Electric Current, Resistance and ohm''s law'),
    ('Conductivity', 'Electric Current, Resistance and ohm''s law'),
    ('Series circuit', 'Electric Current, Resistance and ohm''s law'),
    ('Parallel circuit', 'Electric Current, Resistance and ohm''s law'),
    ('Equivalent resistance', 'Electric Current, Resistance and ohm''s law'),
    ('Ammeter', 'Electric Current, Resistance and ohm''s law'),
    ('Voltmeter', 'Electric Current, Resistance and ohm''s law'),
    ('Galvanometer', 'Electric Current, Resistance and ohm''s law'),
    ('Shunt resistance', 'Electric Current, Resistance and ohm''s law'),
    ('Multiplier resistance', 'Electric Current, Resistance and ohm''s law'),
    ('Potential divider', 'Electric Current, Resistance and ohm''s law'),
    ('Potentiometer', 'Electric Current, Resistance and ohm''s law'),
    ('Wheatstone bridge', 'Electric Current, Resistance and ohm''s law'),
    ('Lumen (luminous brightness)', 'Electric Current, Resistance and ohm''s law'),
    ('Kirchhoff''s first rule (junction rule)', 'Electric Current, Resistance and ohm''s law'),
    ('Kirchhoff''s second rule (loop rule)', 'Electric Current, Resistance and ohm''s law');

INSERT INTO concept_occurrences (canonical_concept_id, subsection_id)
SELECT cc.id, s.id
FROM _g11_u6b_links l
JOIN canonical_concepts cc ON cc.name = l.concept_name
JOIN subsections s ON s.title = l.subsection_title
JOIN textbook_units tu ON tu.id = s.unit_id
JOIN subjects subj ON subj.id = tu.subject_id
JOIN grades g ON g.id = tu.grade_id
WHERE subj.name = 'Physics' AND g.number = 11 AND tu.unit_number = 6
ON CONFLICT (canonical_concept_id, subsection_id) DO NOTHING;

DO $$
DECLARE expected int; actual int;
BEGIN
    SELECT count(*) INTO expected FROM _g11_u6b_links;
    SELECT count(*) INTO actual
    FROM _g11_u6b_links l
    JOIN canonical_concepts cc ON cc.name = l.concept_name
    JOIN subsections s ON s.title = l.subsection_title
    JOIN textbook_units tu ON tu.id = s.unit_id
    JOIN subjects subj ON subj.id = tu.subject_id
    JOIN grades g ON g.id = tu.grade_id
    JOIN concept_occurrences co ON co.canonical_concept_id = cc.id AND co.subsection_id = s.id
    WHERE subj.name = 'Physics' AND g.number = 11 AND tu.unit_number = 6;
    IF actual <> expected THEN
        RAISE EXCEPTION 'G11 Unit 6 seed 060: expected % links, found % (apply seed 059 first)', expected, actual;
    END IF;
END $$;

COMMIT;
