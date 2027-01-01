-- Seed: prerequisite graph edges for Mathematics Grade 9, Unit 7 "Congruency and Similarity".
-- Convention: from_concept = the prerequisite, to_concept = the dependent concept.
-- Tiers follow migration 002: SOURCE_EXPLICIT / SOURCE_SUPPORTED / PEDAGOGICAL_INFERENCE / UNRESOLVED.
-- Requires seed 314 applied. Idempotent.
-- Safety: aborts (and rolls back) if any edge fails to resolve.
-- Only edges between concepts present in Unit 7 body text are included.
-- Fixed: removed edges to removed concept "Indirect measurement using similar triangles";
-- renamed sentence-style concepts to noun form (Similar circles, Similar squares, Similar regular polygons).

BEGIN;

CREATE TEMP TABLE _math_g9_u7_rel (prereq text, dependent text, rtype text, tier text, notes text) ON COMMIT DROP;

INSERT INTO _math_g9_u7_rel (prereq, dependent, rtype, tier, notes) VALUES
    -- 7.1 Revision on Congruency of Triangles
    ('Congruent triangles', 'SSS congruency', 'prerequisite', 'SOURCE_EXPLICIT', 'p.241-242, SSS is a condition for proving triangles congruent'),
    ('Congruent triangles', 'SAS congruency', 'prerequisite', 'SOURCE_EXPLICIT', 'p.242, SAS is a condition for proving triangles congruent'),
    ('Congruent triangles', 'ASA congruency', 'prerequisite', 'SOURCE_EXPLICIT', 'p.242-243, ASA is a condition for proving triangles congruent'),
    ('Congruent triangles', 'RHS congruency', 'prerequisite', 'SOURCE_EXPLICIT', 'p.244, RHS is a condition for proving right triangles congruent'),
    ('Congruent triangles', 'Corresponding parts of congruent triangles', 'prerequisite', 'SOURCE_EXPLICIT', 'p.241, if triangles congruent then corresponding sides and angles are equal'),

    -- 7.2 Definition of Similar Figures
    ('Congruent triangles', 'Similar figures', 'prerequisite', 'SOURCE_EXPLICIT', 'p.239, congruency (equality in size and shape) contrasted with similarity (likeness)'),
    ('Similar figures', 'Scale factor (similarity)', 'prerequisite', 'SOURCE_EXPLICIT', 'p.245, definition 7.2: common ratio of corresponding sides is the scale factor'),
    ('Similar figures', 'Similar triangles', 'prerequisite', 'SOURCE_EXPLICIT', 'p.245-246, triangles are a specific case of similar plane figures'),
    ('Similar figures', 'Corresponding angles of similar figures', 'prerequisite', 'SOURCE_EXPLICIT', 'p.245, definition: all corresponding angles are congruent'),
    ('Similar figures', 'Corresponding sides of similar figures', 'prerequisite', 'SOURCE_EXPLICIT', 'p.245, definition: all corresponding sides are proportional'),
    ('Similar figures', 'Similar circles', 'prerequisite', 'SOURCE_EXPLICIT', 'p.246, any two circles have the same shape and are always similar'),
    ('Similar figures', 'Similar squares', 'prerequisite', 'SOURCE_EXPLICIT', 'p.246, any two squares have the same shape and are always similar'),
    ('Similar figures', 'Similar regular polygons', 'prerequisite', 'SOURCE_EXPLICIT', 'p.247, exercise 7.5: all regular polygons with same number of sides are similar'),

    -- 7.3 Theorems on Similar Plane Figures
    ('Similar triangles', 'AA similarity theorem', 'prerequisite', 'SOURCE_EXPLICIT', 'p.249-250, theorem for determining similarity of triangles using two angles'),
    ('Similar triangles', 'SSS similarity theorem', 'prerequisite', 'SOURCE_EXPLICIT', 'p.251-252, theorem for determining similarity using three proportional sides'),
    ('Similar triangles', 'SAS similarity theorem', 'prerequisite', 'SOURCE_EXPLICIT', 'p.253, theorem for determining similarity using two proportional sides and included angle'),
    ('Proportionality of sides in similar triangles', 'SSS similarity theorem', 'prerequisite', 'SOURCE_EXPLICIT', 'p.252, SSS similarity requires all three side ratios to be equal'),
    ('Proportionality of sides in similar triangles', 'SAS similarity theorem', 'prerequisite', 'SOURCE_EXPLICIT', 'p.253, SAS similarity requires two side ratios to be equal'),
    ('Included angle (SAS similarity)', 'SAS similarity theorem', 'prerequisite', 'SOURCE_EXPLICIT', 'p.253, the congruent angle must be the included angle between proportional sides'),
    ('AA similarity theorem', 'Proportionality of sides in similar triangles', 'prerequisite', 'SOURCE_SUPPORTED', 'p.250, once similarity is established by AA, side proportions follow'),
    ('SSS similarity theorem', 'Proportionality of sides in similar triangles', 'prerequisite', 'SOURCE_EXPLICIT', 'p.252, SSS similarity establishes equal side ratios'),
    ('SAS similarity theorem', 'Proportionality of sides in similar triangles', 'prerequisite', 'SOURCE_EXPLICIT', 'p.253, SAS similarity establishes proportionality of sides'),

    -- 7.4 Ratio of Perimeters of Similar Plane Figures
    ('Similar figures', 'Ratio of perimeters of similar figures', 'prerequisite', 'SOURCE_EXPLICIT', 'p.259, definition 7.3: if figures are similar, perimeter ratio equals side ratio'),
    ('Scale factor (similarity)', 'Ratio of perimeters of similar figures', 'prerequisite', 'SOURCE_EXPLICIT', 'p.259-260, perimeter ratio equals the scale factor k'),

    -- 7.5 Ratio of Areas of Similar Plane Figures
    ('Similar figures', 'Ratio of areas of similar figures', 'prerequisite', 'SOURCE_EXPLICIT', 'p.262, definition 7.4: if figures are similar, area ratio equals square of side ratio'),
    ('Scale factor (similarity)', 'Ratio of areas of similar figures', 'prerequisite', 'SOURCE_EXPLICIT', 'p.262-263, area ratio = k² where k is scale factor'),
    ('Ratio of perimeters of similar figures', 'Ratio of areas of similar figures', 'prerequisite', 'SOURCE_SUPPORTED', 'p.259-263, perimeter ratio (k) and area ratio (k²) are related through scale factor'),

    -- 7.6 Construction of Similar Figures
    ('Similar triangles', 'Construction of similar triangle', 'prerequisite', 'SOURCE_EXPLICIT', 'p.265, construction produces a triangle similar to the given triangle'),
    ('Scale factor (similarity)', 'Construction of similar triangle', 'prerequisite', 'SOURCE_EXPLICIT', 'p.265, construction uses a given scale factor'),
    ('Scale factor greater than 1 (enlargement)', 'Construction of similar triangle', 'prerequisite', 'SOURCE_EXPLICIT', 'p.265, scale factor > 1 produces larger triangle'),
    ('Scale factor less than 1 (reduction)', 'Construction of similar triangle', 'prerequisite', 'SOURCE_EXPLICIT', 'p.265, scale factor < 1 produces smaller triangle'),
    ('Parallel line construction for similarity', 'Construction of similar triangle', 'prerequisite', 'SOURCE_EXPLICIT', 'p.265-266, construction steps use parallel lines to maintain proportions');

    -- 7.7 Applications of Similarity: no new concept edges (subsection only applies prior concepts)

INSERT INTO concept_relationships (from_concept_id, to_concept_id, relationship_type, evidence_tier, notes)
SELECT f.id, t.id, r.rtype::relationship_type, r.tier::evidence_tier, r.notes
FROM _math_g9_u7_rel r
JOIN canonical_concepts f ON f.name = r.prereq
JOIN canonical_concepts t ON t.name = r.dependent
ON CONFLICT (from_concept_id, to_concept_id, relationship_type) DO NOTHING;

DO $$
DECLARE expected int; actual int;
BEGIN
    SELECT count(*) INTO expected FROM _math_g9_u7_rel;
    SELECT count(*) INTO actual
    FROM _math_g9_u7_rel r
    JOIN canonical_concepts f ON f.name = r.prereq
    JOIN canonical_concepts t ON t.name = r.dependent
    JOIN concept_relationships cr ON cr.from_concept_id = f.id
        AND cr.to_concept_id = t.id
        AND cr.relationship_type = r.rtype::relationship_type;
    IF actual <> expected THEN
        RAISE EXCEPTION 'Mathematics G9 Unit 7 seed 315: expected % edges, found % (apply seed 314 first)', expected, actual;
    END IF;
END $$;

COMMIT;