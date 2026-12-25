-- Seed: prerequisite graph edges for Physics Grade 11, Unit 1 "Physics and Human Society".
-- Convention: from_concept = the prerequisite, to_concept = the dependent concept.
-- Tiers follow migration 002: SOURCE_EXPLICIT / SOURCE_SUPPORTED / PEDAGOGICAL_INFERENCE / UNRESOLVED.
-- Requires seed 045 applied. Idempotent.
-- Safety: aborts (and rolls back) if any edge fails to resolve.

BEGIN;

CREATE TEMP TABLE _g11_u1_rel (prereq text, dependent text, rtype text, tier text, notes text) ON COMMIT DROP;

INSERT INTO _g11_u1_rel (prereq, dependent, rtype, tier, notes) VALUES
    -- Section 1.2: Physics Communities and Their Roles (pp. 3-4)
    ('Physics communities', 'Ethiopian Physical Society (EPS)', 'prerequisite', 'SOURCE_EXPLICIT', 'p.3, example of national physics community'),
    ('Physics communities', 'Ethiopian Physics Society in North America (EPSNA)', 'prerequisite', 'SOURCE_EXPLICIT', 'p.4, example of physics community'),
    ('Physics communities', 'African Association of Physics Students (aaps)', 'prerequisite', 'SOURCE_EXPLICIT', 'p.4, student-run continental physics community'),
    -- Section 1.3: Making of Physics Knowledge (pp. 5-7)
    ('A posteriori knowledge (experiential knowledge)', 'Sensory perception', 'prerequisite', 'SOURCE_EXPLICIT', 'p.5, one of four types of experiential knowledge'),
    ('A posteriori knowledge (experiential knowledge)', 'Introspection', 'prerequisite', 'SOURCE_EXPLICIT', 'p.5, one of four types of experiential knowledge'),
    ('A posteriori knowledge (experiential knowledge)', 'Memory (knowledge source)', 'prerequisite', 'SOURCE_EXPLICIT', 'p.5, one of four types of experiential knowledge'),
    ('A posteriori knowledge (experiential knowledge)', 'Testimony (knowledge source)', 'prerequisite', 'SOURCE_EXPLICIT', 'p.5-6, one of four types of experiential knowledge'),
    ('A posteriori knowledge (experiential knowledge)', 'Scientific method', 'prerequisite', 'SOURCE_SUPPORTED', 'p.6, scientific method relies on experimental evidence'),
    -- Section 1.4: Mission of Physics and Career Awareness (pp. 7-10)
    ('Physics (definition)', 'Mission of physics', 'prerequisite', 'SOURCE_SUPPORTED', 'p.1, p.10, mission advances science, engineering, innovation for society'),
    -- Section 1.5: Current Status of Physics (pp. 10-15)
    ('Climate', 'Global warming', 'prerequisite', 'SOURCE_EXPLICIT', 'p.12, global warming defined via impact on Earth''s climate'),
    ('Exoplanet', 'James Webb Space Telescope (JWST)', 'prerequisite', 'SOURCE_SUPPORTED', 'p.13-14, JWST studies atmospheres of exoplanets'),
    ('Physics (definition)', 'Physics communities', 'prerequisite', 'SOURCE_SUPPORTED', 'p.3, organized groups for scientific purposes'),
    ('Physics (definition)', 'Scientific method', 'prerequisite', 'SOURCE_SUPPORTED', 'p.5-6, process of gaining knowledge in physics'),
    ('Astrophysics', 'Exoplanet', 'prerequisite', 'SOURCE_SUPPORTED', 'p.11, recent discovery in astrophysics'),
    ('Astrophysics', 'Black hole', 'prerequisite', 'SOURCE_SUPPORTED', 'p.11, recent discovery in astrophysics'),
    ('Astrophysics', 'Gravitational wave', 'prerequisite', 'SOURCE_SUPPORTED', 'p.12, large-scale structure discovery'),
    ('Astrophysics', 'James Webb Space Telescope (JWST)', 'prerequisite', 'SOURCE_SUPPORTED', 'p.13-14, infrared telescope studying galaxies and stars');

INSERT INTO concept_relationships (from_concept_id, to_concept_id, relationship_type, evidence_tier, notes)
SELECT f.id, t.id, r.rtype::relationship_type, r.tier::evidence_tier, r.notes
FROM _g11_u1_rel r
JOIN canonical_concepts f ON f.name = r.prereq
JOIN canonical_concepts t ON t.name = r.dependent
ON CONFLICT (from_concept_id, to_concept_id, relationship_type) DO NOTHING;

DO $$
DECLARE expected int; actual int;
BEGIN
    SELECT count(*) INTO expected FROM _g11_u1_rel;
    SELECT count(*) INTO actual
    FROM _g11_u1_rel r
    JOIN canonical_concepts f ON f.name = r.prereq
    JOIN canonical_concepts t ON t.name = r.dependent
    JOIN concept_relationships cr ON cr.from_concept_id = f.id
        AND cr.to_concept_id = t.id
        AND cr.relationship_type = r.rtype::relationship_type;
    IF actual <> expected THEN
        RAISE EXCEPTION 'G11 Unit 1 seed 046: expected % edges, found % (apply seed 045 first)', expected, actual;
    END IF;
END $$;

COMMIT;
