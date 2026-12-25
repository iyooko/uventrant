-- Seed: Physics Grade 11, Unit 7 "Nuclear Physics" (Part 1: Sections 7.1-7.2, pp. 288-310).
-- Requires seed 045 (creates Physics/Grade 11).
-- Reuses existing canonical_concepts: 'Marie Curie', 'Gamma rays'.
-- Concepts are verbatim/near-verbatim textbook definitions.
-- Idempotent script. Follows the pattern of seeds 024/026/027/029.
-- Safety: aborts (and rolls back) if any link fails to resolve.

BEGIN;

-- 1. Unit 7 row.
INSERT INTO textbook_units (subject_id, grade_id, unit_number, title)
SELECT
    (SELECT id FROM subjects WHERE name = 'Physics'),
    (SELECT id FROM grades WHERE number = 11),
    7,
    'Nuclear Physics'
ON CONFLICT (subject_id, grade_id, unit_number) DO NOTHING;

UPDATE textbook_units
SET title = 'Nuclear Physics'
WHERE subject_id = (SELECT id FROM subjects WHERE name = 'Physics')
  AND grade_id = (SELECT id FROM grades WHERE number = 11)
  AND unit_number = 7;

-- 2. Subsections (all 5 exact headings without numbers, first printed page).
INSERT INTO subsections (unit_id, title, page_number, body_read)
SELECT
    (SELECT id FROM textbook_units
     WHERE subject_id = (SELECT id FROM subjects WHERE name = 'Physics')
       AND grade_id = (SELECT id FROM grades WHERE number = 11)
       AND unit_number = 7),
    v.title, v.page_number, true
FROM (VALUES
    ('The nucleus', 288),
    ('Radioactivity', 299),
    ('Use of nuclear radiation', 312),
    ('Nuclear Reaction and Energy Production', 316),
    ('Safety Rules Against Hazards of Nuclear Radiation', 323)
) AS v(title, page_number)
ON CONFLICT (unit_id, title) DO NOTHING;

-- 3. Canonical concepts (reused names are skipped via ON CONFLICT DO NOTHING).
INSERT INTO canonical_concepts (name, description)
VALUES
    ('Atomic nucleus', 'The tiny, dense central core of an atom containing positively charged protons and electrically neutral neutrons (nucleons), holding over 99.9% of the atom''s mass in less than 0.01% of its volume.'),
    ('Nucleon', 'Collective name for protons and neutrons found inside an atomic nucleus.'),
    ('Mass number (A)', 'The sum of the number of protons and neutrons in a nucleus (A = Z + N).'),
    ('Atomic number (Z)', 'The number of protons in the nucleus of an atom (also equal to the number of electrons in a neutral atom).'),
    ('Nuclear radius', 'Estimated spherical radius of a nucleus: R = R0 * A^(1/3), where R0 = 1.2 fm (1 fm = 10^-15 m) and A is the mass number.'),
    ('Isotope', 'Atoms of the same element having the same number of protons (Z) but different numbers of neutrons (N), so they share chemical properties but differ in mass.'),
    ('Rutherford''s scattering experiment', '1909 gold-foil experiment by Geiger and Marsden under Rutherford firing alpha particles at thin gold foil; most passed undeflected while very few deflected back, proving a tiny massive positive nucleus.'),
    ('Rutherford atomic model', '1911 solar-system model in which electrons orbit a tiny positive nucleus in circular paths; failed to explain atomic stability against radiative collapse.'),
    ('Proton', 'Positively charged nucleon (+1.602 x 10^-19 C, mass 1.0072766 u) named by Rutherford in 1920.'),
    ('Neutron', 'Electrically neutral nucleon (mass 1.0086654 u, slightly greater than proton) discovered by James Chadwick in 1932 using beryllium bombardment.'),
    ('Strong nuclear force', 'A very short-range (~10^-15 m) attractive fundamental force acting between nucleons (protons and neutrons) that overcomes electrostatic repulsion to hold the nucleus together.'),
    ('Weak nuclear force', 'An even shorter-range fundamental force acting inside individual nucleons, responsible for beta radioactive decay by transforming neutrons and protons.'),
    ('Mass defect', 'The difference between the sum of individual free nucleon masses and the actual mass of the nucleus: delta m = Z m_p + (A - Z) m_n - M.'),
    ('Nuclear binding energy', 'The minimum energy required to disassemble a nucleus completely into its constituent nucleons (or energy liberated on forming it): BE = delta m * c^2 = [Z m_p + (A - Z) m_n - M] * 931.1 MeV (per textbook).'),
    ('Binding energy per nucleon', 'The average energy required to remove an individual nucleon from a nucleus: BEN = BE / A (peaks near iron-56 at 8.8 MeV/nucleon).'),
    ('Nuclear stability', 'Determined by binding energy per nucleon—nuclear attraction minus disruptive electrostatic repulsion; peaks at Fe-56 and decreases for heavier nuclei.'),
    ('Radioactivity', 'The spontaneous disintegration of unstable atomic nuclei (radioisotopes) into more energetically stable nuclei, emitting radiation. Discovered by Henri Becquerel in 1896.'),
    ('Marie Curie', 'Pioneering physicist and chemist who won the 1903 Nobel Prize in Physics for radioactivity and the 1911 Nobel Prize for discovering polonium and radium.'),
    ('Alpha radiation', 'Emission of alpha particles (helium-4 nuclei: 2 protons and 2 neutrons). Decreases atomic number Z by 2 and mass number A by 4. Highest ionizing power, lowest penetrating power.'),
    ('Beta radiation', 'Emission of energetic electrons (beta-minus, accompanied by antineutrino; Z increases by 1) or positrons (beta-plus; Z decreases by 1) from unstable nuclei via the weak nuclear force.'),
    ('Gamma rays', 'High-energy, high-frequency electromagnetic radiation with no charge and no mass, usually accompanying alpha or beta decay. Least ionizing power and highest penetrating power.'),
    ('Ionizing radiation', 'Radiation (alpha, beta, gamma) capable of removing electrons from atoms/molecules, creating ions and free radicals that can damage or mutate cellular DNA.'),
    ('Absorbed dose', 'Energy deposited by ionizing radiation per unit mass of matter or tissue. Units: gray (1 Gy = 1 J/kg), rad (0.01 Gy), and sievert (Sv, equivalent biological effect).'),
    ('Radiation detector', 'A device that measures the ionization produced by nuclear radiations interacting with matter.'),
    ('Scintillator', 'A phosphor detector that emits fluorescence (visible/UV light) when struck by high-energy radiation, measured via a photomultiplier tube (PMT); can distinguish alpha, beta, and gamma.'),
    ('Geiger counter', 'Also called Geiger-Muller tube: a gas-filled chamber detector that measures ionization current pulses (clicks/mSv) from alpha, beta, and gamma radiation, though it cannot differentiate types.'),
    ('Activity (radioactive decay rate)', 'The number of nuclear decays per second: A = |delta N / delta t| = lambda * N. SI unit: becquerel (1 Bq = 1 decay/s); also curie (1 Ci = 3.7 x 10^10 Bq).'),
    ('Decay constant', 'The probability per unit time that a radioactive nucleus will decay (lambda, SI unit s^-1), governing exponential decay N(t) = N0 e^(-lambda t).'),
    ('Half-life', 'The time (t_1/2) for half of the original radioactive nuclei in a sample to decay: t_1/2 = ln(2)/lambda = 0.693/lambda, leaving N = N0 * 2^(-n) after n half-lives.')
