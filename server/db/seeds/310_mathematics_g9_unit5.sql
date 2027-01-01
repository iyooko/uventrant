-- Seed: Mathematics Grade 9, Unit 5 "Introduction to Trigonometry" (printed pp. 185-206, PDF 196-217).
-- Sections 5.1-5.2. Unit row inserted here (idempotent).
-- No concept reuse from prior Maths units — all concepts below appear explicitly in Unit 5 body text.
-- Safety: aborts (and rolls back) if any link fails to resolve.

BEGIN;

-- 1. Unit 5 row (Mathematics subject and Grade 9 already exist from seed 300).
INSERT INTO textbook_units (subject_id, grade_id, unit_number, title)
SELECT
    (SELECT id FROM subjects WHERE name = 'Mathematics'),
    (SELECT id FROM grades WHERE number = 9),
    5,
    'Introduction to Trigonometry'
ON CONFLICT (subject_id, grade_id, unit_number) DO NOTHING;

UPDATE textbook_units
SET title = 'Introduction to Trigonometry'
WHERE subject_id = (SELECT id FROM subjects WHERE name = 'Mathematics')
  AND grade_id = (SELECT id FROM grades WHERE number = 9)
  AND unit_number = 5;

-- 2. Subsections (book headings, first printed page).
INSERT INTO subsections (unit_id, title, page_number, body_read)
SELECT
    (SELECT id FROM textbook_units
     WHERE subject_id = (SELECT id FROM subjects WHERE name = 'Mathematics')
       AND grade_id = (SELECT id FROM grades WHERE number = 9)
       AND unit_number = 5),
    v.title, v.page_number, true
FROM (VALUES
    ('Revision on Right-angled Triangles', 185),
    ('Trigonometric Ratios', 190)
) AS v(title, page_number)
ON CONFLICT (unit_id, title) DO NOTHING;

-- 3. Canonical concepts (all new; verified no name collisions with existing concepts).
-- Only concepts explicitly present in the Unit 5 body text are included.
INSERT INTO canonical_concepts (name, description)
VALUES
    -- 5.1 Revision on Right-angled Triangles
    ('Right-angled triangle', 'A triangle that has one angle equal to 90°; the side opposite the right angle is the hypotenuse, the other two sides are the base and perpendicular side.'),
    ('Hypotenuse', 'The side opposite the right angle in a right-angled triangle; always the longest side.'),
    ('Base and perpendicular side', 'The two sides of a right-angled triangle that are adjacent to the right angle; denoted b (base) and p (perpendicular).'),
    ('Pythagoras theorem', 'In a right-angled triangle with hypotenuse h and other sides b and p, the relation b² + p² = h² holds.'),
    ('Isosceles right-angled triangle', 'A right-angled triangle where the two acute angles are each 45°; the base and perpendicular side are equal in length.'),
    ('Converse of Pythagoras theorem', 'If in a triangle the sides satisfy b² + p² = h² (with h the longest side), then the angle opposite h is a right angle (90°).'),

    -- 5.2 Trigonometric Ratios
    ('Trigonometry', 'The branch of mathematics that studies the relationships between the sides and angles of triangles; from Greek trigonon (triangle) and metron (measure).'),
    ('Trigonometric ratio', 'A ratio of two sides of a right-angled triangle with respect to one of its acute angles; remains constant for a given angle regardless of triangle size.'),
    ('Sine (sin)', 'For an acute angle A in a right-angled triangle, the ratio of the side opposite A to the hypotenuse: sin A = opposite / hypotenuse.'),
    ('Cosine (cos)', 'For an acute angle A in a right-angled triangle, the ratio of the side adjacent to A to the hypotenuse: cos A = adjacent / hypotenuse.'),
    ('Tangent (tan)', 'For an acute angle A in a right-angled triangle, the ratio of the side opposite A to the side adjacent to A: tan A = opposite / adjacent.'),
    ('Special angle (trigonometry)', 'An acute angle (0°, 30°, 45°, 60°, 90°) whose trigonometric ratios have exact values expressible in radical form.'),
    ('Trigonometric values of special angles', 'Exact values of sin, cos, tan for 0°, 30°, 45°, 60°, 90°: e.g. sin 30° = 1/2, cos 45° = 1/√2, tan 60° = √3, tan 90° is undefined.'),
    ('Trigonometric table', 'A table of approximate values of sin θ, cos θ, tan θ for acute angles (0° ≤ θ ≤ 90°) constructed by advanced arithmetical processes; found at the back of the textbook.'),
    ('Reading trigonometric values from table', 'Procedure: identify the ratio column (first row for 0°–45°, last row for 45°–90°), move down/up to the required degree, the intersection gives the value.'),
    ('Finding angle from trigonometric value', 'Using a trigonometric table in reverse: locate the given value in the appropriate ratio column, read the corresponding degree; if not exact, approximate to the nearest degree.'),
    ('Complementary angle relationship', 'In a right-angled triangle with acute angles A and C, sin A = cos C and sin C = cos A, because A + C = 90°.')
