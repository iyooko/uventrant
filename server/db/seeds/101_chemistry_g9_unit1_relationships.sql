-- Seed: prerequisite graph edges for Chemistry Grade 9, Unit 1 "Chemistry and Its Importance".
-- Convention: from_concept = the prerequisite, to_concept = the dependent concept.
-- Tiers follow migration 002: SOURCE_EXPLICIT / SOURCE_SUPPORTED / PEDAGOGICAL_INFERENCE / UNRESOLVED.
-- Requires seed 100 applied. Idempotent.
-- Safety: aborts (and rolls back) if any edge fails to resolve.

BEGIN;

CREATE TEMP TABLE _chem_g9_u1_rel (prereq text, dependent text, rtype text, tier text, notes text) ON COMMIT DROP;

INSERT INTO _chem_g9_u1_rel (prereq, dependent, rtype, tier, notes) VALUES
    ('Matter', 'Substance', 'prerequisite', 'SOURCE_EXPLICIT', 'p.3, a substance is a particular kind of matter with uniform properties'),
    ('Substance', 'Property of a substance', 'prerequisite', 'SOURCE_EXPLICIT', 'p.3, property of a substance is its attribute, quality, or characteristic'),
    ('Composition of a substance', 'Property of a substance', 'prerequisite', 'SOURCE_EXPLICIT', 'p.3, every substance has its own properties because it has unique composition and structure'),
    ('Structure of a substance', 'Property of a substance', 'prerequisite', 'SOURCE_EXPLICIT', 'p.3, every substance has its own properties because it has unique composition and structure'),
    ('Substance', 'Transformation of a substance', 'prerequisite', 'SOURCE_EXPLICIT', 'p.3, transformation is a marked change in form, nature, or appearance of a substance'),
    ('Energy', 'Transformation of a substance', 'prerequisite', 'SOURCE_EXPLICIT', 'p.3, transformations of substances are accompanied by energy changes'),
    ('Substance', 'Chemical product', 'prerequisite', 'SOURCE_EXPLICIT', 'p.13, chemical products are chemical substances or contain chemical substances'),
    ('Chemical product', 'Chemical industry', 'prerequisite', 'SOURCE_EXPLICIT', 'p.12-13, chemical industries manufacture chemical products from natural resources');

INSERT INTO concept_relationships (from_concept_id, to_concept_id, relationship_type, evidence_tier, notes)
SELECT f.id, t.id, r.rtype::relationship_type, r.tier::evidence_tier, r.notes
FROM _chem_g9_u1_rel r
JOIN canonical_concepts f ON f.name = r.prereq
JOIN canonical_concepts t ON t.name = r.dependent
ON CONFLICT (from_concept_id, to_concept_id, relationship_type) DO NOTHING;

DO $$
DECLARE expected int; actual int;
BEGIN
    SELECT count(*) INTO expected FROM _chem_g9_u1_rel;
    SELECT count(*) INTO actual
    FROM _chem_g9_u1_rel r
    JOIN canonical_concepts f ON f.name = r.prereq
    JOIN canonical_concepts t ON t.name = r.dependent
    JOIN concept_relationships cr ON cr.from_concept_id = f.id
        AND cr.to_concept_id = t.id
        AND cr.relationship_type = r.rtype::relationship_type;
    IF actual <> expected THEN
        RAISE EXCEPTION 'Chemistry G9 Unit 1 seed 101: expected % edges, found % (apply seed 100 first)', expected, actual;
    END IF;
END $$;

COMMIT;
