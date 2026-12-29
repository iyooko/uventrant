-- Seed: Physics Grade 12, Unit 5 "Basics of electronics" (Part 2)
-- Sections 5.4-5.7 (pages 154-176).
-- Requires seed 078 applied (creates Unit 5 and subsections).
-- No people as concepts (Kilby, Noyce, Boole omitted).

BEGIN;

INSERT INTO canonical_concepts (name, description)
VALUES
    ('Bipolar junction transistor (BJT)', 'Three-terminal (emitter, base, collector), two-junction semiconductor device used to amplify or switch electronic signals; emitter is heavily doped, base is very thin and lightly doped, collector is moderately doped.'),
    ('NPN transistor', 'BJT with a thin P-type base sandwiched between two N-type regions (emitter and collector); operates in active mode with base-emitter forward biased and base-collector reverse biased, with I_E = I_B + I_C.'),
    ('PNP transistor', 'BJT with a thin N-type base sandwiched between two P-type regions (emitter and collector); majority charge carriers are holes, with reversed bias polarities compared to an NPN transistor.'),
    ('Common-collector configuration', 'BJT configuration where collector is common to input (base-collector) and output (emitter-collector); provides current gain with approximately unity voltage gain.'),
    ('Common-base configuration', 'BJT configuration where base is common to input (emitter-base) and output (collector-base); provides voltage gain with current gain slightly less than 1.'),
    ('Common-emitter configuration', 'Most widely used BJT configuration where emitter is common to input (base-emitter) and output (collector-emitter); provides both high voltage gain and high current gain.'),
    ('Current gain (beta)', 'Amplification factor of a common-emitter transistor, equal to the ratio of collector current to base current: beta = I_C / I_B.'),
    ('Integrated circuit (IC)', 'Miniaturized electronic circuit (chip or microchip) fabricating interconnected diodes, transistors, resistors, and capacitors on a single small slice of semiconductor (usually silicon).'),
    ('Analog signal', 'A continuous time-varying electrical signal that can take any value within a continuous range over time.'),
    ('Digital signal', 'A discrete signal representing data as sequences of finite valid values, typically binary logic levels 0 (low voltage) and 1 (high voltage).'),
    ('Positive and negative logic', 'Conventions mapping binary symbols to voltage levels: positive logic assigns 1 to high voltage (TRUE) and 0 to low voltage (FALSE); negative logic reverses the assignment.'),
    ('Logic gate', 'A basic digital circuit with one or more inputs and one output that performs a logical operation relating input and output voltage levels.'),
    ('Boolean expression', 'Algebraic representation of a logic gate''s operation using binary variables and operators: OR (+), AND (.), and NOT (overbar).'),
    ('OR gate', 'Basic logic gate implementing Boolean addition (y = A + B): outputs 1 if at least one input is 1, and 0 only when all inputs are 0.'),
    ('AND gate', 'Basic logic gate implementing Boolean multiplication (y = A * B): outputs 1 only when all inputs are 1, and 0 otherwise.'),
    ('NOT gate', 'Basic single-input logic gate (inverter) implementing complementation (y = bar A): outputs the opposite logic level of its input.'),
    ('NOR gate', 'Universal logic gate equivalent to an OR gate followed by a NOT gate (y = bar(A + B)): outputs 1 only when all inputs are 0.'),
    ('NAND gate', 'Universal logic gate equivalent to an AND gate followed by a NOT gate (y = bar(A * B)): outputs 0 only when all inputs are 1.')
ON CONFLICT (name) DO NOTHING;

CREATE TEMP TABLE _g12_u5b_links (concept_name text, subsection_title text) ON COMMIT DROP;

INSERT INTO _g12_u5b_links (concept_name, subsection_title) VALUES
    ('Bipolar junction transistor (BJT)', 'Transistors and their application'),
    ('NPN transistor', 'Transistors and their application'),
    ('PNP transistor', 'Transistors and their application'),
    ('Common-collector configuration', 'Transistors and their application'),
    ('Common-base configuration', 'Transistors and their application'),
    ('Common-emitter configuration', 'Transistors and their application'),
    ('Current gain (beta)', 'Transistors and their application'),
    ('Integrated circuit (IC)', 'Integrated Circuits'),
    ('Analog signal', 'Logic gates and logic circuits'),
    ('Digital signal', 'Logic gates and logic circuits'),
    ('Positive and negative logic', 'Logic gates and logic circuits'),
    ('Logic gate', 'Logic gates and logic circuits'),
    ('Boolean expression', 'Logic gates and logic circuits'),
    ('OR gate', 'Logic gates and logic circuits'),
    ('AND gate', 'Logic gates and logic circuits'),
    ('NOT gate', 'Logic gates and logic circuits'),
    ('NOR gate', 'Logic gates and logic circuits'),
    ('NAND gate', 'Logic gates and logic circuits');

INSERT INTO concept_occurrences (canonical_concept_id, subsection_id)
SELECT cc.id, s.id
FROM _g12_u5b_links l
JOIN canonical_concepts cc ON cc.name = l.concept_name
JOIN subsections s ON s.title = l.subsection_title
JOIN textbook_units tu ON tu.id = s.unit_id
JOIN subjects subj ON subj.id = tu.subject_id
JOIN grades g ON g.id = tu.grade_id
WHERE subj.name = 'Physics' AND g.number = 12 AND tu.unit_number = 5
ON CONFLICT (canonical_concept_id, subsection_id) DO NOTHING;

DO $$
DECLARE expected int; actual int;
BEGIN
    SELECT count(*) INTO expected FROM _g12_u5b_links;
    SELECT count(*) INTO actual
    FROM _g12_u5b_links l
    JOIN canonical_concepts cc ON cc.name = l.concept_name
    JOIN subsections s ON s.title = l.subsection_title
    JOIN textbook_units tu ON tu.id = s.unit_id
    JOIN subjects subj ON subj.id = tu.subject_id
    JOIN grades g ON g.id = tu.grade_id
    JOIN concept_occurrences co ON co.canonical_concept_id = cc.id AND co.subsection_id = s.id
    WHERE subj.name = 'Physics' AND g.number = 12 AND tu.unit_number = 5;
    IF actual <> expected THEN
        RAISE EXCEPTION 'G12 Unit 5 seed 079: expected % links, found %', expected, actual;
    END IF;
END $$;

COMMIT;
