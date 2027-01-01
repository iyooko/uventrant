-- Seed: Chemistry Grade 9, Unit 3 "Structure of the Atom" - part 1 of the concept seed.
-- Unit row + all 20 section/subsection headings, then concepts and links for
-- sections 3.1-3.4 only (printed pages 52-85). Section 3.5 concepts/links are in seed 105.
-- Reuses existing Grade 9 (number = 9) and existing canonical_concepts:
--   Matter, Scientific theory, Scientific method, Mass, Proton, Neutron, Atomic nucleus,
--   Isotope, Electrical discharge, Electric field, Magnetic field, X-rays, Elementary charge,
--   Alpha radiation, Gamma rays, Rutherford atomic model, Rutherford's scattering experiment,
--   Strong nuclear force, Nuclear stability.
-- Excludes people, institutions, and history of the atom as concepts (sections 3.1/3.3.1
-- history is navigational only; no person, scientist, or historical event is inserted).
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

-- 2. All Unit 3 section/subsection headings (textbook section headings without numbers,
--    first printed page). Inserted here so seed 105 and 106 can also run standalone.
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

-- 3. Canonical concepts for sections 3.1-3.4 (reused names such as 'Proton' are skipped
--    via ON CONFLICT DO NOTHING; names are singular and capitalized).
INSERT INTO canonical_concepts (name, description)
VALUES
    ('Atom', 'The smallest particle of an element that can take part in a chemical reaction; the word comes from the Greek atomos, meaning uncuttable or indivisible. An atom consists of a tiny, dense, positively charged nucleus (protons and neutrons) surrounded by electrons; a neutral atom has equal numbers of protons and electrons, so the positive and negative charges cancel out.'),
    ('Subatomic particle', 'One of the fundamental particles that make up an atom: the negatively charged electron, the positively charged proton, and the uncharged (zero-charge) neutron. The protons and neutrons reside inside the nucleus; the electrons occupy the space outside the nucleus. An atom is the smallest particle that takes part in chemical reactions, but it can be subdivided into these particles.'),
    ('Electron', 'A negatively charged subatomic particle (relative charge -1, charge -1.59 x 10^-19 coulombs) with a mass of about 5.4858 x 10^-4 amu (9 x 10^-31 kg), roughly 1/2000 the mass of a proton or a neutron. Electrons occupy the space outside the nucleus and contribute almost nothing to the total mass of an atom; the only negatively charged fundamental particle of an atom.'),
    ('Atomic theory', 'The scientific theory of how we interpret facts about atoms: matter is composed of discrete particles called atoms. The first scientific version (proposed around 1803) regarded the atom as the ultimate, indivisible particle of matter, with all atoms of an element identical; the discoveries of subatomic particles and isotopes later led to the revised Modern Atomic Theory.'),
    ('Modern atomic theory', 'The revised form of atomic theory based on the discoveries of subatomic particles and isotopes. Its postulates: elements are made of small particles called atoms; atoms cannot be created or destroyed during ordinary chemical reactions; all atoms of the same element have the same atomic number but may vary in mass number due to the presence of different isotopes; atoms of different elements are different; and atoms combine in small whole-number ratios to form compounds.'),
    ('Scientific law', 'A statement, based on repeated experiments or observations, that describes or predicts a range of natural phenomena but does not explain why the phenomenon exists (the explanation is a scientific theory); a general statement verified many times under many conditions, considered the highest form of scientific knowledge and generally supposed to be unbreakable.'),
    ('Chemical law', 'A law of nature relevant to chemistry, such as the law of conservation of mass, the law of definite proportions, and the law of multiple proportions.'),
    ('Chemical reaction', 'A process in which substances (reactants) are changed into one or more new substances (products); during ordinary chemical reactions atoms are not changed to other elements, and atoms lose, gain, or share their valence electrons.'),
    ('Chemical element', 'A pure substance that makes up all other matter and cannot be broken into simpler substances by chemical means; all atoms of an element have the same number of protons (the same atomic number), and each element is represented by a unique one- or two-letter chemical symbol (H for hydrogen, C for carbon, He for helium).'),
    ('Chemical compound', 'A substance formed when atoms of two or more different elements combine in small whole-number ratios; every chemical compound contains fixed and constant proportions (by mass) of its constituent elements, regardless of the amount of the compound.'),
    ('Law of conservation of mass', 'Also called the Law of Indestructibility of Matter: in any given system that is closed to the transfer of matter in and out, the amount of matter stays unchanged; during any chemical change the total mass of the products remains equal to the total mass of the reactants, because mass is neither created nor destroyed in chemical reactions.'),
    ('Law of definite proportions', 'Also called Proust''s Law or the Law of Constant Composition: every chemical compound contains fixed and constant proportions (by mass) of its constituent elements, whatever the amount of the compound; for example, water always contains hydrogen and oxygen in a 1:8 ratio by weight, whether the sample is 2 g or 54 g.'),
    ('Law of multiple proportions', 'When two different compounds are formed from the same two elements, the masses of one element that react with a fixed mass of the other are in a ratio of small whole numbers; for example, the masses of oxygen in carbon monoxide (CO) and carbon dioxide (CO2) that combine with 1.00 g of carbon are in the ratio 1:2.'),
    ('Cathode-ray tube', 'The Crookes discharge tube: a glass tube from which most of the air has been evacuated, with two metal plates (electrodes) sealed at both ends and connected to the terminals of a high-voltage source. The electrode connected to the positive terminal is the anode, the one connected to the negative terminal the cathode; at low pressure (about 0.0001 mm Hg) the electric discharge through the gas produces cathode rays.'),
    ('Cathode ray', 'A stream of negatively charged particles (electrons) emitted from the cathode of a discharge tube at low pressure. Cathode rays travel in straight lines and cast sharp shadows, possess particle nature (they rotate a light paddle wheel), bend toward the positive plate in an electric field and are deflected by a magnetic field, ionise gases, penetrate thin metal foils, produce X-rays on striking metals such as tungsten, make a ZnS screen fluoresce, and their properties are independent of the electrodes and the gas in the tube (constant charge/mass ratio of 1.76 x 10^8 C/g).'),
    ('Anode ray', 'Also called canal rays: a stream of positively charged gaseous ions that emanates from the anode and passes through the perforations in a perforated cathode, formed when the electrons of cathode rays collide with the remaining gas molecules and knock electrons out of them. Anode rays travel in straight lines, consist of material particles, are deflected in electric and magnetic fields opposite to cathode rays, and their charge-to-mass ratio depends on the nature of the gas in the tube.'),
    ('Plum pudding model', 'An atomic model (1904) in which the electrons were embedded in a uniform sphere of positive charge, like the seeds of a watermelon, so that the atom is electrically neutral. It successfully explained the electrical neutrality of the atom but failed to explain how the positively charged particles are shielded from the negatively charged electrons without getting neutralized.'),
    ('Bohr atomic model', 'An atomic model (1913) in which electrons are arranged in concentric circular orbits around the nucleus. Electrons occupy only certain stable orbits (stationary orbits or shells), each associated with a definite fixed amount of energy, so they are also called energy levels designated K, L, M, N; the energy of a level increases as its distance from the nucleus increases (E1 < E2 < E3 ...); and as long as the electron revolves in a particular orbit it does not lose energy.')
