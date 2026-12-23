-- Seed: Physics Grade 10, Unit 4 "Static and Current Electricity" (part 2: circuits & safety)
-- Sections 4.7-4.12 (pages 107-143).
-- Concepts are verbatim/near-verbatim textbook definitions.
-- Requires seed 035 applied (for Unit 4 row). Idempotent.
-- Safety: aborts (and rolls back) if any link fails to resolve.

BEGIN;

-- 1. Subsections for 4.7-4.12 (exact headings without numbers, first printed page).
INSERT INTO subsections (unit_id, title, page_number, body_read)
SELECT
    (SELECT id FROM textbook_units
     WHERE subject_id = (SELECT id FROM subjects WHERE name = 'Physics')
       AND grade_id = (SELECT id FROM grades WHERE number = 10)
       AND unit_number = 4),
    v.title, v.page_number, true
FROM (VALUES
    ('Electric circuits', 107),
    ('Current, Voltage, and Ohm''s Law', 110),
    ('Combination of resistors in a circuit', 120),
    ('Voltmeter and ammeter connection in a circuit', 128),
    ('Electrical safety in general and local context', 132),
    ('Electric projects', 136)
) AS v(title, page_number)
ON CONFLICT (unit_id, title) DO NOTHING;

-- 2. Canonical concepts.
INSERT INTO canonical_concepts (name, description)
VALUES
    ('Electric circuit', 'A path through which electric charges can flow. A physical circuit consists of a source of potential difference/energy (such as a battery), connecting wires, a switch, and a load.'),
    ('Circuit diagram', 'A schematic diagram representing an electric circuit using standard symbols for its components.'),
    ('Load (electric circuit)', 'Any element or group of elements in a circuit (such as a bulb) that dissipates electrical energy.'),
    ('Closed circuit', 'An unbroken, complete electric circuit path that allows electric charge to flow.'),
    ('Open circuit', 'A broken or switched-off electric circuit path without a complete loop, so no charge flows and current is zero.'),
    ('Electric current', 'The rate of flow of electric charge through a cross-section of a conducting medium: I = delta Q / delta t. SI unit: ampere (A), where 1 A = 1 C/s.'),
    ('Conventional current', 'The standard current direction defined as the flow of positive charges from the positive terminal of the battery to the negative terminal.'),
    ('Electron current', 'The actual flow of negatively charged electrons from the negative terminal of the battery to the positive terminal.'),
    ('Electric potential difference', 'Also called voltage (V): the work done to move a unit charge from one point to another in an electric circuit: V = W / Q. SI unit: volt (V), where 1 V = 1 J/C.'),
    ('Resistance', 'A property of a conductor or component that opposes the flow of electric charge through it: R = V / I. SI unit: ohm (Omega), where 1 Omega = 1 V/A.'),
    ('Ohm''s law', 'The potential difference across the ends of a metallic conductor is directly proportional to the current through it at constant temperature: V = IR.'),
    ('Rheostat', 'A device used in an electric circuit to vary (increase or decrease) the resistance and thus control the current.'),
    ('Ohmic materials', 'Materials that obey Ohm''s law and have a constant resistance (linear current-voltage relationship) over a wide range of applied voltages; examples include copper, aluminum, and silver.'),
    ('Non-ohmic materials', 'Materials that do not obey Ohm''s law and have a nonlinear current-voltage relationship.'),
    ('Resistivity', 'A characteristic property of a material equal to the electrical resistance per unit length and cross-sectional area factor: R = rho L / A. SI unit: ohm meter (Omega m).'),
    ('Conductivity', 'The reciprocal of resistivity; high resistivity corresponds to low conductivity and vice versa.'),
    ('Series circuit', 'A circuit arrangement with two or more components providing a single path for current. Current is the same through every resistor, V = V1 + V2 + V3 + ..., and Req = R1 + R2 + R3 + ...'),
    ('Equivalent resistance', 'The single resistance that can replace a combination of resistors while keeping the total potential difference and current in the circuit unchanged.'),
    ('Parallel circuit', 'A circuit arrangement with two or more components connected across common junctions providing separate conducting paths for current. Voltage is the same across each branch, I = I1 + I2 + I3 + ..., and 1/Req = 1/R1 + 1/R2 + 1/R3 + ...'),
    ('Voltmeter', 'An instrument with high resistance used to measure potential difference (voltage) between two points, always connected in parallel with the component being measured.'),
    ('Ammeter', 'An instrument with low (nearly zero) resistance used to measure electric current in amperes, always connected in series in the circuit.'),
    ('Multimeter', 'A measuring instrument that can measure multiple electrical properties such as voltage, current, and resistance.'),
    ('Electric shock', 'Injury or sensation caused when an electric current enters and passes through the human body, depending on current magnitude, duration, and path through the body.'),
    ('Fuse', 'A protective device containing a thin metal wire or strip with a low melting point inserted into a circuit; it melts and breaks the circuit when excessive current flows during a short circuit or overload.'),
    ('Case ground', 'A third safety wire connected from the metal casing of an electrical appliance to ground, providing a low-resistance path so a fault trips a fuse or circuit breaker instead of shocking the user.'),
    ('Ground-fault interrupter (GFI)', 'Also called residual current device (RCD): a safety outlet that senses small leakage currents to ground (about 5 mA or greater) and shuts off the current in less than a millisecond.')
