-- Seed: Chemistry Grade 9, Unit 3 "Structure of the Atom" - part 2 of the concept seed.
-- Unit row + all 20 section/subsection headings (idempotent, same as seed 104), then
-- concepts and links for section 3.5 only (printed pages 85-101).
-- Concepts created in seed 104 but linked here (Atom, Subatomic particle, Electron,
-- Chemical reaction, Bohr atomic model) are re-declared with identical descriptions;
-- ON CONFLICT (name) DO NOTHING keeps whichever seed runs first.
-- Reuses existing canonical_concepts (exact names):
--   Proton, Neutron, Atomic nucleus, Atomic number (Z), Mass number (A), Nucleon, Isotope,
--   Electric charge, Radioactivity, Nuclear stability.
-- Safety: aborts (and rolls back) if any link fails to resolve.

BEGIN;

-- 1. Unit 3 row (subject and grade already exist).
INSERT INTO textbook_units (subject_id, grade_id, unit_number, title)
SELECT
    (SELECT id FROM subjects WHERE name = 'Chemistry'),
    (SELECT id FROM grades WHERE number = 9),
    3,
    'Structure of the Atom'
ON CONFLICT (subject_id, grade_id, unit_number) DO NOTHING;

UPDATE textbook_units
SET title = 'Structure of the Atom'
WHERE subject_id = (SELECT id FROM subjects WHERE name = 'Chemistry')
  AND grade_id = (SELECT id FROM grades WHERE number = 9)
  AND unit_number = 3;

-- 2. All Unit 3 section/subsection headings (inserted so this seed can run standalone).
INSERT INTO subsections (unit_id, title, page_number, body_read)
SELECT
    (SELECT id FROM textbook_units
     WHERE subject_id = (SELECT id FROM subjects WHERE name = 'Chemistry')
       AND grade_id = (SELECT id FROM grades WHERE number = 9)
       AND unit_number = 3),
    v.title, v.page_number, true
FROM (VALUES
    ('Historical Development of the Atomic Theories of Matter', 52),
    ('Fundamental Laws of Chemical Reactions', 56),
    ('The Law of Conservation of Mass', 56),
    ('The Law of Definite Proportions', 61),
    ('The Law of Multiple Proportions', 63),
    ('Atomic Theory', 64),
    ('Dalton''s Atomic Theory', 65),
    ('Modern Atomic Theory', 67),
    ('Discoveries of the Fundamental Subatomic Particles and the Atomic Nucleus', 69),
    ('Discovery of the Proton', 69),
    ('Discovery of the Electron', 71),
    ('Discovery of the Nucleus', 78),
    ('Discovery of the Neutron', 83),
    ('Composition of an Atom and the Isotopes', 85),
    ('Electrons, Protons and Neutrons', 86),
    ('Atomic Number and Mass Number', 88),
    ('Atomic Mass and Isotope', 91),
    ('Main Energy Levels', 95),
    ('Electronic Configuration on Main Shells', 97),
    ('Valence Electrons', 99)
) AS v(title, page_number)
ON CONFLICT (unit_id, title) DO NOTHING;

