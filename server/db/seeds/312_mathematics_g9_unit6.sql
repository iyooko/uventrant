-- Seed: Mathematics Grade 9, Unit 6 "Regular Polygons" (printed pp. 207-238, PDF 218-249).
-- Sections 6.1-6.4. Unit row inserted here (idempotent).
-- No concept reuse from prior Maths units — all concepts below appear explicitly in Unit 6 body text.
-- Safety: aborts (and rolls back) if any link fails to resolve.

BEGIN;

-- 1. Unit 6 row (Mathematics subject and Grade 9 already exist from seed 300).
INSERT INTO textbook_units (subject_id, grade_id, unit_number, title)
SELECT
    (SELECT id FROM subjects WHERE name = 'Mathematics'),
    (SELECT id FROM grades WHERE number = 9),
    6,
    'Regular Polygons'
ON CONFLICT (subject_id, grade_id, unit_number) DO NOTHING;

UPDATE textbook_units
SET title = 'Regular Polygons'
WHERE subject_id = (SELECT id FROM subjects WHERE name = 'Mathematics')
  AND grade_id = (SELECT id FROM grades WHERE number = 9)
  AND unit_number = 6;

-- 2. Subsections (book headings, first printed page).
INSERT INTO subsections (unit_id, title, page_number, body_read)
SELECT
    (SELECT id FROM textbook_units
     WHERE subject_id = (SELECT id FROM subjects WHERE name = 'Mathematics')
       AND grade_id = (SELECT id FROM grades WHERE number = 9)
       AND unit_number = 6),
    v.title, v.page_number, true
FROM (VALUES
    ('Sum of Interior Angles of a Convex Polygon', 207),
    ('Sum of Exterior Angles of a Convex Polygon', 216),
    ('Measures of Each Interior Angle and Exterior Angle of a Regular Polygon', 221),
    ('Properties of Regular Polygons: Pentagon, Hexagon, Octagon and Decagon', 224)
) AS v(title, page_number)
ON CONFLICT (unit_id, title) DO NOTHING;

-- 3. Canonical concepts (all new; verified no name collisions with existing concepts).
-- Only concepts explicitly present in the Unit 6 body text are included.
INSERT INTO canonical_concepts (name, description)
VALUES
    -- 6.1 Sum of Interior Angles of a Convex Polygon
    ('Polygon', 'A simple closed plane figure formed by three or more line segments joined end to end, no two of which in succession are collinear.'),
    ('Side of a polygon', 'A line segment forming a polygon.'),
    ('Vertex of a polygon', 'The common end point of any two sides of a polygon.'),
    ('Interior angle', 'An angle formed inside a polygon by two adjacent sides.'),
    ('Naming polygons by number of sides', 'A polygon with n sides is called an n-gon (e.g., triangle 3-gon, quadrilateral 4-gon, pentagon 5-gon, hexagon 6-gon, heptagon 7-gon, octagon 8-gon, nonagon 9-gon, decagon 10-gon).'),
    ('Convex polygon', 'A polygon where the measure of each interior angle is less than 180°; all vertices point outwards. Equivalently, no side extension intersects the polygon.'),
    ('Concave polygon', 'A polygon with at least one interior angle measuring more than 180°; some vertices point inwards. Equivalently, at least one side extension intersects the polygon.'),
    ('Diagonal of a polygon', 'A line segment connecting two non-adjacent vertices of a polygon.'),
    ('Sum of interior angles of a polygon', 'For an n-sided polygon, the sum of interior angles is (n − 2) × 180°; derived by dividing the polygon into (n − 2) non-overlapping triangles.'),

    -- 6.2 Sum of Exterior Angles of a Convex Polygon
    ('Exterior angle of a polygon', 'An angle outside a convex polygon formed by one side and the extension of an adjacent side.'),
    ('Sum of exterior angles of a polygon', 'For any n-sided polygon, the sum of exterior angles is 360°; derived from n straight lines (n × 180°) minus sum of interior angles ((n − 2) × 180°).'),
    ('Interior-exterior angle pair', 'At each vertex of a polygon, the interior angle and exterior angle are supplementary (sum to 180°).'),

    -- 6.3 Measures of Each Interior Angle and Exterior Angle of a Regular Polygon
    ('Regular polygon', 'A convex polygon that is equiangular (all interior angles equal) and equilateral (all sides equal).'),
    ('Interior angle of a regular polygon', 'For an n-sided regular polygon, each interior angle measures (n − 2) × 180° / n.'),
    ('Exterior angle of a regular polygon', 'For an n-sided regular polygon, each exterior angle measures 360° / n.'),
    ('Central angle of a regular polygon', 'An angle formed at the center of the circumcircle by two consecutive radii to adjacent vertices; measures 360° / n.'),

    -- 6.4 Properties of Regular Polygons
    ('Line of symmetry', 'A line through which the two halves of a figure match exactly (mirror line); a figure can have multiple lines of symmetry.'),
    ('Symmetry of regular polygons', 'Every regular polygon is symmetrical; an n-sided regular polygon has exactly n lines of symmetry.'),
    ('Center of a regular polygon', 'The point where the lines of symmetry of a regular polygon meet; also the center of the circumcircle and incircle.'),
    ('Circumcircle of a regular polygon', 'A circle passing through all vertices of a regular polygon; its center is the polygon center and its radius is the distance from center to any vertex.'),
    ('Incircle of a regular polygon', 'A circle inscribed in a regular polygon touching each side at its midpoint; its radius is the apothem.'),
    ('Apothem of a regular polygon', 'A perpendicular segment from the midpoint of a side to the center of the circumscribed circle; also the radius of the incircle.'),
    ('Inscribed polygon', 'A polygon whose vertices all lie on a circle (the circle is circumscribed about the polygon).'),
    ('Circumscribed polygon', 'A polygon whose sides all touch a circle (the circle is inscribed in the polygon).'),
    ('Regular polygon formulas (side, apothem, perimeter, area)', 'For an n-sided regular polygon inscribed in a circle of radius r: side length s = 2r sin(180°/n), apothem a = r cos(180°/n), perimeter P = 2nr sin(180°/n), area A = ½ aP = nr² sin(180°/n) cos(180°/n).')
