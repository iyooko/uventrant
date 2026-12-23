-- Seed: Physics Grade 10, Unit 3 "Elasticity and Static Equilibrium of Rigid Body"
-- Sections 3.1-3.5.2 (pages 59-86).
-- Reuses existing Grade 9 canonical_concepts: 'Hooke''s law'.
-- Concepts are verbatim/near-verbatim textbook definitions.
-- Idempotent script. Follows the pattern of seeds 024/026/027.
-- Safety: aborts (and rolls back) if any link fails to resolve.

BEGIN;

-- 1. Unit 3 row.
INSERT INTO textbook_units (subject_id, grade_id, unit_number, title)
SELECT
    (SELECT id FROM subjects WHERE name = 'Physics'),
    (SELECT id FROM grades WHERE number = 10),
    3,
    'Elasticity and Static Equilibrium of Rigid Body'
ON CONFLICT (subject_id, grade_id, unit_number) DO NOTHING;

UPDATE textbook_units
SET title = 'Elasticity and Static Equilibrium of Rigid Body'
WHERE subject_id = (SELECT id FROM subjects WHERE name = 'Physics')
  AND grade_id = (SELECT id FROM grades WHERE number = 10)
  AND unit_number = 3;

-- 2. Subsections (exact TOC / section headings without numbers, first printed page).
INSERT INTO subsections (unit_id, title, page_number, body_read)
SELECT
    (SELECT id FROM textbook_units
     WHERE subject_id = (SELECT id FROM subjects WHERE name = 'Physics')
       AND grade_id = (SELECT id FROM grades WHERE number = 10)
       AND unit_number = 3),
    v.title, v.page_number, true
FROM (VALUES
    ('Elasticity and plasticity', 60),
    ('Density and specific gravity', 63),
    ('Stress and Strain', 67),
    ('The Young Modulus', 72),
    ('Static equilibrium', 77),
    ('First condition of equilibrium', 78),
    ('Second condition of equilibrium', 79)
) AS v(title, page_number)
ON CONFLICT (unit_id, title) DO NOTHING;

-- 3. Canonical concepts (reused G9 names are skipped via ON CONFLICT DO NOTHING).
INSERT INTO canonical_concepts (name, description)
VALUES
    ('Rigid body', 'A hard solid object having a definite shape and size. In practice all solid bodies can be stretched, compressed, and bent when a sufficiently large external force is applied.'),
    ('Deforming force', 'A force required to change (deform) the shape or size of a body.'),
    ('Elasticity', 'The property of a body by virtue of which it regains its original shape and size after the removal of the deforming force.'),
    ('Elastic deformation', 'Deformation caused by a deforming force after which a body regains its original shape and size once the force is removed.'),
    ('Plasticity', 'The property of a body by virtue of which it does not regain its original shape and size after removal of the deforming force; the ability to be permanently formed or molded.'),
    ('Plastic deformation', 'The persistent, permanent, and irreversible deformation or change in the shape of a solid body caused by a sustained force beyond the elastic limit.'),
    ('Elastic limit', 'The maximum deforming force up to which a body retains its property of elasticity; beyond this limit, the solid does not regain its original shape and size and deforms plastically.'),
    ('Density', 'The mass of an object per unit of its volume (rho = m / V). SI unit: kg/m^3. A characteristic property of any pure substance used in determining whether an object sinks or floats in a fluid.'),
    ('Specific gravity', 'The ratio of the density of a given substance to the density of a standard substance (generally water at 4 degrees Celsius): SG = rho_substance / rho_water. It is a unitless quantity.'),
    ('Stress', 'The external force acting on an object per unit cross-sectional area causing deformation: Stress = F / A. SI unit: N/m^2.'),
    ('Tensile stress', 'Stress produced when forces pull on an object and cause its elongation.'),
    ('Compressive stress', 'Stress produced when forces push on an object and cause its compression (shortening).'),
    ('Bulk stress', 'Also called volume stress: stress produced when an object is squeezed from all sides.'),
    ('Shear stress', 'Stress caused by shear forces acting tangentially to an object''s surface.'),
    ('Strain', 'A dimensionless quantity giving the amount of deformation of an object or medium under stress, expressed as a fractional change in length, volume, or geometry.'),
    ('Tensile strain', 'Also called linear strain: the fractional change in length under longitudinal deforming force, delta L / L0.'),
    ('Volumetric strain', 'Also called bulk strain: the fractional change in volume under bulk deforming force, delta V / V0.'),
    ('Shearing strain', 'When deforming forces are tangential, the angle (or delta x / L0) through which a line perpendicular to the fixed plane is turned due to deformation.'),
    ('Hooke''s law', 'Within the elastic limit, stress developed in a body is directly proportional to the corresponding strain: Stress = k x Strain.'),
    ('Modulus of elasticity', 'The constant of proportionality between stress and strain within the elastic limit; it measures the elasticity of a substance and has the same units as stress.'),
    ('Young modulus', 'The elastic modulus for tensile or compressive stress, defined as the ratio of tensile (or compressive) stress to longitudinal strain: Y = (F_perp / A) / (delta L / L0). SI unit: N/m^2 or Pa.'),
    ('Bulk modulus', 'The elastic modulus corresponding to bulk (volume) stress.'),
    ('Shear modulus', 'The elastic modulus corresponding to shear stress.'),
    ('Static equilibrium', 'A type of equilibrium that occurs when a body is at rest and there is no net force or net torque acting on it (does not tilt nor rotate).'),
    ('Free-body diagram', 'A diagram showing all the forces acting on an object, used to check whether the object satisfies the conditions of equilibrium.'),
    ('First condition of equilibrium', 'For an object to remain in equilibrium, the net external force acting upon it in all directions must be zero: F_net = 0 (sum Fx = 0 and sum Fy = 0).'),
    ('Dynamic equilibrium', 'A state satisfying the first condition of equilibrium (net force zero) in which an object moves at a constant velocity.'),
    ('Second condition of equilibrium', 'For an object to achieve rotational equilibrium, the net external torque acting on the system must be zero: sum tau = 0 (clockwise torque equals counterclockwise torque).'),
    ('Torque', 'The twisting force that causes an object to rotate when applied at a distance from the axis of rotation (pivot point): tau = F r sin(theta). SI unit: N m.')
