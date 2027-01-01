-- Seed: Chemistry Grade 9, Unit 4 "Periodic Classification of Elements" - concept seed.
-- Unit row + all section/subsection headings, then concepts and links for all sections.
-- Reuses existing Grade 9 (number = 9) and existing canonical_concepts:
--   Atom, Electron, Proton, Neutron, Atomic nucleus, Atomic number (Z), Mass number (A),
--   Valence electron, Electronic configuration, Principal quantum number, Chemical element,
--   Chemical compound, Matter, Energy, Scientific law, Scientific theory, Scientific method.
-- Excludes people, institutions, and history as concepts (Dobereiner, Newlands, Mendeleev,
-- Meyer, Moseley are navigational only).
-- Safety: aborts (and rolls back) if any link fails to resolve.

BEGIN;

-- 1. Unit 4 row (subject and grade already exist).
INSERT INTO textbook_units (subject_id, grade_id, unit_number, title)
SELECT
    (SELECT id FROM subjects WHERE name = 'Chemistry'),
    (SELECT id FROM grades WHERE number = 9),
    4,
    'Periodic Classification of Elements'
ON CONFLICT (subject_id, grade_id, unit_number) DO NOTHING;

UPDATE textbook_units
SET title = 'Periodic Classification of Elements'
WHERE subject_id = (SELECT id FROM subjects WHERE name = 'Chemistry')
  AND grade_id = (SELECT id FROM grades WHERE number = 9)
  AND unit_number = 4;

-- 2. All Unit 4 section/subsection headings (textbook section headings without numbers,
--    first printed page). Inserted here so seed 108 can also run standalone.
INSERT INTO subsections (unit_id, title, page_number, body_read)
SELECT
    (SELECT id FROM textbook_units
     WHERE subject_id = (SELECT id FROM subjects WHERE name = 'Chemistry')
       AND grade_id = (SELECT id FROM grades WHERE number = 9)
       AND unit_number = 4),
    v.title, v.page_number, true
FROM (VALUES
    ('Historical Development of Periodic Classification of the Elements', 110),
    ('Dobereiner''s Triads', 111),
    ('Newland''s Law of Octaves', 112),
    ('Mendeleev''s Classification of the Elements', 113),
    ('Mendeleev''s Periodic Law', 114),
    ('Periodicity', 115),
    ('The Modern Periodic Table', 117),
    ('The Periodic Law', 119),
    ('Groups and Periods', 119),
    ('Classification of the Elements', 121),
    ('The Representative Elements', 123),
    ('The Major Trends in the Periodic Table', 125),
    ('Atomic radius', 125),
    ('Ionization Energy', 128),
    ('Electron Affinity', 131),
    ('Electronegativity', 136)
) AS v(title, page_number)
ON CONFLICT (unit_id, title) DO NOTHING;

