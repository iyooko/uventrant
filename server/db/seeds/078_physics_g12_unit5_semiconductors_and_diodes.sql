-- Seed: Physics Grade 12, Unit 5 "Basics of electronics" (Part 1)
-- Sections 5.1-5.3 (pages 142-154).
-- Reuses existing canonical_concepts: (none in 5.1-5.3; Capacitor & Resistance
-- cross-grade edges are linked in seed 081).
-- No people as concepts. Textbook errors noted in docs/review-g12.md.

BEGIN;

-- 1. Unit 5 row.
INSERT INTO textbook_units (subject_id, grade_id, unit_number, title)
SELECT
    (SELECT id FROM subjects WHERE name = 'Physics'),
    (SELECT id FROM grades WHERE number = 12),
    5,
    'Basics of electronics'
ON CONFLICT (subject_id, grade_id, unit_number) DO NOTHING;

UPDATE textbook_units
SET title = 'Basics of electronics'
WHERE subject_id = (SELECT id FROM subjects WHERE name = 'Physics')
  AND grade_id = (SELECT id FROM grades WHERE number = 12)
  AND unit_number = 5;

-- 2. All 7 subsections of Unit 5.
INSERT INTO subsections (unit_id, title, page_number, body_read)
SELECT
    (SELECT id FROM textbook_units
     WHERE subject_id = (SELECT id FROM subjects WHERE name = 'Physics')
       AND grade_id = (SELECT id FROM grades WHERE number = 12)
       AND unit_number = 5),
    v.title, v.page_number, true
FROM (VALUES
    ('Semiconductors', 143),
    ('Diodes and their Functions', 147),
    ('Rectification', 150),
    ('Transistors and their application', 154),
    ('Integrated Circuits', 161),
    ('Logic gates and logic circuits', 163),
    ('Application of electronics', 170)
) AS v(title, page_number)
ON CONFLICT (unit_id, title) DO NOTHING;

-- 3. Canonical concepts.
INSERT INTO canonical_concepts (name, description)
VALUES
    ('Semiconductor', 'Material with electrical conductivity intermediate between conductors and insulators (e.g. Si, Ge, GaAs, CdSe); behaves as an insulator at 0 K and conducts better as temperature rises or when doped.'),
    ('Electron hole', 'The absence of an electron in an atomic covalent bond inside a semiconductor lattice; behaves as a positive charge carrier equal in charge magnitude to an electron.'),
    ('Intrinsic semiconductor', 'Pure, undoped semiconductor composed of only one element (such as silicon or germanium) with no added impurities.'),
    ('Extrinsic semiconductor', 'Semiconductor whose electrical conductivity has been intentionally modified by adding small amounts of impurity atoms (dopants) to its crystal lattice.'),
    ('Doping', 'The intentional addition of small quantities of impurity atoms (dopants) into a pure semiconductor crystal to increase its conductivity by adding free electrons or holes.'),
    ('N-type semiconductor', 'Extrinsic semiconductor doped with pentavalent Group V donor atoms (e.g. As, Sb, P, Bi), making electrons the majority charge carriers and holes the minority carriers.'),
    ('P-type semiconductor', 'Extrinsic semiconductor doped with trivalent Group III acceptor atoms (e.g. B, Al, Ga, In), making holes the majority charge carriers and electrons the minority carriers.'),
    ('Diode', 'A two-terminal electronic component that conducts electric current primarily in one direction and blocks current in the reverse direction.'),
    ('P-N junction diode', 'Semiconductor diode formed by joining P-type and N-type semiconductors; the anode is on the P side and the cathode is on the N side.'),
    ('Depletion region', 'Narrow region around a P-N junction depleted of mobile electrons and holes due to electron-hole recombination, containing fixed positive and negative ions.'),
    ('Barrier potential', 'Potential difference established by the fixed-ion electric field across a P-N junction depletion region (about 0.7 V for silicon and 0.3 V for germanium) that opposes further carrier diffusion.'),
    ('Forward bias', 'Connecting the positive DC supply terminal to the P side and negative terminal to the N side of a P-N junction, narrowing the depletion region and allowing low-resistance current flow.'),
    ('Reverse bias', 'Connecting the negative DC supply terminal to the P side and positive terminal to the N side of a P-N junction, widening the depletion region and blocking majority-carrier current.'),
    ('Cut-in voltage (diode)', 'The forward voltage above which diode current increases sharply (about 0.3 V for germanium and 0.7 V for silicon).'),
    ('Breakdown voltage (diode)', 'The large reverse-bias voltage at which diode reverse current increases suddenly and sharply.'),
    ('Rectification', 'The process of converting alternating current (AC) voltage into unidirectional pulsating direct current (DC) voltage using diodes.'),
    ('Rectifier', 'An electric circuit employing one or more diodes to convert an AC supply into a unidirectional DC output.'),
    ('Half-wave rectifier', 'Single-diode rectifier circuit that conducts during only one half-cycle of an AC waveform and blocks the other half-cycle.'),
    ('Full-wave bridge rectifier', 'Four-diode bridge rectifier circuit in which pairs of diodes conduct alternately on both positive and negative AC half-cycles, maintaining unidirectional current through the load.'),
    ('Light-emitting diode (LED)', 'A specially doped P-N junction diode that emits visible or infrared photons when forward-biased current flows through it.'),
    ('Photodiode', 'A P-N junction semiconductor device that converts absorbed photons (light) into electric current (photocurrent) by creating electron-hole pairs in or near the depletion region.')
