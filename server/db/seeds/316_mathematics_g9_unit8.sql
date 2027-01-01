-- Seed: Mathematics Grade 9, Unit 8 "Vectors in Two Dimensions" (printed pp. 277-310, PDF 288-321).
-- Sections 8.1-8.5. Unit row inserted here (idempotent).
-- Reuses Physics concepts where the mathematical definition is identical and the Unit 8 body text covers them:
-- 'Scalar quantities', 'Vector quantities', 'Algebraic representation of a vector', 'Equal vectors',
-- 'Negative of a vector', 'Parallel vectors', 'Triangle law of vector addition',
-- 'Parallelogram law of vector addition', 'Components of a vector', 'Scalar multiplication of a vector',
-- 'Vector addition', 'Resultant vector', 'Vector subtraction'.
-- Reuses 'Displacement' (Physics) — Unit 8 defines displacement as directed distance (vector).
-- All other concepts are new and specific to this unit's body text.
-- Safety: aborts (and rolls back) if any link fails to resolve.

BEGIN;

-- 1. Mathematics subject and Grade 9 Unit 8 rows (Grade 9 already exists).
INSERT INTO subjects (name)
VALUES ('Mathematics')
ON CONFLICT (name) DO NOTHING;

INSERT INTO textbook_units (subject_id, grade_id, unit_number, title)
SELECT
    (SELECT id FROM subjects WHERE name = 'Mathematics'),
    (SELECT id FROM grades WHERE number = 9),
    8,
    'Vectors in Two Dimensions'
ON CONFLICT (subject_id, grade_id, unit_number) DO NOTHING;

UPDATE textbook_units
SET title = 'Vectors in Two Dimensions'
WHERE subject_id = (SELECT id FROM subjects WHERE name = 'Mathematics')
  AND grade_id = (SELECT id FROM grades WHERE number = 9)
  AND unit_number = 8;

-- 2. Subsections (book headings, first printed page).
INSERT INTO subsections (unit_id, title, page_number, body_read)
SELECT
    (SELECT id FROM textbook_units
     WHERE subject_id = (SELECT id FROM subjects WHERE name = 'Mathematics')
       AND grade_id = (SELECT id FROM grades WHERE number = 9)
       AND unit_number = 8),
    v.title, v.page_number, true
FROM (VALUES
    ('Vector and Scalar Quantities', 277),
    ('Representation of a Vector', 281),
    ('Vector Operations', 288),
    ('Position Vector', 299),
    ('Applications of Vectors in Two Dimensions', 303)
) AS v(title, page_number)
ON CONFLICT (unit_id, title) DO NOTHING;

-- 3. Canonical concepts (new; some reused from Physics via ON CONFLICT DO NOTHING).
-- Only concepts explicitly present in the Unit 8 body text are included.
INSERT INTO canonical_concepts (name, description)
VALUES
    -- 8.1 Vector and Scalar Quantities
    ('Scalar quantities', 'Quantities that are fully described by a magnitude (or numerical value) alone.'),
    ('Vector quantities', 'Quantities that are fully described by both a magnitude and a direction.'),
    ('Displacement', 'The change in an object position; a vector quantity with both magnitude and direction, as opposed to distance which is a scalar.'),

    -- 8.2 Representation of a Vector
    ('Directed line segment', 'A line segment with direction, used to represent a vector geometrically; denoted by an arrow over two points (e.g., AB⃗).'),
    ('Algebraic representation of a vector', 'A vector represented by a bold letter (e.g., a, u, v) or a letter with an arrow bar (e.g., a⃗, u⃗, v⃗).'),
    ('Initial point of a vector', 'The starting point of a directed line segment representing a vector (e.g., point A in AB⃗).'),
    ('Terminal point of a vector', 'The ending point of a directed line segment representing a vector (e.g., point B in AB⃗).'),
    ('Equal vectors', 'Two vectors are equal if and only if they have the same magnitude and the same direction.'),
    ('Negative of a vector', 'A vector with the same magnitude as a given vector but opposite direction; denoted −a⃗ or −AB⃗.'),
    ('Parallel vectors', 'Vectors that have the same or opposite direction; one can be written as a scalar multiple of the other.'),
    ('Column vector in two dimensions', 'A vector represented as a column vector (x, y) where x is the horizontal component and y is the vertical component.'),
    ('Magnitude of a vector', 'The length of the directed line segment representing a vector, denoted |a⃗| or |AB⃗|; for column vector (x, y), magnitude = √(x² + y²).'),
    ('Direction of a vector (bearing)', 'The direction of a vector on a plane given as an angle from a reference direction (e.g., N 53° E), using north/south then angle then east/west convention.'),

    -- 8.3 Vector Operations
    ('Triangle law of vector addition', 'For vectors AB⃗ = u and BC⃗ = v, the sum u + v = AC⃗ (the third side of the triangle); the resultant vector connects the initial point of the first to the terminal point of the second.'),
    ('Parallelogram law of vector addition', 'For two co-initial vectors a and b, complete the parallelogram; the diagonal from the common initial point is the resultant vector a + b.'),
    ('Vector addition', 'The operation of adding two vectors to obtain a resultant vector; for column vectors (p, q) + (r, s) = (p + r, q + s).'),
    ('Vector subtraction', 'Subtraction a − b is addition of a and the negative of b: a − b = a + (−b); for column vectors: (p, q) − (r, s) = (p − r, q − s).'),
    ('Scalar multiplication of a vector', 'For vector a and scalar k: k·a has magnitude |k| times the magnitude of a; direction same as a if k > 0, opposite if k < 0. For column vector: k·(x, y) = (kx, ky).'),
    ('Resultant vector', 'The single vector whose effect is the same as the individual vectors acting together; the sum of two or more vectors.'),

    -- 8.4 Position Vector
    ('Position vector', 'A vector that starts at the origin O = (0, 0); its components are the coordinates of its terminal point.'),
    ('Position vector notation (i, j)', 'A position vector u⃗ = (x, y) can be written as u⃗ = xi + yj, where i = (1, 0) and j = (0, 1) are unit vectors along the x- and y-axes; x and y are the components of u⃗.'),
    ('Unit vectors i and j', 'Vectors of magnitude 1 in the positive x- and y-directions respectively; i = (1, 0), j = (0, 1).'),
    ('Magnitude of position vector', 'For position vector u⃗ = xi + yj = (x, y), magnitude |u⃗| = √(x² + y²).'),
    ('Direction of position vector', 'The angle θ that the position vector makes with the positive x-axis; tan θ = y/x (for x ≠ 0).'),
    ('Position vector from initial and terminal points', 'For initial point A = (x₁, y₁) and terminal point B = (x₂, y₂), the position vector is (x₂ − x₁, y₂ − y₁).'),

    -- 8.5 Applications of Vectors in Two Dimensions (concepts defined in body text)
    ('Components of a vector', 'The horizontal and vertical parts of a vector; for a position vector u⃗ = xi + yj, x and y are the components.')
