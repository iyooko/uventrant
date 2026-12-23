-- Seed: prerequisite graph edges for Physics Grade 10, Unit 6
-- "Electromagnetic Waves and Geometrical Optics".
-- Convention: from_concept = the prerequisite, to_concept = the dependent concept.
-- Requires seeds 040-042 applied. Idempotent.
-- Safety: aborts (and rolls back) if any edge fails to resolve.

BEGIN;

CREATE TEMP TABLE _g10_u6_rel (prereq text, dependent text, rtype text, tier text, notes text) ON COMMIT DROP;

INSERT INTO _g10_u6_rel (prereq, dependent, rtype, tier, notes) VALUES
    -- Sections 6.1-6.2: EM waves & spectrum (pp. 177-185)
    ('Optics', 'Geometrical optics', 'prerequisite', 'SOURCE_EXPLICIT', 'p.177'),
    ('Transverse wave', 'Electromagnetic wave', 'prerequisite', 'SOURCE_EXPLICIT', 'p.178, EM waves are transverse waves'),
    ('Electromagnetic wave', 'Radiant energy', 'prerequisite', 'SOURCE_EXPLICIT', 'p.179, energy carried by EM waves'),
    ('Electromagnetic wave', 'Electromagnetic spectrum', 'prerequisite', 'SOURCE_EXPLICIT', 'p.180'),
    ('Electromagnetic spectrum', 'Radio waves', 'prerequisite', 'SOURCE_EXPLICIT', 'p.180-181'),
    ('Electromagnetic spectrum', 'Microwaves', 'prerequisite', 'SOURCE_EXPLICIT', 'p.180-181'),
    ('Electromagnetic spectrum', 'Infrared waves', 'prerequisite', 'SOURCE_EXPLICIT', 'p.180-182'),
    ('Electromagnetic spectrum', 'Visible light', 'prerequisite', 'SOURCE_EXPLICIT', 'p.180-182'),
    ('Electromagnetic spectrum', 'Ultraviolet rays', 'prerequisite', 'SOURCE_EXPLICIT', 'p.180-183'),
    ('Electromagnetic spectrum', 'X-rays', 'prerequisite', 'SOURCE_EXPLICIT', 'p.180-184'),
    ('Electromagnetic spectrum', 'Gamma rays', 'prerequisite', 'SOURCE_EXPLICIT', 'p.180-184'),
    -- Section 6.3: Light as a wave (pp. 186-189)
    ('Visible light', 'Speed of light', 'prerequisite', 'SOURCE_SUPPORTED', 'p.186'),
    ('Electromagnetic wave', 'Speed of light', 'prerequisite', 'SOURCE_EXPLICIT', 'p.186-187'),
    ('Speed of light', 'Wave speed equation', 'prerequisite', 'SOURCE_EXPLICIT', 'p.187, eq 6.1, c = lambda f'),
    ('Geometrical optics', 'Light ray', 'prerequisite', 'SOURCE_EXPLICIT', 'p.177, p.188'),
    ('Light ray', 'Ray diagram', 'prerequisite', 'SOURCE_EXPLICIT', 'p.188'),
    -- Section 6.4: Reflection, refraction, TIR, dispersion (pp. 190-201)
    ('Light ray', 'Reflection of light', 'prerequisite', 'SOURCE_EXPLICIT', 'p.190'),
    ('Reflection of light', 'Law of reflection', 'prerequisite', 'SOURCE_EXPLICIT', 'p.190-191'),
    ('Law of reflection', 'Specular reflection', 'prerequisite', 'SOURCE_EXPLICIT', 'p.191'),
    ('Law of reflection', 'Diffuse reflection', 'prerequisite', 'SOURCE_EXPLICIT', 'p.191'),
    ('Light ray', 'Refraction of light', 'prerequisite', 'SOURCE_EXPLICIT', 'p.192'),
    ('Speed of light', 'Refraction of light', 'prerequisite', 'SOURCE_EXPLICIT', 'p.192-193, bending occurs when velocity changes'),
    ('Refraction of light', 'Refractive index', 'prerequisite', 'SOURCE_EXPLICIT', 'p.193-195, eq 6.3-6.5'),
    ('Speed of light', 'Refractive index', 'prerequisite', 'SOURCE_EXPLICIT', 'p.195, eq 6.5, n = c/v'),
    ('Refraction of light', 'Snell''s law', 'prerequisite', 'SOURCE_EXPLICIT', 'p.193, p.195, eq 6.2 and 6.6'),
    ('Refractive index', 'Snell''s law', 'prerequisite', 'SOURCE_EXPLICIT', 'p.195, eq 6.6'),
    ('Snell''s law', 'Total internal reflection', 'prerequisite', 'SOURCE_EXPLICIT', 'p.196-197, eq 6.7'),
    ('Refractive index', 'Total internal reflection', 'prerequisite', 'SOURCE_EXPLICIT', 'p.197-198, theta_c = sin^-1(n2/n1)'),
    ('Total internal reflection', 'Optical fibre', 'prerequisite', 'SOURCE_EXPLICIT', 'p.198'),
    ('Refraction of light', 'Dispersion of light', 'prerequisite', 'SOURCE_EXPLICIT', 'p.199-200, prism splits white light'),
    ('Visible light', 'Dispersion of light', 'prerequisite', 'SOURCE_EXPLICIT', 'p.199-200, VIBGYOR spectrum'),
    -- Section 6.5: Mirrors and lenses (pp. 203-225)
    ('Reflection of light', 'Mirror', 'prerequisite', 'SOURCE_EXPLICIT', 'p.203'),
    ('Law of reflection', 'Plane mirror', 'prerequisite', 'SOURCE_EXPLICIT', 'p.204-205'),
    ('Mirror', 'Plane mirror', 'prerequisite', 'SOURCE_EXPLICIT', 'p.204'),
    ('Plane mirror', 'Virtual image', 'prerequisite', 'SOURCE_EXPLICIT', 'p.205'),
    ('Plane mirror', 'Inclined plane mirrors', 'prerequisite', 'SOURCE_EXPLICIT', 'p.205-206'),
    ('Mirror', 'Spherical mirror', 'prerequisite', 'SOURCE_EXPLICIT', 'p.204, p.206'),
    ('Spherical mirror', 'Concave mirror', 'prerequisite', 'SOURCE_EXPLICIT', 'p.206'),
    ('Spherical mirror', 'Convex mirror', 'prerequisite', 'SOURCE_EXPLICIT', 'p.206'),
    ('Spherical mirror', 'Center of curvature (C)', 'prerequisite', 'SOURCE_EXPLICIT', 'p.207'),
    ('Spherical mirror', 'Pole (mirror)', 'prerequisite', 'SOURCE_EXPLICIT', 'p.207'),
    ('Center of curvature (C)', 'Principal axis', 'prerequisite', 'SOURCE_EXPLICIT', 'p.207'),
    ('Pole (mirror)', 'Principal axis', 'prerequisite', 'SOURCE_EXPLICIT', 'p.207'),
    ('Spherical mirror', 'Aperture', 'prerequisite', 'SOURCE_EXPLICIT', 'p.207'),
    ('Principal axis', 'Principal focus (F)', 'prerequisite', 'SOURCE_EXPLICIT', 'p.207'),
    ('Principal focus (F)', 'Focal length (f)', 'prerequisite', 'SOURCE_EXPLICIT', 'p.207, R = 2f'),
    ('Concave mirror', 'Real image', 'prerequisite', 'SOURCE_EXPLICIT', 'p.209, Table 6.2'),
    ('Convex mirror', 'Virtual image', 'prerequisite', 'SOURCE_EXPLICIT', 'p.211-212, Table 6.3'),
    ('Focal length (f)', 'Mirror formula', 'prerequisite', 'SOURCE_EXPLICIT', 'p.212, eq 6.8'),
    ('Spherical mirror', 'Mirror formula', 'prerequisite', 'SOURCE_EXPLICIT', 'p.212, eq 6.8'),
    ('Mirror formula', 'Magnification', 'prerequisite', 'SOURCE_SUPPORTED', 'p.213, eq 6.9-6.10'),
    ('Refraction of light', 'Lens', 'prerequisite', 'SOURCE_EXPLICIT', 'p.203, p.215'),
    ('Lens', 'Convex lens', 'prerequisite', 'SOURCE_EXPLICIT', 'p.216'),
    ('Lens', 'Concave lens', 'prerequisite', 'SOURCE_EXPLICIT', 'p.216'),
    ('Lens', 'Optical center (O)', 'prerequisite', 'SOURCE_EXPLICIT', 'p.216'),
    ('Optical center (O)', 'Focal length (f)', 'prerequisite', 'SOURCE_EXPLICIT', 'p.217'),
    ('Focal length (f)', 'Lens formula', 'prerequisite', 'SOURCE_EXPLICIT', 'p.222, eq 6.11'),
    ('Lens', 'Lens formula', 'prerequisite', 'SOURCE_EXPLICIT', 'p.222, eq 6.11'),
    ('Lens formula', 'Magnification', 'prerequisite', 'SOURCE_SUPPORTED', 'p.222-223, eq 6.12-6.13'),
    -- Section 6.6: Human eye and optical instruments (pp. 228-237)
    ('Convex lens', 'Human eye', 'prerequisite', 'SOURCE_SUPPORTED', 'p.228-229, crystalline lens focuses real image on retina'),
    ('Human eye', 'Power of accommodation', 'prerequisite', 'SOURCE_EXPLICIT', 'p.229'),
    ('Power of accommodation', 'Near point and far point', 'prerequisite', 'SOURCE_EXPLICIT', 'p.229'),
    ('Human eye', 'Myopia (near-sightedness)', 'prerequisite', 'SOURCE_EXPLICIT', 'p.230'),
    ('Concave lens', 'Myopia (near-sightedness)', 'prerequisite', 'SOURCE_EXPLICIT', 'p.230, corrected with concave lens'),
    ('Human eye', 'Hypermetropia (far-sightedness)', 'prerequisite', 'SOURCE_EXPLICIT', 'p.231'),
    ('Convex lens', 'Hypermetropia (far-sightedness)', 'prerequisite', 'SOURCE_EXPLICIT', 'p.231, corrected with convex lens'),
    ('Power of accommodation', 'Presbyopia', 'prerequisite', 'SOURCE_EXPLICIT', 'p.231-232'),
    ('Convex lens', 'Simple microscope', 'prerequisite', 'SOURCE_EXPLICIT', 'p.232'),
    ('Simple microscope', 'Compound microscope', 'prerequisite', 'SOURCE_EXPLICIT', 'p.233'),
    ('Convex lens', 'Compound microscope', 'prerequisite', 'SOURCE_EXPLICIT', 'p.233'),
    ('Convex lens', 'Refracting telescope', 'prerequisite', 'SOURCE_EXPLICIT', 'p.234'),
    ('Concave mirror', 'Reflecting telescope', 'prerequisite', 'SOURCE_EXPLICIT', 'p.235-236'),
    -- Sections 6.7-6.9: Color (pp. 238-244)
    ('Human eye', 'Photoreceptors (rods and cones)', 'prerequisite', 'SOURCE_EXPLICIT', 'p.238'),
    ('Photoreceptors (rods and cones)', 'Primary colors of light', 'prerequisite', 'SOURCE_EXPLICIT', 'p.239'),
    ('Primary colors of light', 'Color addition of light', 'prerequisite', 'SOURCE_EXPLICIT', 'p.240'),
    ('Color addition of light', 'Secondary colors of light', 'prerequisite', 'SOURCE_EXPLICIT', 'p.240'),
    ('Color addition of light', 'Color subtraction of light', 'prerequisite', 'SOURCE_EXPLICIT', 'p.241-242'),
    ('Secondary colors of light', 'Subtractive primary colors', 'prerequisite', 'SOURCE_EXPLICIT', 'p.242'),
    ('Subtractive primary colors', 'Complementary colors', 'prerequisite', 'SOURCE_EXPLICIT', 'p.242'),
    ('Color subtraction of light', 'Pigment', 'prerequisite', 'SOURCE_EXPLICIT', 'p.242'),
    ('Color subtraction of light', 'Color filter', 'prerequisite', 'SOURCE_EXPLICIT', 'p.242');

INSERT INTO concept_relationships (from_concept_id, to_concept_id, relationship_type, evidence_tier, notes)
SELECT f.id, t.id, r.rtype::relationship_type, r.tier::evidence_tier, r.notes
FROM _g10_u6_rel r
JOIN canonical_concepts f ON f.name = r.prereq
JOIN canonical_concepts t ON t.name = r.dependent
ON CONFLICT (from_concept_id, to_concept_id, relationship_type) DO NOTHING;

DO $$
DECLARE expected int; actual int;
BEGIN
    SELECT count(*) INTO expected FROM _g10_u6_rel;
    SELECT count(*) INTO actual
    FROM _g10_u6_rel r
    JOIN canonical_concepts f ON f.name = r.prereq
    JOIN canonical_concepts t ON t.name = r.dependent
    JOIN concept_relationships cr ON cr.from_concept_id = f.id
        AND cr.to_concept_id = t.id
        AND cr.relationship_type = r.rtype::relationship_type;
    IF actual <> expected THEN
        RAISE EXCEPTION 'G10 Unit 6 seed 043: expected % edges, found % (apply seeds 040-042 first)', expected, actual;
    END IF;
END $$;

COMMIT;
