-- Seed: prerequisite graph edges for Mathematics Grade 9, Unit 5 "Introduction to Trigonometry".
-- Convention: from_concept = the prerequisite, to_concept = the dependent concept.
-- Tiers follow migration 002: SOURCE_EXPLICIT / SOURCE_SUPPORTED / PEDAGOGICAL_INFERENCE / UNRESOLVED.
-- Requires seed 310 applied. Idempotent.
-- Safety: aborts (and rolls back) if any edge fails to resolve.
-- Only edges between concepts present in Unit 5 body text are included.

BEGIN;

CREATE TEMP TABLE _math_g9_u5_rel (prereq text, dependent text, rtype text, tier text, notes text) ON COMMIT DROP;

INSERT INTO _math_g9_u5_rel (prereq, dependent, rtype, tier, notes) VALUES
    -- 5.1 Revision on Right-angled Triangles
    ('Right-angled triangle', 'Hypotenuse', 'prerequisite', 'SOURCE_EXPLICIT', 'p.186, definition 5.1: the side opposite the right angle is the hypotenuse'),
    ('Right-angled triangle', 'Base and perpendicular side', 'prerequisite', 'SOURCE_EXPLICIT', 'p.186-187, the two sides adjacent to the right angle are called base and perpendicular'),
    ('Right-angled triangle', 'Pythagoras theorem', 'prerequisite', 'SOURCE_EXPLICIT', 'p.187, for sides b, p, h of a right-angled triangle, b² + p² = h²'),
    ('Right-angled triangle', 'Isosceles right-angled triangle', 'prerequisite', 'SOURCE_EXPLICIT', 'p.187, when the two acute angles are 45° each, the triangle is isosceles right-angled'),
    ('Pythagoras theorem', 'Converse of Pythagoras theorem', 'prerequisite', 'SOURCE_EXPLICIT', 'p.189, if b² + p² = h² then the angle is 90°'),

    -- 5.2 Trigonometric Ratios
    ('Right-angled triangle', 'Trigonometric ratio', 'prerequisite', 'SOURCE_EXPLICIT', 'p.190-191, trigonometric ratios are defined as ratios of sides of a right-angled triangle'),
    ('Trigonometric ratio', 'Sine (sin)', 'prerequisite', 'SOURCE_EXPLICIT', 'p.191, definition 5.2: sine = opposite / hypotenuse'),
    ('Trigonometric ratio', 'Cosine (cos)', 'prerequisite', 'SOURCE_EXPLICIT', 'p.191, definition 5.2: cosine = adjacent / hypotenuse'),
    ('Trigonometric ratio', 'Tangent (tan)', 'prerequisite', 'SOURCE_EXPLICIT', 'p.191, definition 5.2: tangent = opposite / adjacent'),
    ('Hypotenuse', 'Sine (sin)', 'prerequisite', 'SOURCE_EXPLICIT', 'p.191, sin A uses hypotenuse as denominator'),
    ('Hypotenuse', 'Cosine (cos)', 'prerequisite', 'SOURCE_EXPLICIT', 'p.191, cos A uses hypotenuse as denominator'),
    ('Base and perpendicular side', 'Tangent (tan)', 'prerequisite', 'SOURCE_EXPLICIT', 'p.191, tan A = opposite / adjacent uses the two sides adjacent to right angle'),
    ('Right-angled triangle', 'Special angle (trigonometry)', 'prerequisite', 'SOURCE_EXPLICIT', 'p.193-194, special angles 30°, 45°, 60° derived using right-angled triangles (isosceles right-angled, half-equilateral)'),
    ('Isosceles right-angled triangle', 'Trigonometric values of special angles', 'prerequisite', 'SOURCE_EXPLICIT', 'p.194, sin 45°, cos 45°, tan 45° derived from isosceles right-angled triangle'),
    ('Right-angled triangle', 'Trigonometric values of special angles', 'prerequisite', 'SOURCE_EXPLICIT', 'p.195, sin 30°, cos 30°, tan 30°, sin 60°, cos 60°, tan 60° derived from half-equilateral right triangle'),
    ('Trigonometric values of special angles', 'Trigonometric table', 'prerequisite', 'SOURCE_EXPLICIT', 'p.197, trigonometric table includes values for 0°, 30°, 45°, 60°, 90° (Table 5.1)'),
    ('Trigonometric table', 'Reading trigonometric values from table', 'prerequisite', 'SOURCE_EXPLICIT', 'p.197-198, procedure for reading sin, cos, tan values from the table'),
    ('Trigonometric table', 'Finding angle from trigonometric value', 'prerequisite', 'SOURCE_EXPLICIT', 'p.199-200, reverse lookup in table to find angle from given trigonometric value'),
    ('Sine (sin)', 'Complementary angle relationship', 'prerequisite', 'SOURCE_EXPLICIT', 'p.202, in right triangle with acute angles A and C, sin A = cos C'),
    ('Cosine (cos)', 'Complementary angle relationship', 'prerequisite', 'SOURCE_EXPLICIT', 'p.202, in right triangle with acute angles A and C, cos A = sin C'),
    ('Right-angled triangle', 'Complementary angle relationship', 'prerequisite', 'SOURCE_EXPLICIT', 'p.202, the two acute angles sum to 90° (A + C = 90°)'),
    ('Trigonometric ratio', 'Trigonometry', 'prerequisite', 'SOURCE_EXPLICIT', 'p.190-191, trigonometry is the study of trigonometric ratios of right-angled triangles');

INSERT INTO concept_relationships (from_concept_id, to_concept_id, relationship_type, evidence_tier, notes)
SELECT f.id, t.id, r.rtype::relationship_type, r.tier::evidence_tier, r.notes
FROM _math_g9_u5_rel r
JOIN canonical_concepts f ON f.name = r.prereq
JOIN canonical_concepts t ON t.name = r.dependent
ON CONFLICT (from_concept_id, to_concept_id, relationship_type) DO NOTHING;

DO $$
DECLARE expected int; actual int;
BEGIN
    SELECT count(*) INTO expected FROM _math_g9_u5_rel;
    SELECT count(*) INTO actual
    FROM _math_g9_u5_rel r
    JOIN canonical_concepts f ON f.name = r.prereq
    JOIN canonical_concepts t ON t.name = r.dependent
    JOIN concept_relationships cr ON cr.from_concept_id = f.id
        AND cr.to_concept_id = t.id
        AND cr.relationship_type = r.rtype::relationship_type;
    IF actual <> expected THEN
        RAISE EXCEPTION 'Mathematics G9 Unit 5 seed 311: expected % edges, found % (apply seed 310 first)', expected, actual;
    END IF;
END $$;

COMMIT;