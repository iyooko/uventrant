-- Seed: prerequisite graph edges for Physics Grade 11, Unit 2 "Vectors".
-- Convention: from_concept = the prerequisite, to_concept = the dependent concept.
-- Tiers follow migration 002: SOURCE_EXPLICIT / SOURCE_SUPPORTED / PEDAGOGICAL_INFERENCE / UNRESOLVED.
-- Requires seeds 047 and 048 applied. Idempotent.
-- Safety: aborts (and rolls back) if any edge fails to resolve.
-- NOTE: Omits edges already present in Grade 10 seed 030 to avoid duplicate edges.

BEGIN;

CREATE TEMP TABLE _g11_u2_rel (prereq text, dependent text, rtype text, tier text, notes text) ON COMMIT DROP;

INSERT INTO _g11_u2_rel (prereq, dependent, rtype, tier, notes) VALUES
    -- Section 2.1: Types of vectors (pp. 19-20)
    ('Vector quantities', 'Parallel vectors', 'prerequisite', 'SOURCE_EXPLICIT', 'p.19, types of vectors'),
    ('Vector quantities', 'Antiparallel vectors', 'prerequisite', 'SOURCE_EXPLICIT', 'p.20, types of vectors'),
    ('Vector quantities', 'Collinear vectors', 'prerequisite', 'SOURCE_EXPLICIT', 'p.20, types of vectors'),
    ('Vector quantities', 'Co-planar vectors', 'prerequisite', 'SOURCE_EXPLICIT', 'p.20, types of vectors'),
    ('Vector quantities', 'Orthogonal vectors', 'prerequisite', 'SOURCE_EXPLICIT', 'p.20, types of vectors'),
    ('Parallel vectors', 'Collinear vectors', 'prerequisite', 'SOURCE_SUPPORTED', 'p.20, collinear vectors lie along parallel lines'),
    -- Section 2.2: Graphical method (pp. 21-24)
    ('Equal vectors', 'Translating a vector', 'prerequisite', 'SOURCE_EXPLICIT', 'p.22, graphical method involves equal vectors via translation'),
    ('Translating a vector', 'Graphical method of vector addition', 'prerequisite', 'SOURCE_EXPLICIT', 'p.22, vector unaltered when displaced parallel to itself'),
    -- Section 2.3: Algebraic method (pp. 26-36)
    ('Collinear vectors', 'Addition of parallel vectors', 'prerequisite', 'SOURCE_SUPPORTED', 'p.26, adding two collinear vectors in same direction'),
    ('Collinear vectors', 'Addition of anti-parallel vectors', 'prerequisite', 'SOURCE_SUPPORTED', 'p.26-27, adding two collinear vectors in opposite directions'),
    ('Orthogonal vectors', 'Addition of perpendicular vectors', 'prerequisite', 'SOURCE_SUPPORTED', 'p.29, adding two perpendicular vectors'),
    ('Components of a vector', 'Component method of vector addition', 'prerequisite', 'SOURCE_EXPLICIT', 'p.30-32, resolve each vector then sum components'),
    ('Vector resolution', 'Component method of vector addition', 'prerequisite', 'SOURCE_EXPLICIT', 'p.30-32, component method uses resolution'),
    ('Addition of perpendicular vectors', 'Component method of vector addition', 'prerequisite', 'SOURCE_SUPPORTED', 'p.32, R = sqrt(Rx^2 + Ry^2), tan^-1(Ry/Rx)'),
    ('Unit vector', 'Unit vector representation', 'prerequisite', 'SOURCE_EXPLICIT', 'p.35, A = Ax i_hat + Ay j_hat'),
    ('Components of a vector', 'Unit vector representation', 'prerequisite', 'SOURCE_EXPLICIT', 'p.35, expresses vector in terms of components and i_hat, j_hat'),
    ('Unit vector representation', 'Component method of vector addition', 'prerequisite', 'SOURCE_SUPPORTED', 'p.35, resultant using unit vectors'),
    -- Section 2.4: Product of vectors (pp. 39-42)
    ('Vector quantities', 'Scalar multiplication of a vector', 'prerequisite', 'SOURCE_EXPLICIT', 'p.40, multiplying vector A by scalar c'),
    ('Parallel vectors', 'Scalar multiplication of a vector', 'prerequisite', 'SOURCE_SUPPORTED', 'p.40, c>0 gives parallel vector'),
    ('Antiparallel vectors', 'Scalar multiplication of a vector', 'prerequisite', 'SOURCE_SUPPORTED', 'p.40, c<0 gives antiparallel vector'),
    ('Vector quantities', 'Scalar (dot) product', 'prerequisite', 'SOURCE_EXPLICIT', 'p.39, p.41, product of two vectors yielding a scalar'),
    ('Vector quantities', 'Vector (cross) product', 'prerequisite', 'SOURCE_EXPLICIT', 'p.39, product of two vectors yielding a vector'),
    ('Angle between vectors', 'Scalar (dot) product', 'prerequisite', 'SOURCE_EXPLICIT', 'p.41, A . B = AB cos(theta)'),
    ('Components of a vector', 'Scalar (dot) product', 'prerequisite', 'SOURCE_EXPLICIT', 'p.42, A . B = AxBx + AyBy'),
    ('Unit vector representation', 'Scalar (dot) product', 'prerequisite', 'SOURCE_SUPPORTED', 'p.42, Activity 2.6 proves AxBx + AyBy using unit vectors'),
    ('Components of a vector', 'Direction cosine', 'prerequisite', 'SOURCE_SUPPORTED', 'p.42, Exercise 2.11 cosine of angle with positive coordinate axis');

INSERT INTO concept_relationships (from_concept_id, to_concept_id, relationship_type, evidence_tier, notes)
SELECT f.id, t.id, r.rtype::relationship_type, r.tier::evidence_tier, r.notes
FROM _g11_u2_rel r
JOIN canonical_concepts f ON f.name = r.prereq
JOIN canonical_concepts t ON t.name = r.dependent
ON CONFLICT (from_concept_id, to_concept_id, relationship_type) DO NOTHING;

DO $$
DECLARE expected int; actual int;
BEGIN
    SELECT count(*) INTO expected FROM _g11_u2_rel;
    SELECT count(*) INTO actual
    FROM _g11_u2_rel r
    JOIN canonical_concepts f ON f.name = r.prereq
    JOIN canonical_concepts t ON t.name = r.dependent
    JOIN concept_relationships cr ON cr.from_concept_id = f.id
        AND cr.to_concept_id = t.id
        AND cr.relationship_type = r.rtype::relationship_type;
    IF actual <> expected THEN
        RAISE EXCEPTION 'G11 Unit 2 seed 049: expected % edges, found % (apply seeds 047-048 first)', expected, actual;
    END IF;
END $$;

COMMIT;
