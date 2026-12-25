-- Seed: prerequisite graph edges for Physics Grade 11, Unit 7 "Nuclear Physics".
-- Convention: from_concept = the prerequisite, to_concept = the dependent concept.
-- Tiers follow migration 002: SOURCE_EXPLICIT / SOURCE_SUPPORTED / PEDAGOGICAL_INFERENCE / UNRESOLVED.
-- Requires seeds 063 and 064 applied. Idempotent.
-- Safety: aborts (and rolls back) if any edge fails to resolve.

BEGIN;

CREATE TEMP TABLE _g11_u7_rel (prereq text, dependent text, rtype text, tier text, notes text) ON COMMIT DROP;

INSERT INTO _g11_u7_rel (prereq, dependent, rtype, tier, notes) VALUES
    -- Section 7.1: The nucleus (pp. 288-298)
    ('Atomic nucleus', 'Nucleon', 'prerequisite', 'SOURCE_EXPLICIT', 'p.289, protons and neutrons collectively called nucleons'),
    ('Nucleon', 'Proton', 'prerequisite', 'SOURCE_EXPLICIT', 'p.289, p.293, positively charged nucleon'),
    ('Nucleon', 'Neutron', 'prerequisite', 'SOURCE_EXPLICIT', 'p.289, p.293, neutral nucleon'),
    ('Proton', 'Atomic number (Z)', 'prerequisite', 'SOURCE_EXPLICIT', 'p.290, number of protons'),
    ('Nucleon', 'Mass number (A)', 'prerequisite', 'SOURCE_EXPLICIT', 'p.290, sum of protons and neutrons'),
    ('Mass number (A)', 'Nuclear radius', 'prerequisite', 'SOURCE_EXPLICIT', 'p.290, R = R0 A^(1/3)'),
    ('Atomic number (Z)', 'Isotope', 'prerequisite', 'SOURCE_EXPLICIT', 'p.290, same Z, different N'),
    ('Neutron', 'Isotope', 'prerequisite', 'SOURCE_EXPLICIT', 'p.290, different number of neutrons'),
    ('Rutherford''s scattering experiment', 'Atomic nucleus', 'prerequisite', 'SOURCE_EXPLICIT', 'p.292, gold foil experiment discovered nucleus'),
    ('Rutherford''s scattering experiment', 'Rutherford atomic model', 'prerequisite', 'SOURCE_EXPLICIT', 'p.293, 1911 solar-system model'),
    ('Nucleon', 'Strong nuclear force', 'prerequisite', 'SOURCE_EXPLICIT', 'p.294, binds protons and neutrons'),
    ('Atomic nucleus', 'Strong nuclear force', 'prerequisite', 'SOURCE_EXPLICIT', 'p.294, keeps nucleus together'),
    ('Nucleon', 'Weak nuclear force', 'prerequisite', 'SOURCE_EXPLICIT', 'p.294, acts inside individual nucleons'),
    ('Strong nuclear force', 'Nuclear binding energy', 'prerequisite', 'SOURCE_SUPPORTED', 'p.294-295, energy holding nucleons together'),
    ('Mass defect', 'Nuclear binding energy', 'prerequisite', 'SOURCE_EXPLICIT', 'p.295, BE = delta m c^2'),
    ('Nuclear binding energy', 'Binding energy per nucleon', 'prerequisite', 'SOURCE_EXPLICIT', 'p.296, BEN = BE / A'),
    ('Binding energy per nucleon', 'Nuclear stability', 'prerequisite', 'SOURCE_EXPLICIT', 'p.297, stability determined by BEN'),
    -- Section 7.2: Radioactivity (pp. 299-309)
    ('Nuclear stability', 'Radioactivity', 'prerequisite', 'SOURCE_EXPLICIT', 'p.300, unstable isotopes decay to become stable'),
    ('Weak nuclear force', 'Beta radiation', 'prerequisite', 'SOURCE_EXPLICIT', 'p.294, p.301, beta decay requires weak nuclear force'),
    ('Radioactivity', 'Alpha radiation', 'prerequisite', 'SOURCE_EXPLICIT', 'p.300, type of nuclear radiation'),
    ('Radioactivity', 'Beta radiation', 'prerequisite', 'SOURCE_EXPLICIT', 'p.300-301, type of nuclear radiation'),
    ('Radioactivity', 'Gamma rays', 'prerequisite', 'SOURCE_EXPLICIT', 'p.300, p.302, type of nuclear radiation'),
    ('Marie Curie', 'Radioactivity', 'prerequisite', 'SOURCE_SUPPORTED', 'p.300, Nobel Prize work on radioactivity'),
    ('Alpha radiation', 'Ionizing radiation', 'prerequisite', 'SOURCE_EXPLICIT', 'p.302-303, highest ionizing power'),
    ('Beta radiation', 'Ionizing radiation', 'prerequisite', 'SOURCE_EXPLICIT', 'p.302-303, moderate ionizing power'),
    ('Gamma rays', 'Ionizing radiation', 'prerequisite', 'SOURCE_EXPLICIT', 'p.302-303, least ionizing power'),
    ('Ionizing radiation', 'Absorbed dose', 'prerequisite', 'SOURCE_EXPLICIT', 'p.304, energy deposited per unit mass'),
    ('Ionizing radiation', 'Radiation detector', 'prerequisite', 'SOURCE_EXPLICIT', 'p.305, measures ionization of radiations'),
    ('Radiation detector', 'Scintillator', 'prerequisite', 'SOURCE_EXPLICIT', 'p.305, phosphor fluorescence detector'),
    ('Radiation detector', 'Geiger counter', 'prerequisite', 'SOURCE_EXPLICIT', 'p.306, gas-filled ionization detector'),
    ('Radioactivity', 'Activity (radioactive decay rate)', 'prerequisite', 'SOURCE_EXPLICIT', 'p.308, A = lambda N'),
    ('Decay constant', 'Activity (radioactive decay rate)', 'prerequisite', 'SOURCE_EXPLICIT', 'p.308, A = lambda N'),
    ('Decay constant', 'Half-life', 'prerequisite', 'SOURCE_EXPLICIT', 'p.308, t_1/2 = ln(2)/lambda'),
    ('Activity (radioactive decay rate)', 'Half-life', 'prerequisite', 'SOURCE_SUPPORTED', 'p.308, estimates decay rate and stability'),
    -- Section 7.3: Use of nuclear radiation (pp. 312-315)
    ('Radioactivity', 'Nuclear medicine', 'prerequisite', 'SOURCE_EXPLICIT', 'p.312, medical use of radioactive material'),
    ('Nuclear medicine', 'Radioactive tracer', 'prerequisite', 'SOURCE_EXPLICIT', 'p.312, injected/swallowed/inhaled for diagnosis'),
    ('Radiation detector', 'Radioactive tracer', 'prerequisite', 'SOURCE_EXPLICIT', 'p.312, detector measures tracer absorption'),
    ('Radioactive tracer', 'Positron Emission Tomography (PET)', 'prerequisite', 'SOURCE_EXPLICIT', 'p.312, positron-emitting tracers scan cellular activity'),
    ('Ionizing radiation', 'Radiation therapy', 'prerequisite', 'SOURCE_EXPLICIT', 'p.313, breaks DNA in cancer cells'),
    ('Nuclear medicine', 'Radiation therapy', 'prerequisite', 'SOURCE_EXPLICIT', 'p.312-313, treatment branch of nuclear medicine'),
    ('Half-life', 'Radioactive dating', 'prerequisite', 'SOURCE_EXPLICIT', 'p.314, counts half-lives via parent/daughter ratio'),
    ('Radioactivity', 'Radioactive dating', 'prerequisite', 'SOURCE_EXPLICIT', 'p.314, uses naturally occurring radioactivity'),
    -- Section 7.4: Nuclear Reaction and Energy Production (pp. 316-321)
    ('Atomic nucleus', 'Nuclear reaction', 'prerequisite', 'SOURCE_EXPLICIT', 'p.316, collisions producing new nuclides'),
    ('Nuclear reaction', 'Nuclear fission', 'prerequisite', 'SOURCE_EXPLICIT', 'p.316, type of nuclear reaction'),
    ('Nuclear reaction', 'Nuclear fusion', 'prerequisite', 'SOURCE_EXPLICIT', 'p.316, type of nuclear reaction'),
    ('Neutron', 'Nuclear fission', 'prerequisite', 'SOURCE_EXPLICIT', 'p.316, neutron-induced fission'),
    ('Nuclear fission', 'Chain nuclear reaction', 'prerequisite', 'SOURCE_EXPLICIT', 'p.318, neutrons trigger further fissions'),
    ('Chain nuclear reaction', 'Critical mass', 'prerequisite', 'SOURCE_EXPLICIT', 'p.318, threshold mass for chain reaction'),
    ('Chain nuclear reaction', 'Nuclear reactor', 'prerequisite', 'SOURCE_EXPLICIT', 'p.318, p.329, initiates and controls chain reaction'),
    ('Nuclear reactor', 'Power reactor', 'prerequisite', 'SOURCE_EXPLICIT', 'p.318, generates electricity'),
    ('Nuclear reactor', 'Research reactor', 'prerequisite', 'SOURCE_EXPLICIT', 'p.318-319, neutron source and radioisotopes'),
    ('Nuclear reactor', 'Nuclear waste', 'prerequisite', 'SOURCE_EXPLICIT', 'p.320, byproducts of nuclear reactors'),
    ('Mass defect', 'Nuclear fusion', 'prerequisite', 'SOURCE_SUPPORTED', 'p.320-321, mass loss converted to energy'),
    ('Nuclear fusion', 'Thermonuclear bomb (hydrogen bomb)', 'prerequisite', 'SOURCE_EXPLICIT', 'p.321, misuse of fusion reaction'),
    -- Section 7.5: Safety Rules (pp. 323-324)
    ('Ionizing radiation', 'Nuclear safety', 'prerequisite', 'SOURCE_SUPPORTED', 'p.323, protects against undue radiation hazards'),
    ('Nuclear reactor', 'Nuclear safety', 'prerequisite', 'SOURCE_SUPPORTED', 'p.323, covers power plants and facilities'),
    ('Nuclear safety', 'Nuclear security', 'prerequisite', 'SOURCE_SUPPORTED', 'p.323, paired IAEA safety and security definitions'),
    ('Ionizing radiation', 'Radiation protection (time, distance, shielding)', 'prerequisite', 'SOURCE_EXPLICIT', 'p.324, minimizes exposure dose');

INSERT INTO concept_relationships (from_concept_id, to_concept_id, relationship_type, evidence_tier, notes)
SELECT f.id, t.id, r.rtype::relationship_type, r.tier::evidence_tier, r.notes
FROM _g11_u7_rel r
JOIN canonical_concepts f ON f.name = r.prereq
JOIN canonical_concepts t ON t.name = r.dependent
ON CONFLICT (from_concept_id, to_concept_id, relationship_type) DO NOTHING;

DO $$
DECLARE expected int; actual int;
BEGIN
    SELECT count(*) INTO expected FROM _g11_u7_rel;
    SELECT count(*) INTO actual
    FROM _g11_u7_rel r
    JOIN canonical_concepts f ON f.name = r.prereq
    JOIN canonical_concepts t ON t.name = r.dependent
    JOIN concept_relationships cr ON cr.from_concept_id = f.id
        AND cr.to_concept_id = t.id
        AND cr.relationship_type = r.rtype::relationship_type;
    IF actual <> expected THEN
        RAISE EXCEPTION 'G11 Unit 7 seed 065: expected % edges, found % (apply seeds 063-064 first)', expected, actual;
    END IF;
END $$;

COMMIT;