-- 3. Canonical concepts for section 3.5.
INSERT INTO canonical_concepts (name, description)
VALUES
    ('Atomic mass', 'The mass of an atom expressed on a relative scale that uses the carbon-12 nuclide as the reference standard; individual atomic masses are very small and are measured with a mass spectrometer (e.g. one atom of oxygen-16 has a mass of 2.66 x 10^-23 g). Do not confuse atomic mass, which is an average for the element, with mass number.'),
    ('Atomic mass unit', 'The unit for expressing atomic masses, defined as a mass equal to one-twelfth of the mass of an atom of carbon-12: 1 amu corresponds to 1.660539040 x 10^-24 g, and one atom of carbon-12 is assigned a mass of 12 amu. The atomic mass unit is also called the Dalton (Da).'),
    ('Average atomic mass', 'The weighted average of the masses of all the naturally occurring isotopes of an element, calculated from their percent abundances: Average Atomic Mass = [(% isotope 1)(mass of isotope 1)]/100 + [(% isotope 2)(mass of isotope 2)]/100 + ...; e.g. for lithium (Li-7 at 93% and Li-6 at 7%) the average atomic mass is 6.93 amu, and for neon (Ne-20, Ne-21, Ne-22) it is 20.17 amu.'),
    ('Natural abundance', 'The percent of an isotope of an element as it occurs in a natural sample on Earth; elements found in nature exist as constant, uniform mixtures of their naturally occurring isotopes in fixed relative abundances (e.g. a lump of lithium always contains 93% Li-7 and 7% Li-6).'),
    ('Nuclear symbol', 'The complete symbol of an atom: the chemical symbol of the element with the mass number (A) placed at the upper left (superscript) and the atomic number (Z) placed at the lower left (subscript) of the symbol.'),
    ('Main energy level', 'The principal energy level, or shell, in which an electron is located relative to the atom''s nucleus; denoted by the principal quantum number n (1, 2, 3, 4, ...) or by the letters K, L, M, N, .... The energy associated with a level increases as its distance from the nucleus increases (K < L < M < N), and a level can contain up to 2n^2 electrons (2, 8, 18, 32, 50, ...).'),
    ('Principal quantum number', 'The number n (1, 2, 3, ... or K, L, M, N, ...) that denotes the main energy level, or shell, in which an electron is located relative to the atom''s nucleus; each principal energy level n can contain up to 2n^2 electrons.'),
    ('Electronic configuration', 'The systematic arrangement (distribution) of the electrons of an atom in the various shells, or main energy levels. Filling begins from the shell lowest in energy and closest to the nucleus (K) and proceeds sequentially to L, M, N, ...; at most 2n^2 electrons fit per level (2, 8, 18, 32, ...) but the valence shell holds at most 8 electrons, the penultimate shell at most 18, and the anti-penultimate shell at most 32. It is written as a sequence (e.g. Ca = 2, 8, 8, 2) or drawn as an atomic (energy) diagram.'),
    ('Valence electron', 'An electron that occupies the outermost shell of an atom (the valence shell; the shell inner to it is the penultimate shell, and the one inner to that the anti-penultimate shell). Valence electrons are furthest from the nucleus and the most easily lost; they determine the element''s chemical properties and how an atom will react, since atoms lose, gain, or share their valence electrons during chemical reactions.'),
    ('Deuterium', 'The isotope of hydrogen whose atoms contain one neutron in addition to one proton and one electron (mass number A = 2); also called heavy hydrogen.'),
    ('Chemical element', 'A pure substance that makes up all other matter and cannot be broken into simpler substances by chemical means; all atoms of an element have the same number of protons (the same atomic number), and each element is represented by a unique one- or two-letter chemical symbol (H for hydrogen, C for carbon, He for helium).'),
    ('Tritium', 'The isotope of hydrogen whose atoms contain two neutrons in addition to one proton and one electron (mass number A = 3).'),
    ('Atom', 'The smallest particle of an element that can take part in a chemical reaction; the word comes from the Greek atomos, meaning uncuttable or indivisible. An atom consists of a tiny, dense, positively charged nucleus (protons and neutrons) surrounded by electrons; a neutral atom has equal numbers of protons and electrons, so the positive and negative charges cancel out.'),
    ('Subatomic particle', 'One of the fundamental particles that make up an atom: the negatively charged electron, the positively charged proton, and the uncharged (zero-charge) neutron. The protons and neutrons reside inside the nucleus; the electrons occupy the space outside the nucleus. An atom is the smallest particle that takes part in chemical reactions, but it can be subdivided into these particles.'),
    ('Electron', 'A negatively charged subatomic particle (relative charge -1, charge -1.59 x 10^-19 coulombs) with a mass of about 5.4858 x 10^-4 amu (9 x 10^-31 kg), roughly 1/2000 the mass of a proton or a neutron. Electrons occupy the space outside the nucleus and contribute almost nothing to the total mass of an atom; the only negatively charged fundamental particle of an atom.'),
    ('Chemical reaction', 'A process in which substances (reactants) are changed into one or more new substances (products); during ordinary chemical reactions atoms are not changed to other elements, and atoms lose, gain, or share their valence electrons.'),
    ('Bohr atomic model', 'An atomic model (1913) in which electrons are arranged in concentric circular orbits around the nucleus. Electrons occupy only certain stable orbits (stationary orbits or shells), each associated with a definite fixed amount of energy, so they are also called energy levels designated K, L, M, N; the energy of a level increases as its distance from the nucleus increases (E1 < E2 < E3 ...); and as long as the electron revolves in a particular orbit it does not lose energy.')
ON CONFLICT (name) DO NOTHING;

-- 4. Links for section 3.5 only.
CREATE TEMP TABLE _chem_g9_u3b_links (concept_name text, subsection_title text) ON COMMIT DROP;

