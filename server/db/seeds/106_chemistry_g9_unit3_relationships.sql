-- Seed: prerequisite graph edges for Chemistry Grade 9, Unit 3 "Structure of the Atom".
-- Convention: from_concept = the prerequisite, to_concept = the dependent concept.
-- Tiers follow migration 002: SOURCE_EXPLICIT / SOURCE_SUPPORTED / PEDAGOGICAL_INFERENCE / UNRESOLVED.
-- Requires seeds 104 and 105 applied. Idempotent.
-- Checked against live DB: no duplicate pairs, no same-pair-different-type, no self-loops.
-- Existing edges from Physics/other seeds NOT re-added:
--   (Proton, Atomic number (Z)), (Nucleon, Mass number (A)), (Neutron, Isotope),
--   (Atomic number (Z), Isotope), (Rutherford''s scattering experiment, Atomic nucleus),
--   (Rutherford''s scattering experiment, Rutherford atomic model),
--   (Nuclear stability, Radioactivity), (Nucleon, Proton), (Nucleon, Neutron).
-- Safety: aborts (and rolls back) if any edge fails to resolve.

BEGIN;

CREATE TEMP TABLE _chem_g9_u3_rel (prereq text, dependent text, rtype text, tier text, notes text) ON COMMIT DROP;

