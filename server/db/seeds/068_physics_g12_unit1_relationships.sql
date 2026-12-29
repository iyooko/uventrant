-- Seed: prerequisite graph edges for Physics Grade 12, Unit 1
-- "Application of physics in other fields".
-- Convention: from_concept = prerequisite, to_concept = dependent concept.
-- No people as concepts or prerequisites. Requires seed 067 applied.
-- Cross-grade edges to G9-G11 concepts are placed in the cross-grade seed.

BEGIN;

CREATE TEMP TABLE _g12_u1_rel (prereq text, dependent text, rtype text, tier text, notes text) ON COMMIT DROP;

INSERT INTO _g12_u1_rel (prereq, dependent, rtype, tier, notes) VALUES
    -- Section 1.1: Physics and other sciences
    ('Luminosity', 'Apparent brightness', 'prerequisite', 'SOURCE_EXPLICIT', 'p.7, apparent brightness proportional to luminosity / distance^2'),
    ('Bohr atomic model', 'Photon', 'prerequisite', 'SOURCE_EXPLICIT', 'p.7-8, photon emitted/absorbed during electron transitions between orbits'),
    ('Photon', 'Atomic emission and absorption spectra', 'prerequisite', 'SOURCE_EXPLICIT', 'p.7-8, emitted/absorbed photons produce characteristic spectra'),
    ('Bohr atomic model', 'Atomic emission and absorption spectra', 'prerequisite', 'SOURCE_EXPLICIT', 'p.7-8, atomic energy levels determine spectral lines'),
    ('Spectroscopy', 'Atomic emission and absorption spectra', 'prerequisite', 'SOURCE_SUPPORTED', 'p.2-3, p.7-8, studying matter-radiation interaction by wavelength/frequency'),
    -- Section 1.2: Physics and engineering
    ('Engineering (related field)', 'Civil engineering', 'prerequisite', 'SOURCE_EXPLICIT', 'p.9, branch of engineering'),
    ('Engineering (related field)', 'Mechanical engineering', 'prerequisite', 'SOURCE_EXPLICIT', 'p.9-10, branch of engineering'),
    ('Engineering (related field)', 'Electrical engineering', 'prerequisite', 'SOURCE_EXPLICIT', 'p.9-10, branch of engineering'),
    ('Engineering (related field)', 'Chemical engineering', 'prerequisite', 'SOURCE_EXPLICIT', 'p.9, p.11, branch of engineering'),
    -- Section 1.3: Medical physics
    ('Medical imaging', 'Magnetic Resonance Imaging (MRI)', 'prerequisite', 'SOURCE_EXPLICIT', 'p.13, MRI is a prolific medical imaging technique'),
    ('Medical imaging', 'X-ray computed tomography (CT scan)', 'prerequisite', 'SOURCE_EXPLICIT', 'p.13-14, CT scan is a medical imaging technique'),
    ('Medical imaging', 'Ultrasound', 'prerequisite', 'SOURCE_EXPLICIT', 'p.13, p.15, high-frequency ultrasound imaging'),
    ('X-rays', 'X-ray computed tomography (CT scan)', 'prerequisite', 'SOURCE_EXPLICIT', 'p.14, CT combines rotating X-ray projections into cross-sectional images'),
    ('Ultrasound', 'Echogenicity (ultrasound imaging)', 'prerequisite', 'SOURCE_EXPLICIT', 'p.15-16, anechoic/hypoechoic/hyperechoic classify ultrasound echoes'),
    -- Section 1.4: Physics and defense technology
    ('Radio waves', 'Radar (Radio Detection and Ranging)', 'prerequisite', 'SOURCE_SUPPORTED', 'p.17, RADAR radiates EM radio waves and measures reflected echoes'),
    ('Infrared waves', 'Infrared night vision', 'prerequisite', 'SOURCE_EXPLICIT', 'p.19, infrared detecting devices sense emitted IR radiation'),
    -- Section 1.5: Physics in communication
    ('Optical fibre', 'Communication system', 'prerequisite', 'SOURCE_EXPLICIT', 'p.20, wired communication uses wires and optical fiber'),
    ('Radio waves', 'Communication system', 'prerequisite', 'SOURCE_EXPLICIT', 'p.20, wireless communication uses radio waves'),
    ('Microwaves', 'Communication system', 'prerequisite', 'SOURCE_EXPLICIT', 'p.20, wireless communication uses microwaves'),
    ('Infrared waves', 'Communication system', 'prerequisite', 'SOURCE_EXPLICIT', 'p.20, wireless communication uses infrared waves');

INSERT INTO concept_relationships (from_concept_id, to_concept_id, relationship_type, evidence_tier, notes)
SELECT f.id, t.id, r.rtype::relationship_type, r.tier::evidence_tier, r.notes
FROM _g12_u1_rel r
JOIN canonical_concepts f ON f.name = r.prereq
JOIN canonical_concepts t ON t.name = r.dependent
ON CONFLICT (from_concept_id, to_concept_id, relationship_type) DO NOTHING;

DO $$
DECLARE expected int; actual int;
BEGIN
    SELECT count(*) INTO expected FROM _g12_u1_rel;
    SELECT count(*) INTO actual
    FROM _g12_u1_rel r
    JOIN canonical_concepts f ON f.name = r.prereq
    JOIN canonical_concepts t ON t.name = r.dependent
    JOIN concept_relationships cr ON cr.from_concept_id = f.id
        AND cr.to_concept_id = t.id
        AND cr.relationship_type = r.rtype::relationship_type;
    IF actual <> expected THEN
        RAISE EXCEPTION 'G12 Unit 1 seed 068: expected % edges, found % (apply seed 067 first)', expected, actual;
    END IF;
END $$;

COMMIT;
