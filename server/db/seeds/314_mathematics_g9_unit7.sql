-- Seed: Mathematics Grade 9, Unit 7 "Congruency and Similarity" (printed pp. 239-276, PDF 250-287).
-- Sections 7.1-7.7. Unit row inserted here (idempotent).
-- No concept reuse from prior Maths units — all concepts below appear explicitly in Unit 7 body text.
-- Fixed: removed application concept "Indirect measurement using similar triangles"; renamed sentence-style concepts to noun form.
-- Safety: aborts (and rolls back) if any link fails to resolve.

BEGIN;

-- 1. Mathematics subject and Grade 9 Unit 7 rows (Grade 9 already exists).
INSERT INTO subjects (name)
VALUES ('Mathematics')
ON CONFLICT (name) DO NOTHING;

INSERT INTO textbook_units (subject_id, grade_id, unit_number, title)
SELECT
    (SELECT id FROM subjects WHERE name = 'Mathematics'),
    (SELECT id FROM grades WHERE number = 9),
    7,
    'Congruency and Similarity'
ON CONFLICT (subject_id, grade_id, unit_number) DO NOTHING;

UPDATE textbook_units
SET title = 'Congruency and Similarity'
WHERE subject_id = (SELECT id FROM subjects WHERE name = 'Mathematics')
  AND grade_id = (SELECT id FROM grades WHERE number = 9)
  AND unit_number = 7;

-- 2. Subsections (book headings, first printed page).
INSERT INTO subsections (unit_id, title, page_number, body_read)
SELECT
    (SELECT id FROM textbook_units
     WHERE subject_id = (SELECT id FROM subjects WHERE name = 'Mathematics')
       AND grade_id = (SELECT id FROM grades WHERE number = 9)
       AND unit_number = 7),
    v.title, v.page_number, true
FROM (VALUES
    ('Revision on Congruency of Triangles', 239),
    ('Definition of Similar Figures', 245),
    ('Theorems on Similar Plane Figures', 249),
    ('Ratio of Perimeters of Similar Plane Figures', 259),
    ('Ratio of Areas of Similar Plane Figures', 262),
    ('Construction of Similar Figures', 265),
    ('Applications of Similarity', 267)
) AS v(title, page_number)
ON CONFLICT (unit_id, title) DO NOTHING;

-- 3. Canonical concepts (all new; verified no name collisions with existing concepts).
-- Only concepts explicitly present in the Unit 7 body text are included.
-- Removed: "Indirect measurement using similar triangles" (application/worked example, not a definition).
-- Renamed sentence-style: "Circles are similar" → "Similar circles", "Squares are similar" → "Similar squares", "Regular polygons are similar" → "Similar regular polygons".
INSERT INTO canonical_concepts (name, description)
VALUES
    -- 7.1 Revision on Congruency of Triangles
    ('Congruent triangles', 'Two triangles that have exactly the same three sides and the same three angles; corresponding sides have equal length and corresponding angles have equal measure.'),
    ('SSS congruency', 'Side-Side-Side congruency: when two triangles have equal corresponding sides, the triangles are congruent.'),
    ('SAS congruency', 'Side-Angle-Side congruency: when two triangles have two pairs of congruent sides and one pair of congruent angles between those sides, the triangles are congruent.'),
    ('ASA congruency', 'Angle-Side-Angle congruency: when two triangles have two pairs of congruent angles and one pair of congruent sides between those angles, the triangles are congruent.'),
    ('RHS congruency', 'Right-angle-Hypotenuse-Side congruency: when two right triangles have equal hypotenuse and one equal side (leg), the triangles are congruent.'),
    ('Corresponding parts of congruent triangles', 'If two triangles are congruent, their corresponding sides and corresponding angles are equal (CPCTC).'),

    -- 7.2 Definition of Similar Figures
    ('Similar figures', 'Two plane figures are similar if their corresponding angles are congruent and the ratios of their corresponding sides are proportional; this common ratio is called the scale factor.'),
    ('Scale factor (similarity)', 'The ratio of corresponding side lengths of two similar figures; if figure A is similar to figure B with scale factor k, then each side of A is k times the corresponding side of B.'),
    ('Similar triangles', 'Two triangles are similar if their corresponding angles are congruent and their corresponding sides are proportional; denoted ΔABC ~ ΔDEF.'),
    ('Corresponding angles of similar figures', 'In similar figures, all corresponding angles are congruent.'),
    ('Corresponding sides of similar figures', 'In similar figures, all corresponding sides are proportional (in the same ratio).'),
    ('Similar circles', 'Any two circles (of any radii) have the same shape and are always similar.'),
    ('Similar squares', 'Any two squares (of any side lengths) are similar.'),
    ('Similar regular polygons', 'Any two regular polygons with the same number of sides are similar.'),

    -- 7.3 Theorems on Similar Plane Figures
    ('AA similarity theorem', 'If two angles of one triangle are congruent to the corresponding two angles of another triangle, then the triangles are similar (the third angles are automatically equal by angle sum property).'),
    ('SSS similarity theorem', 'If the corresponding three sides of two triangles are proportional to each other, then the triangles are similar (and consequently equiangular).'),
    ('SAS similarity theorem', 'If two sides of one triangle are proportional to two sides of another triangle and the included angles are congruent, then the triangles are similar.'),
    ('Included angle (SAS similarity)', 'The angle between the two proportional sides in SAS similarity; the congruent angle must be the included angle for the theorem to apply.'),
    ('Proportionality of sides in similar triangles', 'For similar triangles, the ratios of corresponding sides are equal: AB/DE = BC/EF = AC/DF.'),

    -- 7.4 Ratio of Perimeters of Similar Plane Figures
    ('Ratio of perimeters of similar figures', 'If two figures are similar, the ratio of their perimeters equals the ratio of their corresponding side lengths (the scale factor). For similar figures with scale factor k, perimeter₁ / perimeter₂ = k.'),

    -- 7.5 Ratio of Areas of Similar Plane Figures
    ('Ratio of areas of similar figures', 'If two plane figures are similar, the ratio of their areas equals the square of the ratio of their corresponding side lengths (the square of the scale factor). For similar figures with scale factor k, area₁ / area₂ = k².'),

    -- 7.6 Construction of Similar Figures
    ('Construction of similar triangle', 'A geometric construction to create a triangle similar to a given triangle with a specified scale factor; uses parallel lines and proportional division of a ray.'),
    ('Scale factor greater than 1 (enlargement)', 'When the scale factor is greater than 1, the constructed similar triangle is larger than the original.'),
    ('Scale factor less than 1 (reduction)', 'When the scale factor is less than 1, the constructed similar triangle is smaller than the original.'),
    ('Parallel line construction for similarity', 'To construct a similar triangle, draw a ray from a vertex, mark proportional segments, and draw lines parallel to the original triangle sides.')