-- 3. Canonical concepts for Unit 4 (reused names skipped via ON CONFLICT DO NOTHING;
--    names are singular and capitalized).
INSERT INTO canonical_concepts (name, description)
VALUES
    ('Periodic classification', 'The arrangement of elements in a systematic order based on recurring similarities in their properties; early versions used atomic mass, modern version uses atomic number.'),
    ('Periodicity', 'The recurring pattern of similar chemical and physical properties observed when elements are arranged in order of increasing atomic number; the basis for the periodic table.'),
    ('Dobereiner''s triads', 'An early classification (1829) grouping elements into sets of three with similar properties, where the atomic weight of the middle element is approximately the arithmetic mean of the other two.'),
    ('Newland''s law of octaves', 'An early classification (1865) arranging 56 known elements by increasing atomic weight and noting that every eighth element has similar properties, analogous to musical octaves.'),
    ('Mendeleev''s periodic law', 'The physical and chemical properties of elements are periodic functions of their atomic weights; Mendeleev (1871) arranged 63 elements in 7 periods and 8 groups, leaving gaps for undiscovered elements.'),
    ('Mendeleev''s periodic table', 'The tabular arrangement of elements by Mendeleev in horizontal rows (periods) and vertical columns (groups) based on atomic weight and chemical properties, with predictive gaps for unknown elements.'),
    ('Periodic law', 'The modern statement: the physical and chemical properties of elements are periodic functions of their atomic numbers; basis for the long-form periodic table.'),
    ('Period', 'A horizontal row in the periodic table; elements in the same period have the same number of electron shells. There are 7 periods; period number equals the highest principal quantum number.'),
    ('Group', 'A vertical column in the periodic table; elements in the same group have the same number of valence electrons and similar chemical properties. There are 18 groups in the modern table.'),
    ('Main group', 'Groups 1, 2, and 13–18 (IA–VIIIA in older notation); also called representative elements. Their valence electrons are in s and p orbitals.'),
    ('Subgroup', 'Groups 3–12 (IB–VIIIB in older notation); also called transition elements. Their valence electrons include d or f orbitals.'),
    ('Alkali metals', 'Group 1 elements (except hydrogen): lithium, sodium, potassium, rubidium, cesium, francium. They have one valence electron (ns1) and are highly reactive metals.'),
    ('Alkaline earth metals', 'Group 2 elements: beryllium, magnesium, calcium, strontium, barium, radium. They have two valence electrons (ns2) and are reactive metals.'),
    ('Halogens', 'Group 17 elements: fluorine, chlorine, bromine, iodine, astatine, tennessine. They have seven valence electrons (ns2np5) and are highly reactive nonmetals.'),
    ('Noble gases', 'Group 18 elements: helium, neon, argon, krypton, xenon, radon, oganesson. They have filled valence shells (ns2np6, except He 1s2) and are chemically inert.'),
    ('s-block', 'Elements whose last electron enters an s orbital (Groups 1–2 plus helium); general valence configuration ns1–2. Includes alkali metals and alkaline earth metals.'),
    ('p-block', 'Elements whose last electron enters a p orbital (Groups 13–18); general valence configuration ns2np1–6. Includes metals, metalloids, nonmetals, halogens, and noble gases.'),
    ('d-block', 'Elements whose last electron enters a d orbital (Groups 3–12); general valence configuration (n-1)d1–10 ns0–2. These are the transition metals.'),
    ('f-block', 'Elements whose last electron enters an f orbital (lanthanides and actinides); general valence configuration (n-2)f1–14 (n-1)d0–1 ns2. Also called inner transition elements.'),
    ('Representative elements', 'The main group elements (Groups 1, 2, 13–18) with incompletely filled s or p subshells of the highest principal quantum number; their chemical properties are predictable from valence electron configuration.'),
    ('Atomic radius', 'The size of an atom; for metals, half the distance between nuclei of adjacent atoms; for diatomic nonmetals, half the internuclear distance. Decreases across a period, increases down a group.'),
    ('Ionization energy', 'The minimum energy required to remove an electron from a gaseous atom in its ground state (first ionization energy); expressed in kJ/mol. Increases across a period, decreases down a group.'),
    ('Electron affinity', 'The energy change when a neutral gaseous atom gains an electron to form an anion; first electron affinity is usually negative (exothermic). Becomes more negative across a period, less negative down a group.'),
    ('Electronegativity', 'The tendency of an atom in a molecule to attract shared bonding electrons; dimensionless (Pauling scale: F = 4.0, Cs = 0.7). Increases across a period, decreases down a group.'),
    ('Shielding effect', 'The reduction of the effective nuclear charge on outer electrons due to repulsion by inner-shell electrons; greater shielding lowers ionization energy and increases atomic radius down a group.'),
    ('Effective nuclear charge', 'The net positive charge experienced by an electron in a many-electron atom; Z_eff = Z - S, where Z is atomic number and S is shielding constant. Increases across a period.'),
    ('Metallic character', 'The tendency of an element to lose electrons and form positive ions; increases down a group, decreases across a period. Metals are electropositive.'),
    ('Nonmetallic character', 'The tendency of an element to gain electrons and form negative ions; increases across a period, decreases down a group. Nonmetals are electronegative.'),
    ('Diagonal relationship', 'A chemical similarity between certain pairs of elements diagonally adjacent in the periodic table (e.g., Li–Mg, Be–Al), caused by opposing trends in charge density when moving down and across.'),
    ('Block', 'A region of the periodic table (s, p, d, f) defined by the subshell that receives the last electron in the ground-state electron configuration of the elements in that region.')
ON CONFLICT (name) DO NOTHING;

-- 4. Links for Unit 4.
CREATE TEMP TABLE _chem_g9_u4_links (concept_name text, subsection_title text) ON COMMIT DROP;