ON CONFLICT (name) DO NOTHING;

-- 4. Links for sections 3.1-3.4 only.
CREATE TEMP TABLE _chem_g9_u3a_links (concept_name text, subsection_title text) ON COMMIT DROP;

INSERT INTO _chem_g9_u3a_links (concept_name, subsection_title) VALUES
    ('Matter', 'Historical Development of the Atomic Theories of Matter'),
    ('Scientific theory', 'Historical Development of the Atomic Theories of Matter'),
    ('Atom', 'Historical Development of the Atomic Theories of Matter'),
    ('Scientific law', 'Fundamental Laws of Chemical Reactions'),
    ('Chemical law', 'Fundamental Laws of Chemical Reactions'),
    ('Law of conservation of mass', 'The Law of Conservation of Mass'),
    ('Chemical reaction', 'The Law of Conservation of Mass'),
    ('Mass', 'The Law of Conservation of Mass'),
    ('Law of definite proportions', 'The Law of Definite Proportions'),
    ('Chemical compound', 'The Law of Definite Proportions'),
    ('Chemical element', 'The Law of Definite Proportions'),
    ('Law of multiple proportions', 'The Law of Multiple Proportions'),
    ('Chemical compound', 'The Law of Multiple Proportions'),
    ('Atomic theory', 'Atomic Theory'),
    ('Scientific theory', 'Atomic Theory'),
    ('Scientific method', 'Atomic Theory'),
    ('Atomic theory', 'Dalton''s Atomic Theory'),
    ('Atom', 'Dalton''s Atomic Theory'),
    ('Chemical element', 'Dalton''s Atomic Theory'),
    ('Law of definite proportions', 'Dalton''s Atomic Theory'),
    ('Modern atomic theory', 'Modern Atomic Theory'),
    ('Atomic theory', 'Modern Atomic Theory'),
    ('Subatomic particle', 'Modern Atomic Theory'),
    ('Isotope', 'Modern Atomic Theory'),
    ('Atom', 'Modern Atomic Theory'),
    ('Subatomic particle', 'Discoveries of the Fundamental Subatomic Particles and the Atomic Nucleus'),
    ('Atomic nucleus', 'Discoveries of the Fundamental Subatomic Particles and the Atomic Nucleus'),
    ('Proton', 'Discoveries of the Fundamental Subatomic Particles and the Atomic Nucleus'),
    ('Electron', 'Discoveries of the Fundamental Subatomic Particles and the Atomic Nucleus'),
    ('Neutron', 'Discoveries of the Fundamental Subatomic Particles and the Atomic Nucleus'),
    ('Atom', 'Discoveries of the Fundamental Subatomic Particles and the Atomic Nucleus'),
    ('Proton', 'Discovery of the Proton'),
    ('Anode ray', 'Discovery of the Proton'),
    ('Cathode-ray tube', 'Discovery of the Proton'),
    ('Cathode ray', 'Discovery of the Proton'),
    ('Electrical discharge', 'Discovery of the Proton'),
    ('Electron', 'Discovery of the Electron'),
    ('Cathode ray', 'Discovery of the Electron'),
    ('Cathode-ray tube', 'Discovery of the Electron'),
    ('Electric field', 'Discovery of the Electron'),
    ('Magnetic field', 'Discovery of the Electron'),
    ('X-rays', 'Discovery of the Electron'),
    ('Elementary charge', 'Discovery of the Electron'),
    ('Plum pudding model', 'Discovery of the Electron'),
    ('Atomic nucleus', 'Discovery of the Nucleus'),
    ('Rutherford''s scattering experiment', 'Discovery of the Nucleus'),
    ('Rutherford atomic model', 'Discovery of the Nucleus'),
    ('Alpha radiation', 'Discovery of the Nucleus'),
    ('Strong nuclear force', 'Discovery of the Nucleus'),
    ('Nuclear stability', 'Discovery of the Nucleus'),
    ('Bohr atomic model', 'Discovery of the Nucleus'),
    ('Atom', 'Discovery of the Nucleus'),
    ('Electron', 'Discovery of the Nucleus'),
    ('Proton', 'Discovery of the Nucleus'),
    ('Neutron', 'Discovery of the Nucleus'),
    ('Neutron', 'Discovery of the Neutron'),
    ('Alpha radiation', 'Discovery of the Neutron'),
    ('Gamma rays', 'Discovery of the Neutron'),
    ('Atomic nucleus', 'Discovery of the Neutron'),
    ('Proton', 'Discovery of the Neutron'),
    ('Electric field', 'Discovery of the Neutron');

INSERT INTO concept_occurrences (canonical_concept_id, subsection_id)
SELECT cc.id, s.id
FROM _chem_g9_u3a_links l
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
    SELECT count(*) INTO expected FROM _chem_g9_u3a_links;
    SELECT count(*) INTO actual
    FROM _chem_g9_u3a_links l
    JOIN canonical_concepts cc ON cc.name = l.concept_name
    JOIN subsections s ON s.title = l.subsection_title
    JOIN textbook_units tu ON tu.id = s.unit_id
    JOIN subjects subj ON subj.id = tu.subject_id
    JOIN grades g ON g.id = tu.grade_id
    JOIN concept_occurrences co ON co.canonical_concept_id = cc.id AND co.subsection_id = s.id
    WHERE subj.name = 'Chemistry' AND g.number = 9 AND tu.unit_number = 3;
    IF actual <> expected THEN
        RAISE EXCEPTION 'Chemistry G9 Unit 3 seed 104: expected % links, found % (check subsection titles / concept names)', expected, actual;
    END IF;
END $$;

COMMIT;
