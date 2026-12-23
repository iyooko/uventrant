-- Seed: prerequisite graph edges for Physics Grade 10, Unit 3
-- "Elasticity and Static Equilibrium of Rigid Body".
-- Convention: from_concept = the prerequisite, to_concept = the dependent concept.
-- Requires seeds 029 and 033 applied. Idempotent.
-- Safety: aborts (and rolls back) if any edge fails to resolve.

BEGIN;

CREATE TEMP TABLE _g10_u3_rel (prereq text, dependent text, rtype text, tier text, notes text) ON COMMIT DROP;

INSERT INTO _g10_u3_rel (prereq, dependent, rtype, tier, notes) VALUES
    -- Section 3.1 (pp. 60-62)
    ('Deforming force', 'Elasticity', 'prerequisite', 'SOURCE_EXPLICIT', 'p.60, regains shape after removal of deforming force'),
    ('Elasticity', 'Elastic deformation', 'prerequisite', 'SOURCE_EXPLICIT', 'p.60'),
    ('Deforming force', 'Plasticity', 'prerequisite', 'SOURCE_EXPLICIT', 'p.60-61, does not regain shape after removal of deforming force'),
    ('Plasticity', 'Plastic deformation', 'prerequisite', 'SOURCE_EXPLICIT', 'p.61'),
    ('Elasticity', 'Elastic limit', 'prerequisite', 'SOURCE_EXPLICIT', 'p.61'),
    ('Elastic limit', 'Plastic deformation', 'prerequisite', 'SOURCE_EXPLICIT', 'p.61, elastic limit is beginning point of plastic deformation'),
    -- Section 3.2 (pp. 63-66)
    ('Density', 'Specific gravity', 'prerequisite', 'SOURCE_EXPLICIT', 'p.64, eq 3.2, ratio of densities'),
    -- Section 3.3 (pp. 67-71)
    ('Deforming force', 'Stress', 'prerequisite', 'SOURCE_EXPLICIT', 'p.67-68, eq 3.3'),
    ('Stress', 'Tensile stress', 'prerequisite', 'SOURCE_EXPLICIT', 'p.68'),
    ('Stress', 'Compressive stress', 'prerequisite', 'SOURCE_EXPLICIT', 'p.68'),
    ('Stress', 'Bulk stress', 'prerequisite', 'SOURCE_EXPLICIT', 'p.68'),
    ('Stress', 'Shear stress', 'prerequisite', 'SOURCE_EXPLICIT', 'p.68'),
    ('Stress', 'Strain', 'prerequisite', 'SOURCE_EXPLICIT', 'p.68, deformation under stress'),
    ('Strain', 'Tensile strain', 'prerequisite', 'SOURCE_EXPLICIT', 'p.68-69, eq 3.4'),
    ('Tensile stress', 'Tensile strain', 'prerequisite', 'SOURCE_EXPLICIT', 'p.68-69'),
    ('Strain', 'Volumetric strain', 'prerequisite', 'SOURCE_EXPLICIT', 'p.68-69, eq 3.5'),
    ('Bulk stress', 'Volumetric strain', 'prerequisite', 'SOURCE_EXPLICIT', 'p.68-69'),
    ('Strain', 'Shearing strain', 'prerequisite', 'SOURCE_EXPLICIT', 'p.68-69, eq 3.6'),
    ('Shear stress', 'Shearing strain', 'prerequisite', 'SOURCE_EXPLICIT', 'p.68-69'),
    ('Stress', 'Hooke''s law', 'prerequisite', 'SOURCE_EXPLICIT', 'p.69, eq 3.7'),
    ('Strain', 'Hooke''s law', 'prerequisite', 'SOURCE_EXPLICIT', 'p.69, eq 3.7'),
    ('Elastic limit', 'Hooke''s law', 'prerequisite', 'SOURCE_EXPLICIT', 'p.69, holds within elastic limit'),
    ('Hooke''s law', 'Modulus of elasticity', 'prerequisite', 'SOURCE_EXPLICIT', 'p.69, constant k in eq 3.7'),
    -- Section 3.4 (pp. 70, 72-76)
    ('Modulus of elasticity', 'Young modulus', 'prerequisite', 'SOURCE_EXPLICIT', 'p.70, p.72, eq 3.8'),
    ('Tensile stress', 'Young modulus', 'prerequisite', 'SOURCE_EXPLICIT', 'p.72, ratio of tensile stress to tensile strain'),
    ('Tensile strain', 'Young modulus', 'prerequisite', 'SOURCE_EXPLICIT', 'p.72'),
    ('Modulus of elasticity', 'Bulk modulus', 'prerequisite', 'SOURCE_EXPLICIT', 'p.70, p.72'),
    ('Bulk stress', 'Bulk modulus', 'prerequisite', 'SOURCE_SUPPORTED', 'p.70, p.72'),
    ('Modulus of elasticity', 'Shear modulus', 'prerequisite', 'SOURCE_EXPLICIT', 'p.70, p.72'),
    ('Shear stress', 'Shear modulus', 'prerequisite', 'SOURCE_SUPPORTED', 'p.70, p.72'),
    -- Section 3.5 (pp. 77-86)
    ('Rigid body', 'Static equilibrium', 'prerequisite', 'SOURCE_SUPPORTED', 'p.77-78'),
    ('First condition of equilibrium', 'Static equilibrium', 'prerequisite', 'SOURCE_EXPLICIT', 'p.78, two conditions required'),
    ('Second condition of equilibrium', 'Static equilibrium', 'prerequisite', 'SOURCE_EXPLICIT', 'p.78, two conditions required'),
    ('First condition of equilibrium', 'Dynamic equilibrium', 'prerequisite', 'SOURCE_EXPLICIT', 'p.79, first condition holds for constant velocity'),
    ('Torque', 'Second condition of equilibrium', 'prerequisite', 'SOURCE_EXPLICIT', 'p.79-80, eq 3.12, net external torque is zero'),
    ('Free-body diagram', 'First condition of equilibrium', 'prerequisite', 'SOURCE_SUPPORTED', 'p.80-81, used to check equilibrium conditions'),
    ('Free-body diagram', 'Second condition of equilibrium', 'prerequisite', 'SOURCE_SUPPORTED', 'p.80-81, used to check equilibrium conditions');

INSERT INTO concept_relationships (from_concept_id, to_concept_id, relationship_type, evidence_tier, notes)
SELECT f.id, t.id, r.rtype::relationship_type, r.tier::evidence_tier, r.notes
FROM _g10_u3_rel r
JOIN canonical_concepts f ON f.name = r.prereq
JOIN canonical_concepts t ON t.name = r.dependent
ON CONFLICT (from_concept_id, to_concept_id, relationship_type) DO NOTHING;

DO $$
DECLARE expected int; actual int;
BEGIN
    SELECT count(*) INTO expected FROM _g10_u3_rel;
    SELECT count(*) INTO actual
    FROM _g10_u3_rel r
    JOIN canonical_concepts f ON f.name = r.prereq
    JOIN canonical_concepts t ON t.name = r.dependent
    JOIN concept_relationships cr ON cr.from_concept_id = f.id
        AND cr.to_concept_id = t.id
        AND cr.relationship_type = r.rtype::relationship_type;
    IF actual <> expected THEN
        RAISE EXCEPTION 'G10 Unit 3 seed 034: expected % edges, found % (apply seeds 029 and 033 first)', expected, actual;
    END IF;
END $$;

COMMIT;
