-- Seed: Physics Grade 11, Unit 2 "Vectors" (Part 1: Sections 2.1-2.2, pp. 17-25).
-- Reuses existing canonical_concepts: 'Scalar quantities', 'Vector quantities',
-- 'Graphical representation of a vector', 'Scale (vector diagram)', 'Equal vectors',
-- 'Zero vector', 'Unit vector', 'Negative of a vector',
-- 'Graphical method of vector addition', 'Resultant vector', 'Vector addition',
-- 'Triangle law of vector addition', 'Parallelogram law of vector addition',
-- 'Polygon law of vector addition', 'Vector subtraction'.
-- Concepts are verbatim/near-verbatim textbook definitions.
-- Idempotent script. Follows the pattern of seeds 024/026/027/029.
-- Safety: aborts (and rolls back) if any link fails to resolve.

BEGIN;

-- 1. Unit 2 row (Physics and Grade 11 inserted in seed 045).
INSERT INTO textbook_units (subject_id, grade_id, unit_number, title)
SELECT
    (SELECT id FROM subjects WHERE name = 'Physics'),
    (SELECT id FROM grades WHERE number = 11),
    2,
    'Vectors'
ON CONFLICT (subject_id, grade_id, unit_number) DO NOTHING;

UPDATE textbook_units
SET title = 'Vectors'
WHERE subject_id = (SELECT id FROM subjects WHERE name = 'Physics')
  AND grade_id = (SELECT id FROM grades WHERE number = 11)
  AND unit_number = 2;

-- 2. Subsections (all 4 exact headings without numbers, first printed page).
INSERT INTO subsections (unit_id, title, page_number, body_read)
SELECT
    (SELECT id FROM textbook_units
     WHERE subject_id = (SELECT id FROM subjects WHERE name = 'Physics')
       AND grade_id = (SELECT id FROM grades WHERE number = 11)
       AND unit_number = 2),
    v.title, v.page_number, true
FROM (VALUES
    ('Vectors and Types of Vectors', 17),
    ('Graphical Method of Addition of Vectors in Two Dimensions (2-D)', 21),
    ('Algebraic Method of addition of vectors in Two Dimensions (2-D)', 26),
    ('Product of Vectors', 39)
) AS v(title, page_number)
ON CONFLICT (unit_id, title) DO NOTHING;

-- 3. Canonical concepts (reused names are skipped via ON CONFLICT DO NOTHING).
INSERT INTO canonical_concepts (name, description)
VALUES
    ('Scalar quantities', 'Physical quantities such as mass, speed, distance, and density that can be expressed completely by their magnitudes and units only.'),
    ('Vector quantities', 'Physical quantities such as force, velocity, acceleration, and displacement that need both magnitude and direction for their specification.'),
    ('Graphical representation of a vector', 'Representing a vector graphically by an arrow drawn to scale, where the length represents magnitude and the tip represents direction.'),
    ('Scale (vector diagram)', 'A chosen ratio used when drawing diagrams with vectors, similar to map scales (for example, 1 cm represents 10 km).'),
    ('Parallel vectors', 'Vectors that are in the same direction.'),
    ('Antiparallel vectors', 'Vectors that have opposite directions, whether their magnitudes are the same or not.'),
    ('Equal vectors', 'Two vectors representing the same quantity that have the same magnitude and the same direction, no matter where they are located in space.'),
    ('Collinear vectors', 'Vectors that lie along the same line or parallel lines. Two vectors are collinear if they are parallel to the same line irrespective of their magnitudes and direction.'),
    ('Co-planar vectors', 'Three or more vectors lying in the same plane or parallel to the same plane.'),
    ('Zero vector', 'A vector whose magnitude is zero and whose starting point coincides with the terminal point.'),
    ('Orthogonal vectors', 'Vectors that are perpendicular to one another.'),
    ('Unit vector', 'A vector which has a magnitude of unit length (one), with no unit, used to represent direction in space.'),
    ('Negative of a vector', 'A vector having the same magnitude as the original vector but the opposite direction, denoted -A.'),
    ('Graphical method of vector addition', 'Determining the resultant of two or more vectors using scale diagrams, commonly used in navigation via the triangle, parallelogram, and polygon laws.'),
    ('Translating a vector', 'Displacing a vector parallel to itself without changing its length or direction, leaving the vector unaltered.'),
    ('Resultant vector', 'The vector sum of two or more vectors, equivalent to a single vector producing the same final result.'),
    ('Vector addition', 'Combining two or more vectors of the same kind and same units, taking account of both magnitude and direction.'),
    ('Triangle law of vector addition', 'Placing two vectors head to tail so that the arrow drawn from the tail of the first vector to the head of the second vector represents the resultant.'),
    ('Parallelogram law of vector addition', 'Adding two vectors graphically by placing them tail to tail as adjacent sides of a parallelogram; the diagonal drawn from their common tails to the opposite corner represents the resultant.'),
    ('Polygon law of vector addition', 'Adding more than two vectors by placing the tail of each next vector at the head of the previous one; the vector from the tail of the first to the head of the last represents the resultant.'),
    ('Vector subtraction', 'Subtracting vector B from vector A by adding the negative of B: C = A - B = A + (-B).')