ON CONFLICT (name) DO NOTHING;

-- 4. Links.
CREATE TEMP TABLE _math_g9_u6_links (concept_name text, subsection_title text) ON COMMIT DROP;

INSERT INTO _math_g9_u6_links (concept_name, subsection_title) VALUES
    -- 6.1 Sum of Interior Angles of a Convex Polygon
    ('Polygon', 'Sum of Interior Angles of a Convex Polygon'),
    ('Side of a polygon', 'Sum of Interior Angles of a Convex Polygon'),
    ('Vertex of a polygon', 'Sum of Interior Angles of a Convex Polygon'),
    ('Interior angle', 'Sum of Interior Angles of a Convex Polygon'),
    ('Naming polygons by number of sides', 'Sum of Interior Angles of a Convex Polygon'),
    ('Convex polygon', 'Sum of Interior Angles of a Convex Polygon'),
    ('Concave polygon', 'Sum of Interior Angles of a Convex Polygon'),
    ('Diagonal of a polygon', 'Sum of Interior Angles of a Convex Polygon'),
    ('Sum of interior angles of a polygon', 'Sum of Interior Angles of a Convex Polygon'),
    -- 6.2 Sum of Exterior Angles of a Convex Polygon
    ('Exterior angle of a polygon', 'Sum of Exterior Angles of a Convex Polygon'),
    ('Sum of exterior angles of a polygon', 'Sum of Exterior Angles of a Convex Polygon'),
    ('Interior-exterior angle pair', 'Sum of Exterior Angles of a Convex Polygon'),
    -- 6.3 Measures of Each Interior Angle and Exterior Angle of a Regular Polygon
    ('Regular polygon', 'Measures of Each Interior Angle and Exterior Angle of a Regular Polygon'),
    ('Interior angle of a regular polygon', 'Measures of Each Interior Angle and Exterior Angle of a Regular Polygon'),
    ('Exterior angle of a regular polygon', 'Measures of Each Interior Angle and Exterior Angle of a Regular Polygon'),
    ('Central angle of a regular polygon', 'Measures of Each Interior Angle and Exterior Angle of a Regular Polygon'),
    -- 6.4 Properties of Regular Polygons
    ('Line of symmetry', 'Properties of Regular Polygons: Pentagon, Hexagon, Octagon and Decagon'),
    ('Symmetry of regular polygons', 'Properties of Regular Polygons: Pentagon, Hexagon, Octagon and Decagon'),
    ('Center of a regular polygon', 'Properties of Regular Polygons: Pentagon, Hexagon, Octagon and Decagon'),
    ('Circumcircle of a regular polygon', 'Properties of Regular Polygons: Pentagon, Hexagon, Octagon and Decagon'),
    ('Incircle of a regular polygon', 'Properties of Regular Polygons: Pentagon, Hexagon, Octagon and Decagon'),
    ('Apothem of a regular polygon', 'Properties of Regular Polygons: Pentagon, Hexagon, Octagon and Decagon'),
    ('Inscribed polygon', 'Properties of Regular Polygons: Pentagon, Hexagon, Octagon and Decagon'),
    ('Circumscribed polygon', 'Properties of Regular Polygons: Pentagon, Hexagon, Octagon and Decagon'),
    ('Regular polygon formulas (side, apothem, perimeter, area)', 'Properties of Regular Polygons: Pentagon, Hexagon, Octagon and Decagon');

INSERT INTO concept_occurrences (canonical_concept_id, subsection_id)
SELECT cc.id, s.id
FROM _math_g9_u6_links l
JOIN canonical_concepts cc ON cc.name = l.concept_name
JOIN subsections s ON s.title = l.subsection_title
JOIN textbook_units tu ON tu.id = s.unit_id
JOIN subjects subj ON subj.id = tu.subject_id
JOIN grades g ON g.id = tu.grade_id
WHERE subj.name = 'Mathematics' AND g.number = 9 AND tu.unit_number = 6
ON CONFLICT (canonical_concept_id, subsection_id) DO NOTHING;

DO $$
DECLARE expected int; actual int;
BEGIN
    SELECT count(*) INTO expected FROM _math_g9_u6_links;
    SELECT count(*) INTO actual
    FROM _math_g9_u6_links l
    JOIN canonical_concepts cc ON cc.name = l.concept_name
    JOIN subsections s ON s.title = l.subsection_title
    JOIN textbook_units tu ON tu.id = s.unit_id
    JOIN subjects subj ON subj.id = tu.subject_id
    JOIN grades g ON g.id = tu.grade_id
    JOIN concept_occurrences co ON co.canonical_concept_id = cc.id AND co.subsection_id = s.id
    WHERE subj.name = 'Mathematics' AND g.number = 9 AND tu.unit_number = 6;
    IF actual <> expected THEN
        RAISE EXCEPTION 'Mathematics G9 Unit 6 seed 312: expected % links, found % (check subsection titles / concept names)', expected, actual;
    END IF;
END $$;

COMMIT;