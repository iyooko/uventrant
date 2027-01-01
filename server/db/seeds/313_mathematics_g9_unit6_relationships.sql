-- Seed: prerequisite graph edges for Mathematics Grade 9, Unit 6 "Regular Polygons".
-- Convention: from_concept = the prerequisite, to_concept = the dependent concept.
-- Tiers follow migration 002: SOURCE_EXPLICIT / SOURCE_SUPPORTED / PEDAGOGICAL_INFERENCE / UNRESOLVED.
-- Requires seed 312 applied. Idempotent.
-- Safety: aborts (and rolls back) if any edge fails to resolve.
-- Only edges between concepts present in Unit 6 body text are included.

BEGIN;

CREATE TEMP TABLE _math_g9_u6_rel (prereq text, dependent text, rtype text, tier text, notes text) ON COMMIT DROP;

INSERT INTO _math_g9_u6_rel (prereq, dependent, rtype, tier, notes) VALUES
    -- 6.1 Sum of Interior Angles of a Convex Polygon
    ('Polygon', 'Side of a polygon', 'prerequisite', 'SOURCE_EXPLICIT', 'p.209, definition 6.1: the line segments forming the polygon are called sides'),
    ('Polygon', 'Vertex of a polygon', 'prerequisite', 'SOURCE_EXPLICIT', 'p.209, definition 6.1: the common end point of any two sides is called vertex'),
    ('Polygon', 'Interior angle', 'prerequisite', 'SOURCE_EXPLICIT', 'p.209, definition 6.1: the angles formed inside the polygon are called interior angles'),
    ('Polygon', 'Naming polygons by number of sides', 'prerequisite', 'SOURCE_EXPLICIT', 'p.209-210, n-sided polygon is called n-gon; table 6.1 lists names by number of sides'),
    ('Polygon', 'Diagonal of a polygon', 'prerequisite', 'SOURCE_EXPLICIT', 'p.212, figure 6.3: a line segment from one vertex to its opposite vertex is a diagonal'),
    ('Interior angle', 'Convex polygon', 'prerequisite', 'SOURCE_EXPLICIT', 'p.210, definition 6.2: convex polygon when each interior angle < 180°'),
    ('Interior angle', 'Concave polygon', 'prerequisite', 'SOURCE_EXPLICIT', 'p.210, definition 6.2: concave polygon when at least one interior angle > 180°'),
    ('Convex polygon', 'Diagonal of a polygon', 'prerequisite', 'SOURCE_SUPPORTED', 'p.212, diagonal used in convex quadrilateral to divide into triangles'),
    ('Polygon', 'Sum of interior angles of a polygon', 'prerequisite', 'SOURCE_EXPLICIT', 'p.212-214, sum of interior angles formula derived by dividing polygon into triangles'),
    ('Diagonal of a polygon', 'Sum of interior angles of a polygon', 'prerequisite', 'SOURCE_EXPLICIT', 'p.212-213, diagonals divide polygon into triangles to compute sum'),

    -- 6.2 Sum of Exterior Angles of a Convex Polygon
    ('Polygon', 'Exterior angle of a polygon', 'prerequisite', 'SOURCE_EXPLICIT', 'p.216, definition 6.3: exterior angle formed by one side and extension of adjacent side'),
    ('Interior angle', 'Exterior angle of a polygon', 'prerequisite', 'SOURCE_EXPLICIT', 'p.218, interior and exterior angles at a vertex sum to 180°'),
    ('Sum of interior angles of a polygon', 'Sum of exterior angles of a polygon', 'prerequisite', 'SOURCE_EXPLICIT', 'p.219, sum of exterior = n×180° − (n−2)×180° = 360°'),
    ('Interior-exterior angle pair', 'Sum of exterior angles of a polygon', 'prerequisite', 'SOURCE_EXPLICIT', 'p.219, note: at each vertex interior + exterior = 180°'),
    ('Exterior angle of a polygon', 'Interior-exterior angle pair', 'prerequisite', 'SOURCE_EXPLICIT', 'p.218, exterior angle and its adjacent interior angle form a straight line (180°)'),

    -- 6.3 Measures of Each Interior Angle and Exterior Angle of a Regular Polygon
    ('Polygon', 'Regular polygon', 'prerequisite', 'SOURCE_EXPLICIT', 'p.222, definition 6.4: regular polygon is equiangular and equilateral'),
    ('Convex polygon', 'Regular polygon', 'prerequisite', 'SOURCE_EXPLICIT', 'p.222, regular polygon is a convex polygon with all sides and angles equal'),
    ('Sum of interior angles of a polygon', 'Interior angle of a regular polygon', 'prerequisite', 'SOURCE_EXPLICIT', 'p.222-223, each interior angle = (n−2)×180° / n using sum formula'),
    ('Sum of exterior angles of a polygon', 'Exterior angle of a regular polygon', 'prerequisite', 'SOURCE_EXPLICIT', 'p.223, each exterior angle = 360° / n using sum of exterior angles'),
    ('Regular polygon', 'Interior angle of a regular polygon', 'prerequisite', 'SOURCE_EXPLICIT', 'p.222, regular polygon is equiangular so all interior angles equal'),
    ('Regular polygon', 'Exterior angle of a regular polygon', 'prerequisite', 'SOURCE_EXPLICIT', 'p.223, regular polygon has equal exterior angles'),
    ('Exterior angle of a regular polygon', 'Central angle of a regular polygon', 'prerequisite', 'SOURCE_EXPLICIT', 'p.227-228, both central angle and exterior angle = 360°/n for regular polygon'),
    ('Regular polygon', 'Central angle of a regular polygon', 'prerequisite', 'SOURCE_EXPLICIT', 'p.227, central angle defined for regular polygon inscribed in circle'),

    -- 6.4 Properties of Regular Polygons
    ('Regular polygon', 'Line of symmetry', 'prerequisite', 'SOURCE_EXPLICIT', 'p.224-225, all regular polygons are symmetrical shapes with lines of symmetry'),
    ('Regular polygon', 'Symmetry of regular polygons', 'prerequisite', 'SOURCE_EXPLICIT', 'p.225, n-sided regular polygon has exactly n lines of symmetry'),
    ('Line of symmetry', 'Center of a regular polygon', 'prerequisite', 'SOURCE_EXPLICIT', 'p.225, lines of symmetry meet at a point called center of the polygon'),
    ('Center of a regular polygon', 'Circumcircle of a regular polygon', 'prerequisite', 'SOURCE_EXPLICIT', 'p.227, center is center of circumcircle; radius = distance to vertices'),
    ('Center of a regular polygon', 'Incircle of a regular polygon', 'prerequisite', 'SOURCE_EXPLICIT', 'p.227-228, incircle radius = apothem = perpendicular from center to side'),
    ('Center of a regular polygon', 'Apothem of a regular polygon', 'prerequisite', 'SOURCE_EXPLICIT', 'p.228, apothem is perpendicular from center to side midpoint'),
    ('Circumcircle of a regular polygon', 'Inscribed polygon', 'prerequisite', 'SOURCE_EXPLICIT', 'p.233, polygon inscribed in circle means all vertices lie on circumcircle'),
    ('Incircle of a regular polygon', 'Circumscribed polygon', 'prerequisite', 'SOURCE_EXPLICIT', 'p.233, polygon circumscribed about circle means each side touches incircle'),
    ('Regular polygon', 'Regular polygon formulas (side, apothem, perimeter, area)', 'prerequisite', 'SOURCE_EXPLICIT', 'p.231, formulas for side length, apothem, perimeter, area of regular n-gon inscribed in circle of radius r'),
    ('Central angle of a regular polygon', 'Regular polygon formulas (side, apothem, perimeter, area)', 'prerequisite', 'SOURCE_EXPLICIT', 'p.229-230, central angle = 360°/n used to derive side length, apothem, perimeter, area'),
    ('Apothem of a regular polygon', 'Regular polygon formulas (side, apothem, perimeter, area)', 'prerequisite', 'SOURCE_EXPLICIT', 'p.229-231, apothem a = r cos(180°/n) used in area formula A = ½ aP');

INSERT INTO concept_relationships (from_concept_id, to_concept_id, relationship_type, evidence_tier, notes)
SELECT f.id, t.id, r.rtype::relationship_type, r.tier::evidence_tier, r.notes
FROM _math_g9_u6_rel r
JOIN canonical_concepts f ON f.name = r.prereq
JOIN canonical_concepts t ON t.name = r.dependent
ON CONFLICT (from_concept_id, to_concept_id, relationship_type) DO NOTHING;

DO $$
DECLARE expected int; actual int;
BEGIN
    SELECT count(*) INTO expected FROM _math_g9_u6_rel;
    SELECT count(*) INTO actual
    FROM _math_g9_u6_rel r
    JOIN canonical_concepts f ON f.name = r.prereq
    JOIN canonical_concepts t ON t.name = r.dependent
    JOIN concept_relationships cr ON cr.from_concept_id = f.id
        AND cr.to_concept_id = t.id
        AND cr.relationship_type = r.rtype::relationship_type;
    IF actual <> expected THEN
        RAISE EXCEPTION 'Mathematics G9 Unit 6 seed 313: expected % edges, found % (apply seed 312 first)', expected, actual;
    END IF;
END $$;

COMMIT;