ON CONFLICT (name) DO NOTHING;

-- 4. Links.
CREATE TEMP TABLE _g10_u3_links (concept_name text, subsection_title text) ON COMMIT DROP;

INSERT INTO _g10_u3_links (concept_name, subsection_title) VALUES
    ('Rigid body', 'Elasticity and plasticity'),
    ('Deforming force', 'Elasticity and plasticity'),
    ('Elasticity', 'Elasticity and plasticity'),
    ('Elastic deformation', 'Elasticity and plasticity'),
    ('Plasticity', 'Elasticity and plasticity'),
    ('Plastic deformation', 'Elasticity and plasticity'),
    ('Elastic limit', 'Elasticity and plasticity'),
    ('Density', 'Density and specific gravity'),
    ('Specific gravity', 'Density and specific gravity'),
    ('Stress', 'Stress and Strain'),
    ('Tensile stress', 'Stress and Strain'),
    ('Compressive stress', 'Stress and Strain'),
    ('Bulk stress', 'Stress and Strain'),
    ('Shear stress', 'Stress and Strain'),
    ('Strain', 'Stress and Strain'),
    ('Tensile strain', 'Stress and Strain'),
    ('Volumetric strain', 'Stress and Strain'),
    ('Shearing strain', 'Stress and Strain'),
    ('Hooke''s law', 'Stress and Strain'),
    ('Modulus of elasticity', 'Stress and Strain'),
    ('Young modulus', 'The Young Modulus'),
    ('Bulk modulus', 'The Young Modulus'),
    ('Shear modulus', 'The Young Modulus'),
    ('Static equilibrium', 'Static equilibrium'),
    ('Free-body diagram', 'Static equilibrium'),
    ('First condition of equilibrium', 'First condition of equilibrium'),
    ('Dynamic equilibrium', 'First condition of equilibrium'),
    ('Second condition of equilibrium', 'Second condition of equilibrium'),
    ('Torque', 'Second condition of equilibrium');

INSERT INTO concept_occurrences (canonical_concept_id, subsection_id)
SELECT cc.id, s.id
FROM _g10_u3_links l
JOIN canonical_concepts cc ON cc.name = l.concept_name
JOIN subsections s ON s.title = l.subsection_title
JOIN textbook_units tu ON tu.id = s.unit_id
JOIN subjects subj ON subj.id = tu.subject_id
JOIN grades g ON g.id = tu.grade_id
WHERE subj.name = 'Physics' AND g.number = 10 AND tu.unit_number = 3
ON CONFLICT (canonical_concept_id, subsection_id) DO NOTHING;

DO $$
DECLARE expected int; actual int;
BEGIN
    SELECT count(*) INTO expected FROM _g10_u3_links;
    SELECT count(*) INTO actual
    FROM _g10_u3_links l
    JOIN canonical_concepts cc ON cc.name = l.concept_name
    JOIN subsections s ON s.title = l.subsection_title
    JOIN textbook_units tu ON tu.id = s.unit_id
    JOIN subjects subj ON subj.id = tu.subject_id
    JOIN grades g ON g.id = tu.grade_id
    JOIN concept_occurrences co ON co.canonical_concept_id = cc.id AND co.subsection_id = s.id
    WHERE subj.name = 'Physics' AND g.number = 10 AND tu.unit_number = 3;
    IF actual <> expected THEN
        RAISE EXCEPTION 'G10 Unit 3 seed 033: expected % links, found % (check subsection titles / concept names)', expected, actual;
    END IF;
END $$;

COMMIT;