INSERT INTO _chem_g9_u4_links (concept_name, subsection_title) VALUES
    -- Historical Development
    ('Matter', 'Historical Development of Periodic Classification of the Elements'),
    ('Chemical element', 'Historical Development of Periodic Classification of the Elements'),
    ('Periodic classification', 'Historical Development of Periodic Classification of the Elements'),
    ('Periodicity', 'Historical Development of Periodic Classification of the Elements'),
    ('Dobereiner''s triads', 'Dobereiner''s Triads'),
    ('Chemical element', 'Dobereiner''s Triads'),
    ('Periodicity', 'Dobereiner''s Triads'),
    ('Newland''s law of octaves', 'Newland''s Law of Octaves'),
    ('Periodicity', 'Newland''s Law of Octaves'),
    ('Chemical element', 'Newland''s Law of Octaves'),
    -- Mendeleev
    ('Mendeleev''s periodic law', 'Mendeleev''s Periodic Law'),
    ('Periodic classification', 'Mendeleev''s Periodic Law'),
    ('Chemical element', 'Mendeleev''s Periodic Law'),
    ('Periodicity', 'Mendeleev''s Periodic Law'),
    ('Period', 'Mendeleev''s Periodic Law'),
    ('Group', 'Mendeleev''s Periodic Law'),
    ('Mendeleev''s periodic table', 'Mendeleev''s Classification of the Elements'),
    ('Mendeleev''s periodic law', 'Mendeleev''s Classification of the Elements'),
    ('Period', 'Mendeleev''s Classification of the Elements'),
    ('Group', 'Mendeleev''s Classification of the Elements'),
    ('Periodicity', 'Periodicity'),
    ('Period', 'Periodicity'),
    ('Group', 'Periodicity'),
    ('Chemical element', 'Periodicity'),
    -- Modern Periodic Table
    ('Periodic law', 'The Periodic Law'),
    ('Periodic classification', 'The Periodic Law'),
    ('Atomic number (Z)', 'The Periodic Law'),
    ('Period', 'The Periodic Law'),
    ('Group', 'The Periodic Law'),
    ('Period', 'Groups and Periods'),
    ('Group', 'Groups and Periods'),
    ('Electronic configuration', 'Groups and Periods'),
    ('Valence electron', 'Groups and Periods'),
    ('Principal quantum number', 'Groups and Periods'),
    ('Atomic number (Z)', 'Groups and Periods'),
    ('Main group', 'Classification of the Elements'),
    ('Subgroup', 'Classification of the Elements'),
    ('s-block', 'Classification of the Elements'),
    ('p-block', 'Classification of the Elements'),
    ('d-block', 'Classification of the Elements'),
    ('f-block', 'Classification of the Elements'),
    ('Electronic configuration', 'Classification of the Elements'),
    ('Valence electron', 'Classification of the Elements'),
    ('Block', 'Classification of the Elements'),
    ('Representative elements', 'The Representative Elements'),
    ('Main group', 'The Representative Elements'),
    ('Valence electron', 'The Representative Elements'),
    ('Electronic configuration', 'The Representative Elements'),
    ('Alkali metals', 'The Representative Elements'),
    ('Alkaline earth metals', 'The Representative Elements'),
    ('Halogens', 'The Representative Elements'),
    ('Noble gases', 'The Representative Elements'),
    ('Chemical element', 'The Representative Elements'),
    -- Periodic Trends
    ('Atomic radius', 'Atomic radius'),
    ('Period', 'Atomic radius'),
    ('Group', 'Atomic radius'),
    ('Effective nuclear charge', 'Atomic radius'),
    ('Shielding effect', 'Atomic radius'),
    ('Electronic configuration', 'Atomic radius'),
    ('Ionization energy', 'Ionization Energy'),
    ('Atomic radius', 'Ionization Energy'),
    ('Effective nuclear charge', 'Ionization Energy'),
    ('Shielding effect', 'Ionization Energy'),
    ('Period', 'Ionization Energy'),
    ('Group', 'Ionization Energy'),
    ('Electron affinity', 'Electron Affinity'),
    ('Electronegativity', 'Electron Affinity'),
    ('Atomic radius', 'Electron Affinity'),
    ('Period', 'Electron Affinity'),
    ('Group', 'Electron Affinity'),
    ('Electronegativity', 'Electronegativity'),
    ('Ionization energy', 'Electronegativity'),
    ('Electron affinity', 'Electronegativity'),
    ('Effective nuclear charge', 'Electronegativity'),
    ('Atomic radius', 'Electronegativity'),
    ('Period', 'Electronegativity'),
    ('Group', 'Electronegativity'),
    ('Metallic character', 'Electronegativity'),
    ('Nonmetallic character', 'Electronegativity'),
    ('Diagonal relationship', 'Electronegativity');

INSERT INTO concept_occurrences (canonical_concept_id, subsection_id)
SELECT cc.id, s.id
FROM _chem_g9_u4_links l
JOIN canonical_concepts cc ON cc.name = l.concept_name
JOIN subsections s ON s.title = l.subsection_title
JOIN textbook_units tu ON tu.id = s.unit_id
JOIN subjects subj ON subj.id = tu.subject_id
JOIN grades g ON g.id = tu.grade_id
WHERE subj.name = 'Chemistry' AND g.number = 9 AND tu.unit_number = 4
ON CONFLICT (canonical_concept_id, subsection_id) DO NOTHING;

DO $$
DECLARE expected int; actual int;
BEGIN
    SELECT count(*) INTO expected FROM _chem_g9_u4_links;
    SELECT count(*) INTO actual
    FROM _chem_g9_u4_links l
    JOIN canonical_concepts cc ON cc.name = l.concept_name
    JOIN subsections s ON s.title = l.subsection_title
    JOIN textbook_units tu ON tu.id = s.unit_id
    JOIN subjects subj ON subj.id = tu.subject_id
    JOIN grades g ON g.id = tu.grade_id
    JOIN concept_occurrences co ON co.canonical_concept_id = cc.id AND co.subsection_id = s.id
    WHERE subj.name = 'Chemistry' AND g.number = 9 AND tu.unit_number = 4;
    IF actual <> expected THEN
        RAISE EXCEPTION 'Chemistry G9 Unit 4 seed 107: expected % links, found % (check subsection titles / concept names)', expected, actual;
    END IF;
END $$;

COMMIT;