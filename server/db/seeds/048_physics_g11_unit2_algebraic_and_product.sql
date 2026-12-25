-- Seed: Physics Grade 11, Unit 2 "Vectors" (Part 2: Sections 2.3-2.4, pp. 26-43).
-- Requires seed 047 (creates Unit 2 and subsections).
-- Reuses existing canonical_concepts: 'Addition of parallel vectors',
-- 'Addition of anti-parallel vectors', 'Addition of perpendicular vectors',
-- 'Components of a vector', 'Vector resolution', 'Unit vector'.
-- Concepts are verbatim/near-verbatim textbook definitions.
-- Idempotent script. Follows the pattern of seeds 024/026/027/029.
-- Safety: aborts (and rolls back) if any link fails to resolve.

BEGIN;

-- 1. Canonical concepts (reused names are skipped via ON CONFLICT DO NOTHING).
INSERT INTO canonical_concepts (name, description)
VALUES
    ('Addition of parallel vectors', 'For two collinear vectors acting in the same direction, the resultant magnitude equals the sum of their magnitudes (R = F1 + F2) and points in the common direction.'),
    ('Addition of anti-parallel vectors', 'For two collinear vectors acting in opposite directions, the resultant magnitude equals the absolute difference of their magnitudes (R = |F1 - F2|) and points along the larger vector.'),
    ('Addition of perpendicular vectors', 'Using the Pythagorean theorem for the magnitude (c = sqrt(a^2 + b^2)) and trigonometry (sin, cos, tan) for the direction angle of two perpendicular vectors.'),
    ('Components of a vector', 'The projections of a vector on the coordinate axes (Ax = A cos(theta) and Ay = A sin(theta) when theta is measured from the +x axis). Components are numbers, whereas Ax_vec and Ay_vec are vector components.'),
    ('Vector resolution', 'Breaking a vector into its components along chosen coordinate axes.'),
    ('Component method of vector addition', 'A general analytic method: resolve each vector into x and y components, sum them (Rx = Ax + Bx, Ry = Ay + By), then find R = sqrt(Rx^2 + Ry^2) and theta = tan^-1(Ry/Rx) taking component signs into account.'),
    ('Unit vector', 'A vector of magnitude one, with no unit, denoted with a hat symbol to represent direction in space.'),
    ('Unit vector representation', 'Writing a 2-D vector using orthogonal unit vectors i_hat (+x) and j_hat (+y): A = Ax i_hat + Ay j_hat. The unit vector along a non-zero vector A is U_A = A / |A|.'),
    ('Scalar multiplication of a vector', 'Multiplying a vector A by a scalar c gives cA with magnitude |c|A; it is parallel to A if c > 0 and antiparallel to A if c < 0.'),
    ('Vector (cross) product', 'A product of two vectors that yields another vector quantity (distinct from the scalar/dot product).'),
    ('Scalar (dot) product', 'A product of two vectors yielding a scalar quantity: A . B = AB cos(theta) = AxBx + AyBy. It can be positive, negative, or zero depending on cos(theta).'),
    ('Angle between vectors', 'The angle (0 to 180 degrees) formed by two vectors when placed tail to tail.'),
    ('Direction cosine', 'The cosine of the angle between a vector and a positive coordinate axis (cos(alpha) = Ax/A, cos(beta) = Ay/A).')
ON CONFLICT (name) DO NOTHING;

-- 2. Links.
CREATE TEMP TABLE _g11_u2b_links (concept_name text, subsection_title text) ON COMMIT DROP;

INSERT INTO _g11_u2b_links (concept_name, subsection_title) VALUES
    ('Addition of parallel vectors', 'Algebraic Method of addition of vectors in Two Dimensions (2-D)'),
    ('Addition of anti-parallel vectors', 'Algebraic Method of addition of vectors in Two Dimensions (2-D)'),
    ('Addition of perpendicular vectors', 'Algebraic Method of addition of vectors in Two Dimensions (2-D)'),
    ('Components of a vector', 'Algebraic Method of addition of vectors in Two Dimensions (2-D)'),
    ('Vector resolution', 'Algebraic Method of addition of vectors in Two Dimensions (2-D)'),
    ('Component method of vector addition', 'Algebraic Method of addition of vectors in Two Dimensions (2-D)'),
    ('Unit vector', 'Algebraic Method of addition of vectors in Two Dimensions (2-D)'),
    ('Unit vector representation', 'Algebraic Method of addition of vectors in Two Dimensions (2-D)'),
    ('Scalar multiplication of a vector', 'Product of Vectors'),
    ('Vector (cross) product', 'Product of Vectors'),
    ('Scalar (dot) product', 'Product of Vectors'),
    ('Angle between vectors', 'Product of Vectors'),
    ('Direction cosine', 'Product of Vectors');

INSERT INTO concept_occurrences (canonical_concept_id, subsection_id)
SELECT cc.id, s.id
FROM _g11_u2b_links l
JOIN canonical_concepts cc ON cc.name = l.concept_name
JOIN subsections s ON s.title = l.subsection_title
JOIN textbook_units tu ON tu.id = s.unit_id
JOIN subjects subj ON subj.id = tu.subject_id
JOIN grades g ON g.id = tu.grade_id
WHERE subj.name = 'Physics' AND g.number = 11 AND tu.unit_number = 2
ON CONFLICT (canonical_concept_id, subsection_id) DO NOTHING;

DO $$
DECLARE expected int; actual int;
BEGIN
    SELECT count(*) INTO expected FROM _g11_u2b_links;
    SELECT count(*) INTO actual
    FROM _g11_u2b_links l
    JOIN canonical_concepts cc ON cc.name = l.concept_name
    JOIN subsections s ON s.title = l.subsection_title
    JOIN textbook_units tu ON tu.id = s.unit_id
    JOIN subjects subj ON subj.id = tu.subject_id
    JOIN grades g ON g.id = tu.grade_id
    JOIN concept_occurrences co ON co.canonical_concept_id = cc.id AND co.subsection_id = s.id
    WHERE subj.name = 'Physics' AND g.number = 11 AND tu.unit_number = 2;
    IF actual <> expected THEN
        RAISE EXCEPTION 'G11 Unit 2 seed 048: expected % links, found % (apply seed 047 first)', expected, actual;
    END IF;
END $$;

COMMIT;