ON CONFLICT (name) DO NOTHING;

-- 4. Links.
CREATE TEMP TABLE _g11_u2a_links (concept_name text, subsection_title text) ON COMMIT DROP;

INSERT INTO _g11_u2a_links (concept_name, subsection_title) VALUES
    ('Scalar quantities', 'Vectors and Types of Vectors'),
    ('Vector quantities', 'Vectors and Types of Vectors'),
    ('Graphical representation of a vector', 'Vectors and Types of Vectors'),
    ('Scale (vector diagram)', 'Vectors and Types of Vectors'),
    ('Parallel vectors', 'Vectors and Types of Vectors'),
    ('Antiparallel vectors', 'Vectors and Types of Vectors'),
    ('Equal vectors', 'Vectors and Types of Vectors'),
    ('Collinear vectors', 'Vectors and Types of Vectors'),
    ('Co-planar vectors', 'Vectors and Types of Vectors'),
    ('Zero vector', 'Vectors and Types of Vectors'),
    ('Orthogonal vectors', 'Vectors and Types of Vectors'),
    ('Unit vector', 'Vectors and Types of Vectors'),
    ('Negative of a vector', 'Vectors and Types of Vectors'),
    ('Graphical method of vector addition', 'Graphical Method of Addition of Vectors in Two Dimensions (2-D)'),
    ('Translating a vector', 'Graphical Method of Addition of Vectors in Two Dimensions (2-D)'),
    ('Resultant vector', 'Graphical Method of Addition of Vectors in Two Dimensions (2-D)'),
    ('Vector addition', 'Graphical Method of Addition of Vectors in Two Dimensions (2-D)'),
    ('Triangle law of vector addition', 'Graphical Method of Addition of Vectors in Two Dimensions (2-D)'),
    ('Parallelogram law of vector addition', 'Graphical Method of Addition of Vectors in Two Dimensions (2-D)'),
    ('Polygon law of vector addition', 'Graphical Method of Addition of Vectors in Two Dimensions (2-D)'),
    ('Vector subtraction', 'Graphical Method of Addition of Vectors in Two Dimensions (2-D)');

INSERT INTO concept_occurrences (canonical_concept_id, subsection_id)
SELECT cc.id, s.id
FROM _g11_u2a_links l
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
    SELECT count(*) INTO expected FROM _g11_u2a_links;
    SELECT count(*) INTO actual
    FROM _g11_u2a_links l
    JOIN canonical_concepts cc ON cc.name = l.concept_name
    JOIN subsections s ON s.title = l.subsection_title
    JOIN textbook_units tu ON tu.id = s.unit_id
    JOIN subjects subj ON subj.id = tu.subject_id
    JOIN grades g ON g.id = tu.grade_id
    JOIN concept_occurrences co ON co.canonical_concept_id = cc.id AND co.subsection_id = s.id
    WHERE subj.name = 'Physics' AND g.number = 11 AND tu.unit_number = 2;
    IF actual <> expected THEN
        RAISE EXCEPTION 'G11 Unit 2 seed 047: expected % links, found % (check subsection titles / concept names)', expected, actual;
    END IF;
END $$;

COMMIT;