ON CONFLICT (name) DO NOTHING;

-- 3. Links (4.12 electric projects applies series and parallel circuits, so link both there as well).
CREATE TEMP TABLE _g10_u4b_links (concept_name text, subsection_title text) ON COMMIT DROP;

INSERT INTO _g10_u4b_links (concept_name, subsection_title) VALUES
    ('Electric circuit', 'Electric circuits'),
    ('Circuit diagram', 'Electric circuits'),
    ('Load (electric circuit)', 'Electric circuits'),
    ('Closed circuit', 'Electric circuits'),
    ('Open circuit', 'Electric circuits'),
    ('Electric current', 'Current, Voltage, and Ohm''s Law'),
    ('Conventional current', 'Current, Voltage, and Ohm''s Law'),
    ('Electron current', 'Current, Voltage, and Ohm''s Law'),
    ('Electric potential difference', 'Current, Voltage, and Ohm''s Law'),
    ('Resistance', 'Current, Voltage, and Ohm''s Law'),
    ('Ohm''s law', 'Current, Voltage, and Ohm''s Law'),
    ('Rheostat', 'Current, Voltage, and Ohm''s Law'),
    ('Ohmic materials', 'Current, Voltage, and Ohm''s Law'),
    ('Non-ohmic materials', 'Current, Voltage, and Ohm''s Law'),
    ('Resistivity', 'Current, Voltage, and Ohm''s Law'),
    ('Conductivity', 'Current, Voltage, and Ohm''s Law'),
    ('Series circuit', 'Combination of resistors in a circuit'),
    ('Equivalent resistance', 'Combination of resistors in a circuit'),
    ('Parallel circuit', 'Combination of resistors in a circuit'),
    ('Voltmeter', 'Voltmeter and ammeter connection in a circuit'),
    ('Ammeter', 'Voltmeter and ammeter connection in a circuit'),
    ('Multimeter', 'Voltmeter and ammeter connection in a circuit'),
    ('Electric shock', 'Electrical safety in general and local context'),
    ('Fuse', 'Electrical safety in general and local context'),
    ('Case ground', 'Electrical safety in general and local context'),
    ('Ground-fault interrupter (GFI)', 'Electrical safety in general and local context'),
    ('Series circuit', 'Electric projects'),
    ('Parallel circuit', 'Electric projects');

INSERT INTO concept_occurrences (canonical_concept_id, subsection_id)
SELECT cc.id, s.id
FROM _g10_u4b_links l
JOIN canonical_concepts cc ON cc.name = l.concept_name
JOIN subsections s ON s.title = l.subsection_title
JOIN textbook_units tu ON tu.id = s.unit_id
JOIN subjects subj ON subj.id = tu.subject_id
JOIN grades g ON g.id = tu.grade_id
WHERE subj.name = 'Physics' AND g.number = 10 AND tu.unit_number = 4
ON CONFLICT (canonical_concept_id, subsection_id) DO NOTHING;

DO $$
DECLARE expected int; actual int;
BEGIN
    SELECT count(*) INTO expected FROM _g10_u4b_links;
    SELECT count(*) INTO actual
    FROM _g10_u4b_links l
    JOIN canonical_concepts cc ON cc.name = l.concept_name
    JOIN subsections s ON s.title = l.subsection_title
    JOIN textbook_units tu ON tu.id = s.unit_id
    JOIN subjects subj ON subj.id = tu.subject_id
    JOIN grades g ON g.id = tu.grade_id
    JOIN concept_occurrences co ON co.canonical_concept_id = cc.id AND co.subsection_id = s.id
    WHERE subj.name = 'Physics' AND g.number = 10 AND tu.unit_number = 4;
    IF actual <> expected THEN
        RAISE EXCEPTION 'G10 Unit 4 seed 036: expected % links, found % (apply seed 035 first / check titles)', expected, actual;
    END IF;
END $$;

COMMIT;
