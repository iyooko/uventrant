-- Seed: Physics Grade 11, Unit 7 "Nuclear Physics" (Part 2: Sections 7.3-7.5, pp. 312-324).
-- Requires seed 063 (creates Unit 7 and subsections).
-- Concepts are verbatim/near-verbatim textbook definitions.
-- Idempotent script. Follows the pattern of seeds 024/026/027/029.
-- Safety: aborts (and rolls back) if any link fails to resolve.

BEGIN;

-- 1. Canonical concepts.
INSERT INTO canonical_concepts (name, description)
VALUES
    ('Nuclear medicine', 'Medical use of radioactive material inside the body to diagnose organ/tissue function or destroy damaged/diseased tissue.'),
    ('Radioactive tracer', 'A radioactive material injected, swallowed, or inhaled so radiation detectors can image how organs absorb or react to it.'),
    ('Positron Emission Tomography (PET)', 'A nuclear medicine imaging scan using positron-emitting tracers to show cellular activity and diagnose cancer, heart disease, and brain disorders.'),
    ('Radiation therapy', 'Cancer treatment using high-energy radiation to break DNA in rapidly dividing cancer cells: external beam (teletherapy, e.g. cobalt-60) or internal (brachytherapy and systemic therapy, e.g. iodine-131).'),
    ('Radioactive dating', 'A technique using naturally occurring radioactivity (parent/daughter isotope ratios and half-life) to determine ages of artifacts and fossils, e.g., carbon-14 dating (up to ~50-60k years) and argon-argon dating (Lucy/Dinikenesh: 3.18 million years).'),
    ('Nuclear reaction', 'A process in which one or more nuclides are produced from collisions between two atomic nuclei or between a nucleus and a subatomic particle.'),
    ('Nuclear fission', 'The splitting of a heavy atomic nucleus (such as U-235) into two or more smaller fragments plus neutrons and a large release of energy (~200 MeV for U-235).'),
    ('Chain nuclear reaction', 'A self-sustaining reaction in which neutrons released by fission induce additional fissions in further nuclei; controlled in nuclear power reactors, uncontrolled in nuclear weapons.'),
    ('Critical mass', 'The minimum mass of fissionable material required to sustain a nuclear chain reaction.'),
    ('Nuclear reactor', 'A device used to initiate and control a fission nuclear chain reaction (or fusion reaction), typically containing fuel, moderator, control rods, coolant, pressure vessel, steam generator, and containment.'),
    ('Power reactor', 'A large nuclear fission reactor used to generate electricity by converting fission heat into steam to drive a turbine generator.'),
    ('Research reactor', 'A smaller, lower-temperature non-power fission reactor used primarily as a neutron source for research, material testing, and radioisotope production (e.g., Mo-99/Tc-99m).'),
    ('Nuclear waste', 'Radioactive byproducts (spent fuel containing unconverted uranium, fission products, and long-lived actinides like plutonium-239) from nuclear reactors.'),
    ('Nuclear fusion', 'A nuclear reaction combining two or more lighter nuclei into a single heavier nucleus, releasing energy from mass loss (e.g., hydrogen fusion in the Sun and D-T fusion).'),
    ('Thermonuclear bomb (hydrogen bomb)', 'An uncontrolled nuclear fusion weapon with higher destructive power than fission atomic bombs.'),
    ('Nuclear safety', 'As defined by IAEA: achieving proper operating conditions, preventing accidents, or mitigating accident consequences to protect workers, the public, and the environment from undue radiation hazards.'),
    ('Nuclear security', 'As defined by IAEA: prevention, detection, and response to theft, sabotage, unauthorized access, illegal transfer, or malicious acts involving nuclear materials and facilities.'),
    ('Radiation protection (time, distance, shielding)', 'Three core principles to minimize radiation dose: minimize exposure time, maximize distance from the source, and use appropriate shielding (lead, concrete, or water).')
ON CONFLICT (name) DO NOTHING;

-- 2. Links.
CREATE TEMP TABLE _g11_u7b_links (concept_name text, subsection_title text) ON COMMIT DROP;

INSERT INTO _g11_u7b_links (concept_name, subsection_title) VALUES
    ('Nuclear medicine', 'Use of nuclear radiation'),
    ('Radioactive tracer', 'Use of nuclear radiation'),
    ('Positron Emission Tomography (PET)', 'Use of nuclear radiation'),
    ('Radiation therapy', 'Use of nuclear radiation'),
    ('Radioactive dating', 'Use of nuclear radiation'),
    ('Nuclear reaction', 'Nuclear Reaction and Energy Production'),
    ('Nuclear fission', 'Nuclear Reaction and Energy Production'),
    ('Chain nuclear reaction', 'Nuclear Reaction and Energy Production'),
    ('Critical mass', 'Nuclear Reaction and Energy Production'),
    ('Nuclear reactor', 'Nuclear Reaction and Energy Production'),
    ('Power reactor', 'Nuclear Reaction and Energy Production'),
    ('Research reactor', 'Nuclear Reaction and Energy Production'),
    ('Nuclear waste', 'Nuclear Reaction and Energy Production'),
    ('Nuclear fusion', 'Nuclear Reaction and Energy Production'),
    ('Thermonuclear bomb (hydrogen bomb)', 'Nuclear Reaction and Energy Production'),
    ('Nuclear safety', 'Safety Rules Against Hazards of Nuclear Radiation'),
    ('Nuclear security', 'Safety Rules Against Hazards of Nuclear Radiation'),
    ('Radiation protection (time, distance, shielding)', 'Safety Rules Against Hazards of Nuclear Radiation');

INSERT INTO concept_occurrences (canonical_concept_id, subsection_id)
SELECT cc.id, s.id
FROM _g11_u7b_links l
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
    SELECT count(*) INTO expected FROM _g11_u7b_links;
    SELECT count(*) INTO actual
    FROM _g11_u7b_links l
    JOIN canonical_concepts cc ON cc.name = l.concept_name
    JOIN subsections s ON s.title = l.subsection_title
    JOIN textbook_units tu ON tu.id = s.unit_id
    JOIN subjects subj ON subj.id = tu.subject_id
    JOIN grades g ON g.id = tu.grade_id
    JOIN concept_occurrences co ON co.canonical_concept_id = cc.id AND co.subsection_id = s.id
    WHERE subj.name = 'Physics' AND g.number = 11 AND tu.unit_number = 7;
    IF actual <> expected THEN
        RAISE EXCEPTION 'G11 Unit 7 seed 064: expected % links, found % (apply seed 063 first)', expected, actual;
    END IF;
END $$;

COMMIT;
