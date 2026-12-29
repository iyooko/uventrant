-- Seed: Physics Grade 12, Unit 4 "Electromagnetism" (Part 1)
-- Sections 4.1-4.3 (pages 117-125).
-- Reuses existing canonical_concepts:
--   'Magnet', 'Magnetic poles', 'Permanent magnet', 'Electromagnet',
--   'Earth''s magnetic field', 'Magnetic field', 'Magnetic field lines',
--   'Magnetic field of a straight current-carrying wire',
--   'Permeability of free space', 'Right-hand rule (magnetic field)'.
-- No people as concepts (Oersted, Ampere, Faraday, Henry omitted).
-- Textbook errors noted in docs/review-g12.md (e.g. Ampere's law simplified text,
-- right-hand grip rule mislabeled Fleming's Right Hand Rule).

BEGIN;

-- 1. Unit 4 row.
INSERT INTO textbook_units (subject_id, grade_id, unit_number, title)
SELECT
    (SELECT id FROM subjects WHERE name = 'Physics'),
    (SELECT id FROM grades WHERE number = 12),
    4,
    'Electromagnetism'
ON CONFLICT (subject_id, grade_id, unit_number) DO NOTHING;

UPDATE textbook_units
SET title = 'Electromagnetism'
WHERE subject_id = (SELECT id FROM subjects WHERE name = 'Physics')
  AND grade_id = (SELECT id FROM grades WHERE number = 12)
  AND unit_number = 4;

-- 2. All 7 subsections of Unit 4.
INSERT INTO subsections (unit_id, title, page_number, body_read)
SELECT
    (SELECT id FROM textbook_units
     WHERE subject_id = (SELECT id FROM subjects WHERE name = 'Physics')
       AND grade_id = (SELECT id FROM grades WHERE number = 12)
       AND unit_number = 4),
    v.title, v.page_number, true
FROM (VALUES
    ('Magnets and Magnetic field', 118),
    ('Magnetic field lines', 120),
    ('Current and Magnetism', 122),
    ('Electromagnetic Induction', 126),
    ('Faraday''s Law of electromagnetic Induction', 129),
    ('Transformers', 131),
    ('Application and safety', 134)
) AS v(title, page_number)
ON CONFLICT (unit_id, title) DO NOTHING;

-- 3. Canonical concepts (reused skipped via ON CONFLICT DO NOTHING).
INSERT INTO canonical_concepts (name, description)
VALUES
    ('Magnet', 'An object that generates a magnetic field exerting forces on other magnets and ferromagnetic materials such as iron, nickel, and cobalt.'),
    ('Magnetic poles', 'The north (N) and south (S) regions of a magnet where magnetic force is strongest; always occur in pairs, with like poles repelling and opposite poles attracting.'),
    ('Permanent magnet', 'A magnet whose magnetic field arises from its internal material structure and persists for a long time once magnetized.'),
    ('Electromagnet', 'A coil of wire (commonly wrapped around an iron core) that produces a magnetic field when electric current flows and loses it when the current is turned off.'),
    ('Earth''s magnetic field', 'Magnetic field surrounding Earth resembling a giant bar magnet inside Earth, with its magnetic south pole near geographic north.'),
    ('Magnetic field', 'Vector region around a magnet or moving electric charge within which magnetic forces act; points in the direction a compass north pole aligns.'),
    ('Tesla (unit)', 'The SI unit of magnetic field strength (magnetic flux density), symbol T; related to the gauss by 1 T = 10^4 G.'),
    ('Magnetic field lines', 'Imaginary visual lines representing magnetic field direction and strength; continuous closed loops that never cross, emerging from N and entering S outside a magnet (S to N inside).'),
    ('Ampere''s law', 'Fundamental law relating magnetic field around a closed loop to the electric current enclosed by the loop (proportional to mu_0 * I_enc); applies to straight wires, solenoids, and toroids.'),
    ('Magnetic field of a straight current-carrying wire', 'Concentric circular magnetic field around a long straight wire with magnitude B = mu_0 I / (2 pi r).'),
    ('Permeability of free space', 'Magnetic constant mu_0 = 4 pi x 10^-7 T*m/A characterizing magnetic field strength produced by currents in vacuum.'),
    ('Right-hand rule (magnetic field)', 'Right-hand grip rule: gripping a straight current-carrying wire with the right thumb pointing along the current causes the curled fingers to show the direction of the magnetic field lines.')
ON CONFLICT (name) DO NOTHING;

-- 4. Links.
CREATE TEMP TABLE _g12_u4a_links (concept_name text, subsection_title text) ON COMMIT DROP;

INSERT INTO _g12_u4a_links (concept_name, subsection_title) VALUES
    ('Magnet', 'Magnets and Magnetic field'),
    ('Magnetic poles', 'Magnets and Magnetic field'),
    ('Permanent magnet', 'Magnets and Magnetic field'),
    ('Electromagnet', 'Magnets and Magnetic field'),
    ('Earth''s magnetic field', 'Magnets and Magnetic field'),
    ('Magnetic field', 'Magnets and Magnetic field'),
    ('Tesla (unit)', 'Magnets and Magnetic field'),
    ('Magnetic field lines', 'Magnetic field lines'),
    ('Ampere''s law', 'Current and Magnetism'),
    ('Magnetic field of a straight current-carrying wire', 'Current and Magnetism'),
    ('Permeability of free space', 'Current and Magnetism'),
    ('Right-hand rule (magnetic field)', 'Current and Magnetism');

INSERT INTO concept_occurrences (canonical_concept_id, subsection_id)
SELECT cc.id, s.id
FROM _g12_u4a_links l
JOIN canonical_concepts cc ON cc.name = l.concept_name
JOIN subsections s ON s.title = l.subsection_title
JOIN textbook_units tu ON tu.id = s.unit_id
JOIN subjects subj ON subj.id = tu.subject_id
JOIN grades g ON g.id = tu.grade_id
WHERE subj.name = 'Physics' AND g.number = 12 AND tu.unit_number = 4
ON CONFLICT (canonical_concept_id, subsection_id) DO NOTHING;

DO $$
DECLARE expected int; actual int;
BEGIN
    SELECT count(*) INTO expected FROM _g12_u4a_links;
    SELECT count(*) INTO actual
    FROM _g12_u4a_links l
    JOIN canonical_concepts cc ON cc.name = l.concept_name
    JOIN subsections s ON s.title = l.subsection_title
    JOIN textbook_units tu ON tu.id = s.unit_id
    JOIN subjects subj ON subj.id = tu.subject_id
    JOIN grades g ON g.id = tu.grade_id
    JOIN concept_occurrences co ON co.canonical_concept_id = cc.id AND co.subsection_id = s.id
    WHERE subj.name = 'Physics' AND g.number = 12 AND tu.unit_number = 4;
    IF actual <> expected THEN
        RAISE EXCEPTION 'G12 Unit 4 seed 075: expected % links, found %', expected, actual;
    END IF;
END $$;

COMMIT;