ON CONFLICT (name) DO NOTHING;

-- 4. Links.
CREATE TEMP TABLE _g11_u7a_links (concept_name text, subsection_title text) ON COMMIT DROP;

INSERT INTO _g11_u7a_links (concept_name, subsection_title) VALUES
    ('Atomic nucleus', 'The nucleus'),
    ('Nucleon', 'The nucleus'),
    ('Mass number (A)', 'The nucleus'),
    ('Atomic number (Z)', 'The nucleus'),
    ('Nuclear radius', 'The nucleus'),
    ('Isotope', 'The nucleus'),
    ('Rutherford''s scattering experiment', 'The nucleus'),
    ('Rutherford atomic model', 'The nucleus'),
    ('Proton', 'The nucleus'),
    ('Neutron', 'The nucleus'),
    ('Strong nuclear force', 'The nucleus'),
    ('Weak nuclear force', 'The nucleus'),
    ('Mass defect', 'The nucleus'),
    ('Nuclear binding energy', 'The nucleus'),
    ('Binding energy per nucleon', 'The nucleus'),
    ('Nuclear stability', 'The nucleus'),
    ('Radioactivity', 'Radioactivity'),
    ('Marie Curie', 'Radioactivity'),
    ('Alpha radiation', 'Radioactivity'),
    ('Beta radiation', 'Radioactivity'),
    ('Gamma rays', 'Radioactivity'),
    ('Ionizing radiation', 'Radioactivity'),
    ('Absorbed dose', 'Radioactivity'),
    ('Radiation detector', 'Radioactivity'),
    ('Scintillator', 'Radioactivity'),
    ('Geiger counter', 'Radioactivity'),
    ('Activity (radioactive decay rate)', 'Radioactivity'),
    ('Decay constant', 'Radioactivity'),
    ('Half-life', 'Radioactivity');

INSERT INTO concept_occurrences (canonical_concept_id, subsection_id)
SELECT cc.id, s.id
FROM _g11_u7a_links l
JOIN canonical_concepts cc ON cc.name = l.concept_name
JOIN subsections s ON s.title = l.subsection_title
JOIN textbook_units tu ON tu.id = s.unit_id
JOIN subjects subj ON subj.id = tu.subject_id
JOIN grades g ON g.id = tu.grade_id
WHERE subj.name = 'Physics' AND g.number = 11 AND tu.unit_number = 7
ON CONFLICT (canonical_concept_id, subsection_id) DO NOTHING;

DO $$
DECLARE expected int; actual int;
BEGIN
    SELECT count(*) INTO expected FROM _g11_u7a_links;
    SELECT count(*) INTO actual
    FROM _g11_u7a_links l
    JOIN canonical_concepts cc ON cc.name = l.concept_name
    JOIN subsections s ON s.title = l.subsection_title
    JOIN textbook_units tu ON tu.id = s.unit_id
    JOIN subjects subj ON subj.id = tu.subject_id
    JOIN grades g ON g.id = tu.grade_id
    JOIN concept_occurrences co ON co.canonical_concept_id = cc.id AND co.subsection_id = s.id
    WHERE subj.name = 'Physics' AND g.number = 11 AND tu.unit_number = 7;
    IF actual <> expected THEN
        RAISE EXCEPTION 'G11 Unit 7 seed 063: expected % links, found % (check subsection titles / concept names)', expected, actual;
    END IF;
END $$;

COMMIT;
