-- Seed: Physics Grade 10, Unit 6 "Electromagnetic Waves and Geometrical Optics"
-- Part 2: Section 6.5 "Mirrors and lenses" (pages 203-227).
-- Concepts are verbatim/near-verbatim textbook definitions.
-- Requires seed 040 applied (for Unit 6 row). Idempotent.
-- Safety: aborts (and rolls back) if any link fails to resolve.

BEGIN;

-- 1. Subsection 6.5.
INSERT INTO subsections (unit_id, title, page_number, body_read)
SELECT
    (SELECT id FROM textbook_units
     WHERE subject_id = (SELECT id FROM subjects WHERE name = 'Physics')
       AND grade_id = (SELECT id FROM grades WHERE number = 10)
       AND unit_number = 6),
    'Mirrors and lenses', 203, true
ON CONFLICT (unit_id, title) DO NOTHING;

-- 2. Canonical concepts.
INSERT INTO canonical_concepts (name, description)
VALUES
    ('Mirror', 'A reflective surface that does not allow the passage of light and instead bounces it off, producing an image. Two types: plane and spherical.'),
    ('Plane mirror', 'A mirror with a flat reflective surface. Forms an image that is virtual, upright, the same size as the object, the same distance behind the mirror as the object is in front, and laterally inverted.'),
    ('Virtual image', 'An image formed where diverging reflected or refracted rays appear to intersect when extended backward; cannot be formed on a screen.'),
    ('Real image', 'An image formed by the actual intersection of reflected or refracted light rays; can be projected onto a screen (inverted for single spherical mirrors and convex lenses).'),
    ('Inclined plane mirrors', 'Two plane mirrors inclined at an angle theta form (360/theta - 1) images when 360/theta is even, and approximately 360/theta images when odd.'),
    ('Spherical mirror', 'A mirror formed by the inside (concave) or outside (convex) surface of a sphere.'),
    ('Concave mirror', 'A spherical mirror whose reflecting surface curves inward (like the bowl of a spoon), causing parallel light rays to converge.'),
    ('Convex mirror', 'A spherical mirror whose reflecting surface curves outward (like the back of a spoon), causing parallel light rays to diverge and always forming a virtual, erect, diminished image.'),
    ('Center of curvature (C)', 'The center of the sphere of which a spherical mirror or lens surface is a part. Radius of curvature R is the radius of that sphere.'),
    ('Pole (mirror)', 'The middle point P of the reflecting surface of a spherical mirror.'),
    ('Principal axis', 'The straight line passing through the center of curvature and pole of a mirror (or through the two centers of curvature of a lens).'),
    ('Aperture', 'The circular outline (effective diameter) of a spherical mirror or lens, measuring its size.'),
    ('Principal focus (F)', 'The point on the principal axis where parallel rays converge or appear to diverge after reflection from a spherical mirror or refraction through a lens.'),
    ('Focal length (f)', 'The distance between the pole and principal focus of a mirror (R = 2f for small apertures), or between the optical center and principal focus of a lens.'),
    ('Mirror formula', 'Relates object distance (u), image distance (v), and focal length (f) of a spherical mirror: 1/v + 1/u = 1/f.'),
    ('Magnification', 'The ratio of image height (h'') to object height (h), also given by m = h''/h = -v/u for spherical mirrors and lenses.'),
    ('Lens', 'A curved piece of transparent material bounded by two surfaces, at least one spherical, that refracts light in a predictable way.'),
    ('Convex lens', 'Also called converging lens: a double convex lens thicker at the middle than at the edges that converges parallel light rays after refraction.'),
    ('Concave lens', 'Also called diverging lens: a double concave lens thicker at the edges than at the middle that diverges parallel light rays after refraction and always forms a virtual, erect, diminished image.'),
    ('Optical center (O)', 'The central point of a lens; a ray of light passing through it emerges without any deviation.'),
    ('Lens formula', 'Relates object distance (u), image distance (v), and focal length (f) of a lens: 1/u + 1/v = 1/f.')
ON CONFLICT (name) DO NOTHING;

-- 3. Links.
CREATE TEMP TABLE _g10_u6b_links (concept_name text, subsection_title text) ON COMMIT DROP;

INSERT INTO _g10_u6b_links (concept_name, subsection_title) VALUES
    ('Mirror', 'Mirrors and lenses'),
    ('Plane mirror', 'Mirrors and lenses'),
    ('Virtual image', 'Mirrors and lenses'),
    ('Real image', 'Mirrors and lenses'),
    ('Inclined plane mirrors', 'Mirrors and lenses'),
    ('Spherical mirror', 'Mirrors and lenses'),
    ('Concave mirror', 'Mirrors and lenses'),
    ('Convex mirror', 'Mirrors and lenses'),
    ('Center of curvature (C)', 'Mirrors and lenses'),
    ('Pole (mirror)', 'Mirrors and lenses'),
    ('Principal axis', 'Mirrors and lenses'),
    ('Aperture', 'Mirrors and lenses'),
    ('Principal focus (F)', 'Mirrors and lenses'),
    ('Focal length (f)', 'Mirrors and lenses'),
    ('Mirror formula', 'Mirrors and lenses'),
    ('Magnification', 'Mirrors and lenses'),
    ('Lens', 'Mirrors and lenses'),
    ('Convex lens', 'Mirrors and lenses'),
    ('Concave lens', 'Mirrors and lenses'),
    ('Optical center (O)', 'Mirrors and lenses'),
    ('Lens formula', 'Mirrors and lenses');

INSERT INTO concept_occurrences (canonical_concept_id, subsection_id)
SELECT cc.id, s.id
FROM _g10_u6b_links l
JOIN canonical_concepts cc ON cc.name = l.concept_name
JOIN subsections s ON s.title = l.subsection_title
JOIN textbook_units tu ON tu.id = s.unit_id
JOIN subjects subj ON subj.id = tu.subject_id
JOIN grades g ON g.id = tu.grade_id
WHERE subj.name = 'Physics' AND g.number = 10 AND tu.unit_number = 6
ON CONFLICT (canonical_concept_id, subsection_id) DO NOTHING;

DO $$
DECLARE expected int; actual int;
BEGIN
    SELECT count(*) INTO expected FROM _g10_u6b_links;
    SELECT count(*) INTO actual
    FROM _g10_u6b_links l
    JOIN canonical_concepts cc ON cc.name = l.concept_name
    JOIN subsections s ON s.title = l.subsection_title
    JOIN textbook_units tu ON tu.id = s.unit_id
    JOIN subjects subj ON subj.id = tu.subject_id
    JOIN grades g ON g.id = tu.grade_id
    JOIN concept_occurrences co ON co.canonical_concept_id = cc.id AND co.subsection_id = s.id
    WHERE subj.name = 'Physics' AND g.number = 10 AND tu.unit_number = 6;
    IF actual <> expected THEN
        RAISE EXCEPTION 'G10 Unit 6 seed 041: expected % links, found % (apply seed 040 first)', expected, actual;
    END IF;
END $$;

COMMIT;
