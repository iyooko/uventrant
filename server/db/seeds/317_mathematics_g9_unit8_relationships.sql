-- Seed: prerequisite graph edges for Mathematics Grade 9, Unit 8 "Vectors in Two Dimensions".
-- Convention: from_concept = the prerequisite, to_concept = the dependent concept.
-- Tiers follow migration 002: SOURCE_EXPLICIT / SOURCE_SUPPORTED / PEDAGOGICAL_INFERENCE / UNRESOLVED.
-- Requires seed 316 applied. Idempotent.
-- Safety: aborts (and rolls back) if any edge fails to resolve.
-- Only edges between concepts present in Unit 8 body text are included.
-- Application/worked-example concepts removed; edges to unused Physics concepts removed.

BEGIN;

CREATE TEMP TABLE _math_g9_u8_rel (prereq text, dependent text, rtype text, tier text, notes text) ON COMMIT DROP;

INSERT INTO _math_g9_u8_rel (prereq, dependent, rtype, tier, notes) VALUES
    -- 8.1 Vector and Scalar Quantities
    ('Scalar quantities', 'Vector quantities', 'prerequisite', 'SOURCE_EXPLICIT', 'p.278-279, scalars and vectors contrasted as two categories of physical quantities'),
    ('Scalar quantities', 'Displacement', 'prerequisite', 'SOURCE_EXPLICIT', 'p.280, distance (scalar) vs displacement (vector) contrasted'),
    ('Vector quantities', 'Displacement', 'prerequisite', 'SOURCE_EXPLICIT', 'p.280, displacement is a vector quantity (directed distance)'),

    -- 8.2 Representation of a Vector
    ('Vector quantities', 'Directed line segment', 'prerequisite', 'SOURCE_EXPLICIT', 'p.281, vector represented geometrically by a directed line segment'),
    ('Vector quantities', 'Algebraic representation of a vector', 'prerequisite', 'SOURCE_EXPLICIT', 'p.281, vector represented algebraically by bold letters or arrow notation'),
    ('Directed line segment', 'Initial point of a vector', 'prerequisite', 'SOURCE_EXPLICIT', 'p.281, point A in AB is the initial point'),
    ('Directed line segment', 'Terminal point of a vector', 'prerequisite', 'SOURCE_EXPLICIT', 'p.281, point B in AB is the terminal point'),
    ('Vector quantities', 'Equal vectors', 'prerequisite', 'SOURCE_EXPLICIT', 'p.282, equality defined for vectors'),
    ('Equal vectors', 'Negative of a vector', 'prerequisite', 'SOURCE_EXPLICIT', 'p.282-283, negative vector has same magnitude opposite direction'),
    ('Vector quantities', 'Parallel vectors', 'prerequisite', 'SOURCE_EXPLICIT', 'p.283, parallel vectors defined as having same or opposite direction'),
    ('Algebraic representation of a vector', 'Column vector in two dimensions', 'prerequisite', 'SOURCE_EXPLICIT', 'p.284, column vector form (x, y) as algebraic representation'),
    ('Column vector in two dimensions', 'Magnitude of a vector', 'prerequisite', 'SOURCE_EXPLICIT', 'p.285, |a| = sqrt(x^2 + y^2) for column vector (x, y)'),
    ('Magnitude of a vector', 'Direction of a vector (bearing)', 'prerequisite', 'SOURCE_EXPLICIT', 'p.287, direction given as angle from reference (e.g., N 53 E)'),

    -- 8.3 Vector Operations
    ('Vector quantities', 'Triangle law of vector addition', 'prerequisite', 'SOURCE_EXPLICIT', 'p.288-289, definition 8.3: sum of vectors u + v = w via triangle law'),
    ('Vector quantities', 'Parallelogram law of vector addition', 'prerequisite', 'SOURCE_EXPLICIT', 'p.290-291, parallelogram law for co-initial vectors'),
    ('Triangle law of vector addition', 'Vector addition', 'prerequisite', 'SOURCE_EXPLICIT', 'p.292-293, column vector addition (p+r, q+s) is algebraic version of triangle law'),
    ('Triangle law of vector addition', 'Vector subtraction', 'prerequisite', 'SOURCE_EXPLICIT', 'p.292, subtraction a - b = a + (-b) using triangle law'),
    ('Negative of a vector', 'Vector subtraction', 'prerequisite', 'SOURCE_EXPLICIT', 'p.292, subtraction uses negative vector'),
    ('Vector addition', 'Vector subtraction', 'prerequisite', 'SOURCE_EXPLICIT', 'p.293, column vector subtraction (p-r, q-s)'),
    ('Parallel vectors', 'Scalar multiplication of a vector', 'prerequisite', 'SOURCE_EXPLICIT', 'p.297, note: two vectors are parallel if one is scalar multiple of the other'),
    ('Vector quantities', 'Scalar multiplication of a vector', 'prerequisite', 'SOURCE_EXPLICIT', 'p.295-296, definition 8.4: k*a has magnitude |k| times, direction depends on sign of k'),
    ('Magnitude of a vector', 'Scalar multiplication of a vector', 'prerequisite', 'SOURCE_EXPLICIT', 'p.296, magnitude of k*a is |k| times magnitude of a'),
    ('Column vector in two dimensions', 'Scalar multiplication of a vector', 'prerequisite', 'SOURCE_EXPLICIT', 'p.298, k*(x, y) = (kx, ky) for column vectors'),
    ('Vector addition', 'Resultant vector', 'prerequisite', 'SOURCE_EXPLICIT', 'p.289, resultant vector is the sum of vectors (triangle/parallelogram law)'),
    ('Parallelogram law of vector addition', 'Resultant vector', 'prerequisite', 'SOURCE_EXPLICIT', 'p.291, resultant vector is the diagonal of the parallelogram'),

    -- 8.4 Position Vector
    ('Vector quantities', 'Position vector', 'prerequisite', 'SOURCE_EXPLICIT', 'p.299-300, definition 8.5: vectors starting at origin are position vectors'),
    ('Column vector in two dimensions', 'Position vector', 'prerequisite', 'SOURCE_EXPLICIT', 'p.300, position vector components are coordinates of terminal point'),
    ('Position vector', 'Position vector notation (i, j)', 'prerequisite', 'SOURCE_EXPLICIT', 'p.301, u = xi + yj notation for position vector'),
    ('Position vector notation (i, j)', 'Unit vectors i and j', 'prerequisite', 'SOURCE_EXPLICIT', 'p.301, i = (1,0) and j = (0,1) are unit vectors along axes'),
    ('Position vector notation (i, j)', 'Magnitude of position vector', 'prerequisite', 'SOURCE_EXPLICIT', 'p.301, |u| = sqrt(x^2 + y^2) for u = xi + yj'),
    ('Position vector', 'Direction of position vector', 'prerequisite', 'SOURCE_EXPLICIT', 'p.301-302, direction theta with tan theta = y/x'),
    ('Position vector', 'Position vector from initial and terminal points', 'prerequisite', 'SOURCE_EXPLICIT', 'p.300, position vector = (x2-x1, y2-y1) for A=(x1,y1), B=(x2,y2)'),

    -- 8.5 Applications of Vectors in Two Dimensions (concept: Components of a vector)
    ('Components of a vector', 'Position vector notation (i, j)', 'prerequisite', 'SOURCE_EXPLICIT', 'p.301, x and y are called components of u = xi + yj'),
    ('Components of a vector', 'Magnitude of position vector', 'prerequisite', 'SOURCE_EXPLICIT', 'p.301, |u| = sqrt(x^2 + y^2) uses components x and y'),
    ('Components of a vector', 'Magnitude of a vector', 'prerequisite', 'SOURCE_EXPLICIT', 'p.285, magnitude formula uses horizontal and vertical components'),
    ('Components of a vector', 'Vector addition', 'prerequisite', 'SOURCE_EXPLICIT', 'p.293, column vector addition adds corresponding components');

INSERT INTO concept_relationships (from_concept_id, to_concept_id, relationship_type, evidence_tier, notes)
SELECT f.id, t.id, r.rtype::relationship_type, r.tier::evidence_tier, r.notes
FROM _math_g9_u8_rel r
JOIN canonical_concepts f ON f.name = r.prereq
JOIN canonical_concepts t ON t.name = r.dependent
ON CONFLICT (from_concept_id, to_concept_id, relationship_type) DO NOTHING;

DO $$
DECLARE expected int; actual int;
BEGIN
    SELECT count(*) INTO expected FROM _math_g9_u8_rel;
    SELECT count(*) INTO actual
    FROM _math_g9_u8_rel r
    JOIN canonical_concepts f ON f.name = r.prereq
    JOIN canonical_concepts t ON t.name = r.dependent
    JOIN concept_relationships cr ON cr.from_concept_id = f.id
        AND cr.to_concept_id = t.id
        AND cr.relationship_type = r.rtype::relationship_type;
    IF actual <> expected THEN
        RAISE EXCEPTION 'Mathematics G9 Unit 8 seed 317: expected % edges, found % (apply seed 316 first)', expected, actual;
    END IF;
END $$;

COMMIT;