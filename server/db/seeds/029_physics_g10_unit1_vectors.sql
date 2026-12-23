-- Seed: Physics Grade 10, Unit 1 "Vector Quantities"
-- Sections 1.1-1.5 (pages 1-17).
-- Reuses existing Grade 9 canonical_concepts: 'Physical quantity',
-- 'Scalar quantities', 'Vector quantities'.
-- Concepts are verbatim/near-verbatim textbook definitions.
-- Idempotent script. Follows the pattern of seeds 024/026/027.
-- Safety: aborts (and rolls back) if any link fails to resolve.

BEGIN;

-- 1. Grade 10 and Unit 1 rows.
INSERT INTO grades (number)
VALUES (10)
ON CONFLICT (number) DO NOTHING;

INSERT INTO textbook_units (subject_id, grade_id, unit_number, title)
SELECT
    (SELECT id FROM subjects WHERE name = 'Physics'),
    (SELECT id FROM grades WHERE number = 10),
    1,
    'Vector Quantities'
ON CONFLICT (subject_id, grade_id, unit_number) DO NOTHING;

UPDATE textbook_units
SET title = 'Vector Quantities'
WHERE subject_id = (SELECT id FROM subjects WHERE name = 'Physics')
  AND grade_id = (SELECT id FROM grades WHERE number = 10)
  AND unit_number = 1;

-- 2. Subsections (exact TOC / section headings without numbers, first printed page).
INSERT INTO subsections (unit_id, title, page_number, body_read)
SELECT
    (SELECT id FROM textbook_units
     WHERE subject_id = (SELECT id FROM subjects WHERE name = 'Physics')
       AND grade_id = (SELECT id FROM grades WHERE number = 10)
       AND unit_number = 1),
    v.title, v.page_number, true
FROM (VALUES
    ('Scalars and Vectors', 2),
    ('Vector representations', 3),
    ('Vector addition and subtraction', 6),
    ('Graphical method of vector addition', 8),
    ('Vector resolution', 14)
) AS v(title, page_number)
ON CONFLICT (unit_id, title) DO NOTHING;

-- 3. Canonical concepts (reused G9 names are skipped via ON CONFLICT DO NOTHING).
INSERT INTO canonical_concepts (name, description)
VALUES
    ('Physical quantity', 'Any number or sets of numbers used for a quantitative description of a physical phenomenon.'),
    ('Scalar quantities', 'Physical quantities that can be completely specified by a single number together with an appropriate unit of measurement; they have only magnitude.'),
    ('Vector quantities', 'Physical quantities that require both magnitude and direction for their complete description.'),
    ('Algebraic representation of a vector', 'Representing a vector by a bold face letter (A) or with an arrow over the letter (A with arrow). The magnitude alone is written as S or |S|.'),
    ('Graphical representation of a vector', 'Representing a vector geometrically by an arrow (an arrow-tipped line segment) drawn to scale, where the length of the arrow represents the magnitude and the arrow head represents the direction.'),
    ('Tail of a vector', 'The initial point of the arrow representing a vector.'),
    ('Head of a vector', 'The final point (arrow head) of the arrow representing a vector; it represents the vector direction.'),
    ('Scale (vector diagram)', 'A chosen ratio allowing us to translate the length of the arrow on a vector diagram into the vector''s magnitude (for example, 1 cm represents 2 N).'),
    ('Zero vector', 'Also called Null vector: a vector with zero magnitude and no direction.'),
    ('Unit vector', 'A vector that has magnitude equal to one.'),
    ('Equal vectors', 'Vectors that have the same magnitude and same direction.'),
    ('Negative of a vector', 'A vector that has the same magnitude but opposite direction to the given vector.'),
    ('Resultant vector', 'The single vector whose effect is the same as the individual vectors acting together.'),
    ('Vector addition', 'A means of finding the resultant of a number of vectors of the same kind, taking account of both their magnitude and direction. Scalars and vectors can never be added.'),
    ('Vector subtraction', 'Addition of the negative of a vector: A - B = A + (-B), where -B has the same magnitude as B but points in the opposite direction.'),
    ('Graphical method of vector addition', 'A method in which vectors are drawn to scale and the resultant is determined using a ruler and protractor. Primary techniques: triangle, parallelogram, and polygon methods.'),
    ('Triangle law of vector addition', 'Also called the head-to-tail method: when two vectors acting simultaneously on a body are represented in magnitude and direction by two sides of a triangle taken in order (head of first joined to tail of second), the resultant vector is given by the third side taken in the opposite order (tail of first to head of second).'),
    ('Parallelogram law of vector addition', 'If two vectors are represented by the two adjacent sides (both in magnitude and direction) of a parallelogram drawn from a point (joining their tails), then their resultant vector is represented completely by the diagonal of the parallelogram drawn from the same point.'),
    ('Polygon law of vector addition', 'Used for adding more than two vectors: place the tail end of each successive vector at the head end of the previous one; the resultant is obtained by drawing a vector from the tail end of the first to the head end of the last vector.'),
    ('Addition of parallel vectors', 'When two vectors A and B act in the same direction (parallel), the magnitude of the resultant is |R| = |A + B| and its direction is the common direction. This gives the maximum resultant.'),
    ('Addition of anti-parallel vectors', 'When two vectors A and B act in opposite directions (anti-parallel), the magnitude of the resultant is |R| = |A - B| and its direction is that of the larger vector. This gives the minimum resultant.'),
    ('Addition of perpendicular vectors', 'When two vectors A and B are perpendicular to each other, the magnitude of the resultant is |R| = sqrt(A^2 + B^2) by the Pythagoras theorem, and the direction is theta = tan^-1(B/A).'),
    ('Vector resolution', 'The process of breaking a single vector into its components which, when added together, give the original vector.'),
    ('Components of a vector', 'The vectors obtained by breaking down a single vector that sum to the original vector, typically Ax parallel to the x-axis and Ay parallel to the y-axis.'),
    ('Graphical method of vector resolution', 'Resolving a vector drawn to scale on x- and y-axes by constructing perpendicular projections from the arrow head to the axes, drawing Ax and Ay from the tail, and measuring their lengths using the scale.'),
    ('Trigonometric method of vector resolution', 'Finding rectangular components using trigonometry with angle theta measured counterclockwise from the positive x-axis: Ax = A cos(theta), Ay = A sin(theta), |A| = sqrt(Ax^2 + Ay^2), and theta = tan^-1(Ay/Ax).')