ON CONFLICT (name) DO NOTHING;

-- 4. Links.
CREATE TEMP TABLE _g12_u5a_links (concept_name text, subsection_title text) ON COMMIT DROP;

INSERT INTO _g12_u5a_links (concept_name, subsection_title) VALUES
    ('Semiconductor', 'Semiconductors'),
    ('Electron hole', 'Semiconductors'),
    ('Intrinsic semiconductor', 'Semiconductors'),
    ('Extrinsic semiconductor', 'Semiconductors'),
    ('Doping', 'Semiconductors'),
    ('N-type semiconductor', 'Semiconductors'),
    ('P-type semiconductor', 'Semiconductors'),
    ('Diode', 'Diodes and their Functions'),
    ('P-N junction diode', 'Diodes and their Functions'),
    ('Depletion region', 'Diodes and their Functions'),
    ('Barrier potential', 'Diodes and their Functions'),
    ('Forward bias', 'Diodes and their Functions'),
    ('Reverse bias', 'Diodes and their Functions'),
    ('Cut-in voltage (diode)', 'Diodes and their Functions'),
    ('Breakdown voltage (diode)', 'Diodes and their Functions'),
    ('Rectification', 'Rectification'),
    ('Rectifier', 'Rectification'),
    ('Half-wave rectifier', 'Rectification'),
    ('Full-wave bridge rectifier', 'Rectification'),
    ('Light-emitting diode (LED)', 'Rectification'),
    ('Photodiode', 'Rectification');

INSERT INTO concept_occurrences (canonical_concept_id, subsection_id)
SELECT cc.id, s.id
FROM _g12_u5a_links l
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
    SELECT count(*) INTO expected FROM _g12_u5a_links;
    SELECT count(*) INTO actual
    FROM _g12_u5a_links l
    JOIN canonical_concepts cc ON cc.name = l.concept_name
    JOIN subsections s ON s.title = l.subsection_title
    JOIN textbook_units tu ON tu.id = s.unit_id
    JOIN subjects subj ON subj.id = tu.subject_id
    JOIN grades g ON g.id = tu.grade_id
    JOIN concept_occurrences co ON co.canonical_concept_id = cc.id AND co.subsection_id = s.id
    WHERE subj.name = 'Physics' AND g.number = 12 AND tu.unit_number = 5;
    IF actual <> expected THEN
        RAISE EXCEPTION 'G12 Unit 5 seed 078: expected % links, found %', expected, actual;
    END IF;
END $$;

COMMIT;