ON CONFLICT (name) DO NOTHING;

-- 4. Links.
CREATE TEMP TABLE _math_g9_u8_links (concept_name text, subsection_title text) ON COMMIT DROP;

INSERT INTO _math_g9_u8_links (concept_name, subsection_title) VALUES
    -- 8.1 Vector and Scalar Quantities
    ('Scalar quantities', 'Vector and Scalar Quantities'),
    ('Vector quantities', 'Vector and Scalar Quantities'),
    ('Displacement', 'Vector and Scalar Quantities'),
    -- 8.2 Representation of a Vector
    ('Directed line segment', 'Representation of a Vector'),
    ('Algebraic representation of a vector', 'Representation of a Vector'),
    ('Initial point of a vector', 'Representation of a Vector'),
    ('Terminal point of a vector', 'Representation of a Vector'),
    ('Equal vectors', 'Representation of a Vector'),
    ('Negative of a vector', 'Representation of a Vector'),
    ('Parallel vectors', 'Representation of a Vector'),
    ('Column vector in two dimensions', 'Representation of a Vector'),
    ('Magnitude of a vector', 'Representation of a Vector'),
    ('Direction of a vector (bearing)', 'Representation of a Vector'),
    -- 8.3 Vector Operations
    ('Triangle law of vector addition', 'Vector Operations'),
    ('Parallelogram law of vector addition', 'Vector Operations'),
    ('Vector addition', 'Vector Operations'),
    ('Vector subtraction', 'Vector Operations'),
    ('Scalar multiplication of a vector', 'Vector Operations'),
    ('Resultant vector', 'Vector Operations'),
    -- 8.4 Position Vector
    ('Position vector', 'Position Vector'),
    ('Position vector notation (i, j)', 'Position Vector'),
    ('Unit vectors i and j', 'Position Vector'),
    ('Magnitude of position vector', 'Position Vector'),
    ('Direction of position vector', 'Position Vector'),
    ('Position vector from initial and terminal points', 'Position Vector'),
    -- 8.5 Applications of Vectors in Two Dimensions
    ('Components of a vector', 'Applications of Vectors in Two Dimensions');

INSERT INTO concept_occurrences (canonical_concept_id, subsection_id)
SELECT cc.id, s.id
FROM _math_g9_u8_links l
JOIN canonical_concepts cc ON cc.name = l.concept_name
JOIN subsections s ON s.title = l.subsection_title
JOIN textbook_units tu ON tu.id = s.unit_id
JOIN subjects subj ON subj.id = tu.subject_id
JOIN grades g ON g.id = tu.grade_id
WHERE subj.name = 'Mathematics' AND g.number = 9 AND tu.unit_number = 8
ON CONFLICT (canonical_concept_id, subsection_id) DO NOTHING;

DO $$
DECLARE expected int; actual int;
BEGIN
    SELECT count(*) INTO expected FROM _math_g9_u8_links;
    SELECT count(*) INTO actual
    FROM _math_g9_u8_links l
    JOIN canonical_concepts cc ON cc.name = l.concept_name
    JOIN subsections s ON s.title = l.subsection_title
    JOIN textbook_units tu ON tu.id = s.unit_id
    JOIN subjects subj ON subj.id = tu.subject_id
    JOIN grades g ON g.id = tu.grade_id
    JOIN concept_occurrences co ON co.canonical_concept_id = cc.id AND co.subsection_id = s.id
    WHERE subj.name = 'Mathematics' AND g.number = 9 AND tu.unit_number = 8;
    IF actual <> expected THEN
        RAISE EXCEPTION 'Mathematics G9 Unit 8 seed 316: expected % links, found % (check subsection titles / concept names)', expected, actual;
    END IF;
END $$;

COMMIT;