ON CONFLICT (name) DO NOTHING;

-- 7.7 Applications of Similarity: no new concept definitions (body text only applies prior concepts)

-- 4. Links.
CREATE TEMP TABLE _math_g9_u7_links (concept_name text, subsection_title text) ON COMMIT DROP;

INSERT INTO _math_g9_u7_links (concept_name, subsection_title) VALUES
    -- 7.1 Revision on Congruency of Triangles
    ('Congruent triangles', 'Revision on Congruency of Triangles'),
    ('SSS congruency', 'Revision on Congruency of Triangles'),
    ('SAS congruency', 'Revision on Congruency of Triangles'),
    ('ASA congruency', 'Revision on Congruency of Triangles'),
    ('RHS congruency', 'Revision on Congruency of Triangles'),
    ('Corresponding parts of congruent triangles', 'Revision on Congruency of Triangles'),
    -- 7.2 Definition of Similar Figures
    ('Similar figures', 'Definition of Similar Figures'),
    ('Scale factor (similarity)', 'Definition of Similar Figures'),
    ('Similar triangles', 'Definition of Similar Figures'),
    ('Corresponding angles of similar figures', 'Definition of Similar Figures'),
    ('Corresponding sides of similar figures', 'Definition of Similar Figures'),
    ('Similar circles', 'Definition of Similar Figures'),
    ('Similar squares', 'Definition of Similar Figures'),
    ('Similar regular polygons', 'Definition of Similar Figures'),
    -- 7.3 Theorems on Similar Plane Figures
    ('AA similarity theorem', 'Theorems on Similar Plane Figures'),
    ('SSS similarity theorem', 'Theorems on Similar Plane Figures'),
    ('SAS similarity theorem', 'Theorems on Similar Plane Figures'),
    ('Included angle (SAS similarity)', 'Theorems on Similar Plane Figures'),
    ('Proportionality of sides in similar triangles', 'Theorems on Similar Plane Figures'),
    -- 7.4 Ratio of Perimeters of Similar Plane Figures
    ('Ratio of perimeters of similar figures', 'Ratio of Perimeters of Similar Plane Figures'),
    -- 7.5 Ratio of Areas of Similar Plane Figures
    ('Ratio of areas of similar figures', 'Ratio of Areas of Similar Plane Figures'),
    -- 7.6 Construction of Similar Figures
    ('Construction of similar triangle', 'Construction of Similar Figures'),
    ('Scale factor greater than 1 (enlargement)', 'Construction of Similar Figures'),
    ('Scale factor less than 1 (reduction)', 'Construction of Similar Figures'),
    ('Parallel line construction for similarity', 'Construction of Similar Figures');
    -- 7.7 Applications of Similarity: no new concept links

INSERT INTO concept_occurrences (canonical_concept_id, subsection_id)
SELECT cc.id, s.id
FROM _math_g9_u7_links l
JOIN canonical_concepts cc ON cc.name = l.concept_name
JOIN subsections s ON s.title = l.subsection_title
JOIN textbook_units tu ON tu.id = s.unit_id
JOIN subjects subj ON subj.id = tu.subject_id
JOIN grades g ON g.id = tu.grade_id
WHERE subj.name = 'Mathematics' AND g.number = 9 AND tu.unit_number = 7
ON CONFLICT (canonical_concept_id, subsection_id) DO NOTHING;

DO $$
DECLARE expected int; actual int;
BEGIN
    SELECT count(*) INTO expected FROM _math_g9_u7_links;
    SELECT count(*) INTO actual
    FROM _math_g9_u7_links l
    JOIN canonical_concepts cc ON cc.name = l.concept_name
    JOIN subsections s ON s.title = l.subsection_title
    JOIN textbook_units tu ON tu.id = s.unit_id
    JOIN subjects subj ON subj.id = tu.subject_id
    JOIN grades g ON g.id = tu.grade_id
    JOIN concept_occurrences co ON co.canonical_concept_id = cc.id AND co.subsection_id = s.id
    WHERE subj.name = 'Mathematics' AND g.number = 9 AND tu.unit_number = 7;
    IF actual <> expected THEN
        RAISE EXCEPTION 'Mathematics G9 Unit 7 seed 314: expected % links, found % (check subsection titles / concept names)', expected, actual;
    END IF;
END $$;

COMMIT;