INSERT INTO _chem_g9_u3b_links (concept_name, subsection_title) VALUES
    ('Atom', 'Composition of an Atom and the Isotopes'),
    ('Subatomic particle', 'Composition of an Atom and the Isotopes'),
    ('Proton', 'Composition of an Atom and the Isotopes'),
    ('Neutron', 'Composition of an Atom and the Isotopes'),
    ('Electron', 'Composition of an Atom and the Isotopes'),
    ('Isotope', 'Composition of an Atom and the Isotopes'),
    ('Electron', 'Electrons, Protons and Neutrons'),
    ('Proton', 'Electrons, Protons and Neutrons'),
    ('Neutron', 'Electrons, Protons and Neutrons'),
    ('Subatomic particle', 'Electrons, Protons and Neutrons'),
    ('Electric charge', 'Electrons, Protons and Neutrons'),
    ('Atomic mass unit', 'Electrons, Protons and Neutrons'),
    ('Atomic nucleus', 'Electrons, Protons and Neutrons'),
    ('Atom', 'Electrons, Protons and Neutrons'),
    ('Atomic number (Z)', 'Atomic Number and Mass Number'),
    ('Mass number (A)', 'Atomic Number and Mass Number'),
    ('Proton', 'Atomic Number and Mass Number'),
    ('Neutron', 'Atomic Number and Mass Number'),
    ('Electron', 'Atomic Number and Mass Number'),
    ('Nucleon', 'Atomic Number and Mass Number'),
    ('Chemical element', 'Atomic Number and Mass Number'),
    ('Nuclear symbol', 'Atomic Number and Mass Number'),
    ('Atom', 'Atomic Number and Mass Number'),
    ('Atomic mass', 'Atomic Mass and Isotope'),
    ('Atomic mass unit', 'Atomic Mass and Isotope'),
    ('Isotope', 'Atomic Mass and Isotope'),
    ('Average atomic mass', 'Atomic Mass and Isotope'),
    ('Natural abundance', 'Atomic Mass and Isotope'),
    ('Mass number (A)', 'Atomic Mass and Isotope'),
    ('Radioactivity', 'Atomic Mass and Isotope'),
    ('Deuterium', 'Atomic Mass and Isotope'),
    ('Tritium', 'Atomic Mass and Isotope'),
    ('Neutron', 'Atomic Mass and Isotope'),
    ('Nuclear stability', 'Atomic Mass and Isotope'),
    ('Atom', 'Atomic Mass and Isotope'),
    ('Main energy level', 'Main Energy Levels'),
    ('Principal quantum number', 'Main Energy Levels'),
    ('Bohr atomic model', 'Main Energy Levels'),
    ('Electron', 'Main Energy Levels'),
    ('Atomic nucleus', 'Main Energy Levels'),
    ('Electronic configuration', 'Electronic Configuration on Main Shells'),
    ('Main energy level', 'Electronic Configuration on Main Shells'),
    ('Electron', 'Electronic Configuration on Main Shells'),
    ('Principal quantum number', 'Electronic Configuration on Main Shells'),
    ('Atom', 'Electronic Configuration on Main Shells'),
    ('Valence electron', 'Valence Electrons'),
    ('Electronic configuration', 'Valence Electrons'),
    ('Main energy level', 'Valence Electrons'),
    ('Electron', 'Valence Electrons'),
    ('Atom', 'Valence Electrons'),
    ('Chemical reaction', 'Valence Electrons');

INSERT INTO concept_occurrences (canonical_concept_id, subsection_id)
SELECT cc.id, s.id
FROM _chem_g9_u3b_links l
JOIN canonical_concepts cc ON cc.name = l.concept_name
JOIN subsections s ON s.title = l.subsection_title
JOIN textbook_units tu ON tu.id = s.unit_id
JOIN subjects subj ON subj.id = tu.subject_id
JOIN grades g ON g.id = tu.grade_id
WHERE subj.name = 'Chemistry' AND g.number = 9 AND tu.unit_number = 3
ON CONFLICT (canonical_concept_id, subsection_id) DO NOTHING;

DO $$
DECLARE expected int; actual int;
BEGIN
    SELECT count(*) INTO expected FROM _chem_g9_u3b_links;
    SELECT count(*) INTO actual
    FROM _chem_g9_u3b_links l
    JOIN canonical_concepts cc ON cc.name = l.concept_name
    JOIN subsections s ON s.title = l.subsection_title
    JOIN textbook_units tu ON tu.id = s.unit_id
    JOIN subjects subj ON subj.id = tu.subject_id
    JOIN grades g ON g.id = tu.grade_id
    JOIN concept_occurrences co ON co.canonical_concept_id = cc.id AND co.subsection_id = s.id
    WHERE subj.name = 'Chemistry' AND g.number = 9 AND tu.unit_number = 3;
    IF actual <> expected THEN
        RAISE EXCEPTION 'Chemistry G9 Unit 3 seed 105: expected % links, found % (check subsection titles / concept names)', expected, actual;
    END IF;
END $$;

COMMIT;