ON CONFLICT (name) DO NOTHING;

-- 4. Links.
CREATE TEMP TABLE _math_g9_u5_links (concept_name text, subsection_title text) ON COMMIT DROP;

INSERT INTO _math_g9_u5_links (concept_name, subsection_title) VALUES
    -- 5.1 Revision on Right-angled Triangles
    ('Right-angled triangle', 'Revision on Right-angled Triangles'),
    ('Hypotenuse', 'Revision on Right-angled Triangles'),
    ('Base and perpendicular side', 'Revision on Right-angled Triangles'),
    ('Pythagoras theorem', 'Revision on Right-angled Triangles'),
    ('Isosceles right-angled triangle', 'Revision on Right-angled Triangles'),
    ('Converse of Pythagoras theorem', 'Revision on Right-angled Triangles'),
    -- 5.2 Trigonometric Ratios
    ('Trigonometry', 'Trigonometric Ratios'),
    ('Trigonometric ratio', 'Trigonometric Ratios'),
    ('Sine (sin)', 'Trigonometric Ratios'),
    ('Cosine (cos)', 'Trigonometric Ratios'),
    ('Tangent (tan)', 'Trigonometric Ratios'),
    ('Special angle (trigonometry)', 'Trigonometric Ratios'),
    ('Trigonometric values of special angles', 'Trigonometric Ratios'),
    ('Trigonometric table', 'Trigonometric Ratios'),
    ('Reading trigonometric values from table', 'Trigonometric Ratios'),
    ('Finding angle from trigonometric value', 'Trigonometric Ratios'),
    ('Complementary angle relationship', 'Trigonometric Ratios');

INSERT INTO concept_occurrences (canonical_concept_id, subsection_id)
SELECT cc.id, s.id
FROM _math_g9_u5_links l
JOIN canonical_concepts cc ON cc.name = l.concept_name
JOIN subsections s ON s.title = l.subsection_title
JOIN textbook_units tu ON tu.id = s.unit_id
JOIN subjects subj ON subj.id = tu.subject_id
JOIN grades g ON g.id = tu.grade_id
WHERE subj.name = 'Mathematics' AND g.number = 9 AND tu.unit_number = 5
ON CONFLICT (canonical_concept_id, subsection_id) DO NOTHING;

DO $$
DECLARE expected int; actual int;
BEGIN
    SELECT count(*) INTO expected FROM _math_g9_u5_links;
    SELECT count(*) INTO actual
    FROM _math_g9_u5_links l
    JOIN canonical_concepts cc ON cc.name = l.concept_name
    JOIN subsections s ON s.title = l.subsection_title
    JOIN textbook_units tu ON tu.id = s.unit_id
    JOIN subjects subj ON subj.id = tu.subject_id
    JOIN grades g ON g.id = tu.grade_id
    JOIN concept_occurrences co ON co.canonical_concept_id = cc.id AND co.subsection_id = s.id
    WHERE subj.name = 'Mathematics' AND g.number = 9 AND tu.unit_number = 5;
    IF actual <> expected THEN
        RAISE EXCEPTION 'Mathematics G9 Unit 5 seed 310: expected % links, found % (check subsection titles / concept names)', expected, actual;
    END IF;
END $$;

COMMIT;