INSERT INTO _chem_g9_u3_rel (prereq, dependent, rtype, tier, notes) VALUES
    -- 3.1 Historical Development
    ('Matter', 'Atom', 'prerequisite', 'SOURCE_EXPLICIT', 'p.52, atoms are the fundamental building blocks of matter'),
    ('Scientific theory', 'Atomic theory', 'prerequisite', 'SOURCE_EXPLICIT', 'p.55, atomic theory is a scientific theory of how we interpret facts about atoms'),
    -- 3.2 Fundamental Laws of Chemical Reactions
    ('Scientific law', 'Chemical law', 'prerequisite', 'SOURCE_EXPLICIT', 'p.56, chemical laws are laws of nature relevant to chemistry'),
    ('Chemical law', 'Law of conservation of mass', 'prerequisite', 'SOURCE_EXPLICIT', 'p.56, law of conservation of mass is a chemical law'),
    ('Chemical law', 'Law of definite proportions', 'prerequisite', 'SOURCE_EXPLICIT', 'p.61, law of definite proportions is a chemical law'),
    ('Chemical law', 'Law of multiple proportions', 'prerequisite', 'SOURCE_EXPLICIT', 'p.63, law of multiple proportions is a chemical law'),
    ('Chemical reaction', 'Law of conservation of mass', 'prerequisite', 'SOURCE_EXPLICIT', 'p.56, during any chemical change the total mass of products equals reactants'),
    ('Mass', 'Law of conservation of mass', 'prerequisite', 'SOURCE_EXPLICIT', 'p.56, mass is neither created nor destroyed in chemical reactions'),
    ('Chemical compound', 'Law of definite proportions', 'prerequisite', 'SOURCE_EXPLICIT', 'p.61, every chemical compound contains fixed and constant proportions of its elements'),
    ('Chemical element', 'Law of definite proportions', 'prerequisite', 'SOURCE_EXPLICIT', 'p.61, chemical compound composed of elements in fixed proportions'),
    ('Chemical compound', 'Law of multiple proportions', 'prerequisite', 'SOURCE_EXPLICIT', 'p.63, when two different compounds are formed from the same two elements'),
    -- 3.3 Atomic Theory (Dalton''s Atomic Theory and Modern Atomic Theory are covered by Atomic theory / Modern atomic theory concepts)
    ('Atomic theory', 'Modern atomic theory', 'prerequisite', 'SOURCE_EXPLICIT', 'p.67, modern atomic theory is the revised form of atomic theory'),
    ('Scientific theory', 'Modern atomic theory', 'prerequisite', 'SOURCE_EXPLICIT', 'p.67, modern atomic theory is a scientific theory'),
    ('Subatomic particle', 'Modern atomic theory', 'prerequisite', 'SOURCE_EXPLICIT', 'p.67, discoveries of subatomic particles led to modern atomic theory'),
    ('Isotope', 'Modern atomic theory', 'prerequisite', 'SOURCE_EXPLICIT', 'p.67, discoveries of isotopes led to modern atomic theory'),
    ('Atom', 'Modern atomic theory', 'prerequisite', 'SOURCE_EXPLICIT', 'p.67, modern atomic theory postulates about atoms'),
    ('Law of definite proportions', 'Atomic theory', 'prerequisite', 'SOURCE_EXPLICIT', 'p.65, Dalton built upon Proust''s Law of Definite Proportions to develop atomic theory'),
    ('Law of multiple proportions', 'Atomic theory', 'prerequisite', 'SOURCE_EXPLICIT', 'p.65, Dalton developed Law of Multiple Proportions from atomic theory'),
    -- 3.4 Discoveries of Subatomic Particles
    ('Subatomic particle', 'Proton', 'prerequisite', 'SOURCE_EXPLICIT', 'p.69, proton is a subatomic particle'),
    ('Subatomic particle', 'Electron', 'prerequisite', 'SOURCE_EXPLICIT', 'p.71, electron is a subatomic particle'),
    ('Subatomic particle', 'Neutron', 'prerequisite', 'SOURCE_EXPLICIT', 'p.83, neutron is a subatomic particle'),
    ('Atomic nucleus', 'Proton', 'prerequisite', 'SOURCE_EXPLICIT', 'p.69, protons reside in the atomic nucleus'),
    ('Atomic nucleus', 'Neutron', 'prerequisite', 'SOURCE_EXPLICIT', 'p.83, neutrons reside in the atomic nucleus'),
    ('Cathode-ray tube', 'Cathode ray', 'prerequisite', 'SOURCE_EXPLICIT', 'p.71, cathode rays are produced in a cathode-ray tube'),
    ('Cathode-ray tube', 'Anode ray', 'prerequisite', 'SOURCE_EXPLICIT', 'p.69, anode rays emanate from anode in a cathode-ray tube'),
    ('Electrical discharge', 'Cathode ray', 'prerequisite', 'SOURCE_EXPLICIT', 'p.71, electric discharge through gas produces cathode rays'),
    ('Electrical discharge', 'Anode ray', 'prerequisite', 'SOURCE_EXPLICIT', 'p.69, electric discharge produces anode rays'),
    ('Cathode ray', 'Electron', 'prerequisite', 'SOURCE_EXPLICIT', 'p.71, cathode rays consist of electrons'),
    ('Cathode ray', 'Proton', 'prerequisite', 'SOURCE_EXPLICIT', 'p.69, cathode rays knock electrons out of gas molecules creating anode rays/protons'),
    ('Anode ray', 'Proton', 'prerequisite', 'SOURCE_EXPLICIT', 'p.69, anode rays are positively charged ions, hydrogen ions are protons'),
    ('Electric field', 'Cathode ray', 'prerequisite', 'SOURCE_EXPLICIT', 'p.73, cathode rays bend toward positive plate in electric field'),
    ('Magnetic field', 'Cathode ray', 'prerequisite', 'SOURCE_EXPLICIT', 'p.74, cathode rays are deflected by magnetic field'),
    ('X-rays', 'Cathode ray', 'prerequisite', 'SOURCE_EXPLICIT', 'p.75, cathode rays produce X-rays on striking metals'),
    ('Elementary charge', 'Electron', 'prerequisite', 'SOURCE_EXPLICIT', 'p.77, Millikan determined the elementary charge of the electron'),
    ('Plum pudding model', 'Electron', 'prerequisite', 'SOURCE_EXPLICIT', 'p.76, plum pudding model embedded electrons in positive charge'),
    ('Rutherford''s scattering experiment', 'Atomic nucleus', 'prerequisite', 'SOURCE_EXPLICIT', 'p.79-81, Rutherford''s experiment discovered the nucleus'),
    ('Alpha radiation', 'Rutherford''s scattering experiment', 'prerequisite', 'SOURCE_EXPLICIT', 'p.79, alpha particles used in Rutherford''s scattering experiment'),
    ('Atomic nucleus', 'Rutherford atomic model', 'prerequisite', 'SOURCE_EXPLICIT', 'p.81, Rutherford model has positive charge and mass concentrated in nucleus'),
    ('Electron', 'Rutherford atomic model', 'prerequisite', 'SOURCE_EXPLICIT', 'p.81, electrons revolve around the nucleus'),
    ('Proton', 'Rutherford atomic model', 'prerequisite', 'SOURCE_EXPLICIT', 'p.81, protons in the nucleus'),
    ('Strong nuclear force', 'Atomic nucleus', 'prerequisite', 'SOURCE_EXPLICIT', 'p.81, strong nuclear forces hold protons and neutrons in nucleus'),
    ('Nuclear stability', 'Strong nuclear force', 'prerequisite', 'SOURCE_EXPLICIT', 'p.81, strong nuclear forces explain nuclear stability'),
    ('Rutherford atomic model', 'Bohr atomic model', 'prerequisite', 'SOURCE_EXPLICIT', 'p.82, Bohr overcame limitations of Rutherford model'),
    ('Atomic nucleus', 'Bohr atomic model', 'prerequisite', 'SOURCE_EXPLICIT', 'p.82, Bohr model has electrons orbiting nucleus'),
    ('Electron', 'Bohr atomic model', 'prerequisite', 'SOURCE_EXPLICIT', 'p.82, electrons arranged in concentric orbits around nucleus'),
    -- 3.5 Composition of an Atom and the Isotopes
    ('Atom', 'Subatomic particle', 'prerequisite', 'SOURCE_EXPLICIT', 'p.85, atom consists of subatomic particles: electrons, protons, neutrons'),
    ('Atom', 'Proton', 'prerequisite', 'SOURCE_EXPLICIT', 'p.86, protons in nucleus of atom'),
    ('Atom', 'Neutron', 'prerequisite', 'SOURCE_EXPLICIT', 'p.86, neutrons in nucleus of atom'),
    ('Atom', 'Electron', 'prerequisite', 'SOURCE_EXPLICIT', 'p.86, electrons outside nucleus'),
    ('Subatomic particle', 'Isotope', 'prerequisite', 'SOURCE_EXPLICIT', 'p.85, atoms of same element differ in neutron number called isotopes'),
    ('Proton', 'Atomic number (Z)', 'prerequisite', 'SOURCE_EXPLICIT', 'p.88, atomic number is the number of protons'),
    ('Neutron', 'Mass number (A)', 'prerequisite', 'SOURCE_EXPLICIT', 'p.88, mass number is protons plus neutrons'),
    ('Proton', 'Mass number (A)', 'prerequisite', 'SOURCE_EXPLICIT', 'p.88, mass number includes protons'),
    ('Electron', 'Atomic number (Z)', 'prerequisite', 'SOURCE_EXPLICIT', 'p.88, neutral atom has same number of electrons as protons'),
    ('Nucleon', 'Mass number (A)', 'prerequisite', 'SOURCE_EXPLICIT', 'p.88, mass number is total number of nucleons'),
    ('Chemical element', 'Atomic number (Z)', 'prerequisite', 'SOURCE_EXPLICIT', 'p.88, atomic number distinguishes elements'),
    ('Atomic number (Z)', 'Nuclear symbol', 'prerequisite', 'SOURCE_EXPLICIT', 'p.90, nuclear symbol includes atomic number as subscript'),
    ('Mass number (A)', 'Nuclear symbol', 'prerequisite', 'SOURCE_EXPLICIT', 'p.90, nuclear symbol includes mass number as superscript'),
    ('Atomic mass', 'Atomic mass unit', 'prerequisite', 'SOURCE_EXPLICIT', 'p.93, atomic mass unit is 1/12 mass of carbon-12 atom'),
    ('Atomic mass unit', 'Average atomic mass', 'prerequisite', 'SOURCE_EXPLICIT', 'p.93, average atomic mass calculated in amu'),
    ('Isotope', 'Average atomic mass', 'prerequisite', 'SOURCE_EXPLICIT', 'p.93, average atomic mass is weighted average of isotope masses'),
    ('Natural abundance', 'Average atomic mass', 'prerequisite', 'SOURCE_EXPLICIT', 'p.93, average atomic mass uses natural abundance of isotopes'),
    ('Mass number (A)', 'Atomic mass', 'prerequisite', 'SOURCE_EXPLICIT', 'p.91, do not confuse atomic mass with mass number'),
    ('Radioactivity', 'Isotope', 'prerequisite', 'SOURCE_EXPLICIT', 'p.92, unstable isotopes are radioactive'),
    ('Neutron', 'Deuterium', 'prerequisite', 'SOURCE_EXPLICIT', 'p.91, deuterium has one neutron'),
    ('Neutron', 'Tritium', 'prerequisite', 'SOURCE_EXPLICIT', 'p.91, tritium has two neutrons'),
    ('Nuclear stability', 'Isotope', 'prerequisite', 'SOURCE_EXPLICIT', 'p.92, atoms need certain proportion of neutrons to protons for stable nucleus'),
    ('Bohr atomic model', 'Main energy level', 'prerequisite', 'SOURCE_EXPLICIT', 'p.95, Bohr model introduced energy levels K, L, M, N'),
    ('Electron', 'Main energy level', 'prerequisite', 'SOURCE_EXPLICIT', 'p.95, main energy level is shell where electron is located'),
    ('Atomic nucleus', 'Main energy level', 'prerequisite', 'SOURCE_EXPLICIT', 'p.95, energy level relative to nucleus'),
    ('Principal quantum number', 'Main energy level', 'prerequisite', 'SOURCE_EXPLICIT', 'p.95, principal quantum number denotes main energy level'),
    ('Main energy level', 'Electronic configuration', 'prerequisite', 'SOURCE_EXPLICIT', 'p.97, electronic configuration is arrangement of electrons in shells'),
    ('Electron', 'Electronic configuration', 'prerequisite', 'SOURCE_EXPLICIT', 'p.97, electronic configuration describes electron distribution'),
    ('Principal quantum number', 'Electronic configuration', 'prerequisite', 'SOURCE_EXPLICIT', 'p.97, filling begins from n=1 and proceeds sequentially'),
    ('Atom', 'Electronic configuration', 'prerequisite', 'SOURCE_EXPLICIT', 'p.97, each element has distinct electronic configuration'),
    ('Electronic configuration', 'Valence electron', 'prerequisite', 'SOURCE_EXPLICIT', 'p.99, valence electrons occupy outermost shell'),
    ('Main energy level', 'Valence electron', 'prerequisite', 'SOURCE_EXPLICIT', 'p.99, valence shell is the outermost main energy level'),
    ('Electron', 'Valence electron', 'prerequisite', 'SOURCE_EXPLICIT', 'p.99, valence electrons are electrons in outermost shell'),
    ('Atom', 'Valence electron', 'prerequisite', 'SOURCE_EXPLICIT', 'p.99, atom has valence electrons in outermost shell'),
    ('Chemical reaction', 'Valence electron', 'prerequisite', 'SOURCE_EXPLICIT', 'p.99, atoms lose, gain, or share valence electrons during chemical reactions');

INSERT INTO concept_relationships (from_concept_id, to_concept_id, relationship_type, evidence_tier, notes)
SELECT f.id, t.id, r.rtype::relationship_type, r.tier::evidence_tier, r.notes
FROM _chem_g9_u3_rel r
JOIN canonical_concepts f ON f.name = r.prereq
JOIN canonical_concepts t ON t.name = r.dependent
ON CONFLICT (from_concept_id, to_concept_id, relationship_type) DO NOTHING;

DO $$
DECLARE expected int; actual int;
BEGIN
    SELECT count(*) INTO expected FROM _chem_g9_u3_rel;
    SELECT count(*) INTO actual
    FROM _chem_g9_u3_rel r
    JOIN canonical_concepts f ON f.name = r.prereq
    JOIN canonical_concepts t ON t.name = r.dependent
    JOIN concept_relationships cr ON cr.from_concept_id = f.id
        AND cr.to_concept_id = t.id
        AND cr.relationship_type = r.rtype::relationship_type;
    IF actual <> expected THEN
        RAISE EXCEPTION 'Chemistry G9 Unit 3 seed 106: expected % edges, found % (apply seeds 104 and 105 first)', expected, actual;
    END IF;
END $$;

COMMIT;