ON CONFLICT (name) DO NOTHING;

-- 4. Links.
CREATE TEMP TABLE _g10_u1_links (concept_name text, subsection_title text) ON COMMIT DROP;

INSERT INTO _g10_u1_links (concept_name, subsection_title) VALUES
    ('Physical quantity', 'Scalars and Vectors'),
    ('Scalar quantities', 'Scalars and Vectors'),
    ('Vector quantities', 'Scalars and Vectors'),
    ('Algebraic representation of a vector', 'Vector representations'),
    ('Graphical representation of a vector', 'Vector representations'),
    ('Tail of a vector', 'Vector representations'),
    ('Head of a vector', 'Vector representations'),
    ('Scale (vector diagram)', 'Vector representations'),
    ('Zero vector', 'Vector representations'),
    ('Unit vector', 'Vector representations'),
    ('Equal vectors', 'Vector representations'),
    ('Negative of a vector', 'Vector representations'),
    ('Resultant vector', 'Vector addition and subtraction'),
    ('Vector addition', 'Vector addition and subtraction'),
    ('Vector subtraction', 'Vector addition and subtraction'),
    ('Graphical method of vector addition', 'Graphical method of vector addition'),
    ('Triangle law of vector addition', 'Graphical method of vector addition'),
    ('Parallelogram law of vector addition', 'Graphical method of vector addition'),
    ('Polygon law of vector addition', 'Graphical method of vector addition'),
    ('Addition of parallel vectors', 'Graphical method of vector addition'),
    ('Addition of anti-parallel vectors', 'Graphical method of vector addition'),
    ('Addition of perpendicular vectors', 'Graphical method of vector addition'),
    ('Vector resolution', 'Vector resolution'),
    ('Components of a vector', 'Vector resolution'),
    ('Graphical method of vector resolution', 'Vector resolution'),
    ('Trigonometric method of vector resolution', 'Vector resolution');

INSERT INTO concept_occurrences (canonical_concept_id, subsection_id)
SELECT cc.id, s.id
FROM _g10_u1_links l
JOIN canonical_concepts cc ON cc.name = l.concept_name
JOIN subsections s ON s.title = l.subsection_title
JOIN textbook_units tu ON tu.id = s.unit_id
JOIN subjects subj ON subj.id = tu.subject_id
JOIN grades g ON g.id = tu.grade_id
WHERE subj.name = 'Physics' AND g.number = 10 AND tu.unit_number = 1
ON CONFLICT (canonical_concept_id, subsection_id) DO NOTHING;

DO $$
DECLARE expected int; actual int;
BEGIN
    SELECT count(*) INTO expected FROM _g10_u1_links;
    SELECT count(*) INTO actual
    FROM _g10_u1_links l
    JOIN canonical_concepts cc ON cc.name = l.concept_name
    JOIN subsections s ON s.title = l.subsection_title
    JOIN textbook_units tu ON tu.id = s.unit_id
    JOIN subjects subj ON subj.id = tu.subject_id
    JOIN grades g ON g.id = tu.grade_id
    JOIN concept_occurrences co ON co.canonical_concept_id = cc.id AND co.subsection_id = s.id
    WHERE subj.name = 'Physics' AND g.number = 10 AND tu.unit_number = 1;
    IF actual <> expected THEN
        RAISE EXCEPTION 'G10 Unit 1 seed 029: expected % links, found % (check subsection titles / concept names)', expected, actual;
    END IF;
END $$;

COMMIT;
