-- Seed: prerequisite graph edges for Physics Grade 10, Unit 1 "Vector Quantities".
-- Convention: from_concept = the prerequisite, to_concept = the dependent concept.
-- Tiers follow migration 002: SOURCE_EXPLICIT / SOURCE_SUPPORTED / PEDAGOGICAL_INFERENCE / UNRESOLVED.
-- Requires seed 029 applied. Idempotent.
-- Safety: aborts (and rolls back) if any edge fails to resolve.

BEGIN;

CREATE TEMP TABLE _g10_u1_rel (prereq text, dependent text, rtype text, tier text, notes text) ON COMMIT DROP;

INSERT INTO _g10_u1_rel (prereq, dependent, rtype, tier, notes) VALUES
    -- Section 1.1: Scalars and vectors (pp. 1-2)
    ('Physical quantity', 'Scalar quantities', 'prerequisite', 'SOURCE_EXPLICIT', 'p.1-2, physical quantities divided into scalars and vectors'),
    ('Physical quantity', 'Vector quantities', 'prerequisite', 'SOURCE_EXPLICIT', 'p.1-2, physical quantities divided into scalars and vectors'),
    -- Section 1.2: Vector representations (pp. 3-5)
    ('Vector quantities', 'Algebraic representation of a vector', 'prerequisite', 'SOURCE_EXPLICIT', 'p.3'),
    ('Vector quantities', 'Graphical representation of a vector', 'prerequisite', 'SOURCE_EXPLICIT', 'p.4'),
    ('Graphical representation of a vector', 'Tail of a vector', 'prerequisite', 'SOURCE_EXPLICIT', 'p.4, fig 1.1'),
    ('Graphical representation of a vector', 'Head of a vector', 'prerequisite', 'SOURCE_EXPLICIT', 'p.4, fig 1.1'),
    ('Graphical representation of a vector', 'Scale (vector diagram)', 'prerequisite', 'SOURCE_EXPLICIT', 'p.4, required to draw vectors accurately'),
    ('Vector quantities', 'Zero vector', 'prerequisite', 'SOURCE_EXPLICIT', 'p.5, types of vectors'),
    ('Vector quantities', 'Unit vector', 'prerequisite', 'SOURCE_EXPLICIT', 'p.5, types of vectors'),
    ('Vector quantities', 'Equal vectors', 'prerequisite', 'SOURCE_EXPLICIT', 'p.5, types of vectors'),
    ('Vector quantities', 'Negative of a vector', 'prerequisite', 'SOURCE_EXPLICIT', 'p.5, types of vectors'),
    -- Section 1.3: Vector addition and subtraction (pp. 6-7)
    ('Vector quantities', 'Vector addition', 'prerequisite', 'SOURCE_EXPLICIT', 'p.6'),
    ('Vector addition', 'Resultant vector', 'prerequisite', 'SOURCE_EXPLICIT', 'p.6-7, eq 1.1'),
    ('Vector addition', 'Vector subtraction', 'prerequisite', 'SOURCE_EXPLICIT', 'p.7, extension of vector addition, eq 1.2'),
    ('Negative of a vector', 'Vector subtraction', 'prerequisite', 'SOURCE_EXPLICIT', 'p.7, A - B = A + (-B)'),
    -- Section 1.4: Graphical method of vector addition (pp. 8-13)
    ('Graphical representation of a vector', 'Graphical method of vector addition', 'prerequisite', 'SOURCE_EXPLICIT', 'p.8'),
    ('Vector addition', 'Graphical method of vector addition', 'prerequisite', 'SOURCE_EXPLICIT', 'p.8'),
    ('Scale (vector diagram)', 'Graphical method of vector addition', 'prerequisite', 'SOURCE_EXPLICIT', 'p.8, step 1'),
    ('Graphical method of vector addition', 'Triangle law of vector addition', 'prerequisite', 'SOURCE_EXPLICIT', 'p.8-9'),
    ('Head of a vector', 'Triangle law of vector addition', 'prerequisite', 'SOURCE_EXPLICIT', 'p.9, head-to-tail method'),
    ('Tail of a vector', 'Triangle law of vector addition', 'prerequisite', 'SOURCE_EXPLICIT', 'p.9, head-to-tail method'),
    ('Graphical method of vector addition', 'Parallelogram law of vector addition', 'prerequisite', 'SOURCE_EXPLICIT', 'p.8, p.10'),
    ('Graphical method of vector addition', 'Polygon law of vector addition', 'prerequisite', 'SOURCE_EXPLICIT', 'p.8, p.11'),
    ('Vector addition', 'Addition of parallel vectors', 'prerequisite', 'SOURCE_EXPLICIT', 'p.11-12, eq 1.6'),
    ('Vector addition', 'Addition of anti-parallel vectors', 'prerequisite', 'SOURCE_EXPLICIT', 'p.12, eq 1.7'),
    ('Vector addition', 'Addition of perpendicular vectors', 'prerequisite', 'SOURCE_EXPLICIT', 'p.12-13, eq 1.8-1.9'),
    ('Resultant vector', 'Addition of perpendicular vectors', 'prerequisite', 'SOURCE_SUPPORTED', 'p.12-13, resultant magnitude and angle'),
    -- Section 1.5: Vector resolution (pp. 14-16)
    ('Vector addition', 'Vector resolution', 'prerequisite', 'SOURCE_SUPPORTED', 'p.14, inverse of combining vectors into a resultant'),
    ('Vector resolution', 'Components of a vector', 'prerequisite', 'SOURCE_EXPLICIT', 'p.14'),
    ('Components of a vector', 'Graphical method of vector resolution', 'prerequisite', 'SOURCE_EXPLICIT', 'p.15'),
    ('Scale (vector diagram)', 'Graphical method of vector resolution', 'prerequisite', 'SOURCE_EXPLICIT', 'p.15, step 1'),
    ('Components of a vector', 'Trigonometric method of vector resolution', 'prerequisite', 'SOURCE_EXPLICIT', 'p.15-16, eq 1.10-1.14'),
    ('Addition of perpendicular vectors', 'Trigonometric method of vector resolution', 'prerequisite', 'SOURCE_SUPPORTED', 'p.16, Ax and Ay at right angles, eq 1.13-1.14');

INSERT INTO concept_relationships (from_concept_id, to_concept_id, relationship_type, evidence_tier, notes)
SELECT f.id, t.id, r.rtype::relationship_type, r.tier::evidence_tier, r.notes
FROM _g10_u1_rel r
JOIN canonical_concepts f ON f.name = r.prereq
JOIN canonical_concepts t ON t.name = r.dependent
ON CONFLICT (from_concept_id, to_concept_id, relationship_type) DO NOTHING;

DO $$
DECLARE expected int; actual int;
BEGIN
    SELECT count(*) INTO expected FROM _g10_u1_rel;
    SELECT count(*) INTO actual
    FROM _g10_u1_rel r
    JOIN canonical_concepts f ON f.name = r.prereq
    JOIN canonical_concepts t ON t.name = r.dependent
    JOIN concept_relationships cr ON cr.from_concept_id = f.id
        AND cr.to_concept_id = t.id
        AND cr.relationship_type = r.rtype::relationship_type;
    IF actual <> expected THEN
        RAISE EXCEPTION 'G10 Unit 1 seed 030: expected % edges, found % (apply seed 029 first)', expected, actual;
    END IF;
END $$;

COMMIT;
