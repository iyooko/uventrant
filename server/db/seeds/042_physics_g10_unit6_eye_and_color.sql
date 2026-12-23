-- Seed: Physics Grade 10, Unit 6 "Electromagnetic Waves and Geometrical Optics"
-- Part 3: Sections 6.6-6.9 (pages 228-245).
-- Concepts are verbatim/near-verbatim textbook definitions.
-- Requires seed 040 applied (for Unit 6 row). Idempotent.
-- Safety: aborts (and rolls back) if any link fails to resolve.

BEGIN;

-- 1. Subsections for 6.6-6.9 (exact TOC / section headings without numbers, first printed page).
INSERT INTO subsections (unit_id, title, page_number, body_read)
SELECT
    (SELECT id FROM textbook_units
     WHERE subject_id = (SELECT id FROM subjects WHERE name = 'Physics')
       AND grade_id = (SELECT id FROM grades WHERE number = 10)
       AND unit_number = 6),
    v.title, v.page_number, true
FROM (VALUES
    ('Human eye and optical instruments', 228),
    ('Primary colors of light and human vision', 238),
    ('Color addition of light', 240),
    ('Color subtraction of light using filters', 241)
) AS v(title, page_number)
ON CONFLICT (unit_id, title) DO NOTHING;

-- 2. Canonical concepts.
INSERT INTO canonical_concepts (name, description)
VALUES
    ('Human eye', 'A natural optical system whose cornea and crystalline lens focus an inverted real image of an object on the light-sensitive retina, sending electrical signals to the brain via the optic nerve.'),
    ('Power of accommodation', 'The ability of the eye''s crystalline lens (adjusted by ciliary muscles) to change its curvature and focal length to focus nearby and distant objects on the retina.'),
    ('Near point and far point', 'The near point (least distance of distinct vision) is the minimum distance for clear vision without strain (about 25 cm for a normal young adult); the far point is the farthest distance for clear vision (infinity for a normal eye).'),
    ('Myopia (near-sightedness)', 'A defect of vision in which distant objects cannot be seen clearly because the image forms in front of the retina. Corrected with a concave (diverging) lens.'),
    ('Hypermetropia (far-sightedness)', 'A defect of vision in which nearby objects cannot be seen clearly because light focuses behind the retina. Corrected with a convex (converging) lens.'),
    ('Presbyopia', 'An age-related defect of vision where the eye loses power of accommodation due to weakening ciliary muscles and less flexible lens; near point recedes. Corrected with converging or bi-focal lenses.'),
    ('Simple microscope', 'A converging lens of small focal length (magnifying glass) held within one focal length of an object to form an erect, magnified, virtual image.'),
    ('Compound microscope', 'An optical instrument using two convex lenses: an objective lens forms an enlarged real intermediate image, which is further magnified by an eyepiece lens.'),
    ('Refracting telescope', 'An optical telescope using a large convex objective lens to gather light and form a real inverted image of a distant object, which is magnified by an eyepiece lens.'),
    ('Reflecting telescope', 'An optical telescope using a large concave mirror (instead of a convex objective lens) to gather and focus light onto a secondary mirror and eyepiece.'),
    ('Photoreceptors (rods and cones)', 'Light-sensitive cells in the retina: cones are sensitive to color (three sets most sensitive to red, green, and blue), while rods are more sensitive to light intensity.'),
    ('Primary colors of light', 'Red, green, and blue (RGB): fundamental additive colors to human vision whose combinations produce all other visible light colors, and equal amounts produce white light.'),
    ('Color addition of light', 'Additive color mixing by combining primary colors of light: Red + Green = Yellow, Red + Blue = Magenta, Blue + Green = Cyan; equal amounts of all three produce white light.'),
    ('Secondary colors of light', 'Yellow, magenta, and cyan, produced by adding equal intensities of two primary colors of light.'),
    ('Color subtraction of light', 'Subtracting (absorbing) certain wavelengths from white light so only the remaining colors are reflected or transmitted. Used in paints, pigments, printing, and color filters.'),
    ('Subtractive primary colors', 'Yellow, magenta, and cyan, obtained by subtracting one additive primary color from white light: Yellow + Magenta = Red, Yellow + Cyan = Green, Magenta + Cyan = Blue; combining all three yields black.'),
    ('Complementary colors', 'The additive primary color absorbed by a subtractive primary: cyan''s complement is red, magenta''s is green, and yellow''s is blue.'),
    ('Pigment', 'A substance that gives an object its color by absorbing certain frequencies of light and reflecting others.'),
    ('Color filter', 'A substance or device that allows only certain colors of light to pass through it while absorbing all the rest.')
ON CONFLICT (name) DO NOTHING;

-- 3. Links.
CREATE TEMP TABLE _g10_u6c_links (concept_name text, subsection_title text) ON COMMIT DROP;

INSERT INTO _g10_u6c_links (concept_name, subsection_title) VALUES
    ('Human eye', 'Human eye and optical instruments'),
    ('Power of accommodation', 'Human eye and optical instruments'),
    ('Near point and far point', 'Human eye and optical instruments'),
    ('Myopia (near-sightedness)', 'Human eye and optical instruments'),
    ('Hypermetropia (far-sightedness)', 'Human eye and optical instruments'),
    ('Presbyopia', 'Human eye and optical instruments'),
    ('Simple microscope', 'Human eye and optical instruments'),
    ('Compound microscope', 'Human eye and optical instruments'),
    ('Refracting telescope', 'Human eye and optical instruments'),
    ('Reflecting telescope', 'Human eye and optical instruments'),
    ('Photoreceptors (rods and cones)', 'Primary colors of light and human vision'),
    ('Primary colors of light', 'Primary colors of light and human vision'),
    ('Color addition of light', 'Color addition of light'),
    ('Secondary colors of light', 'Color addition of light'),
    ('Color subtraction of light', 'Color subtraction of light using filters'),
    ('Subtractive primary colors', 'Color subtraction of light using filters'),
    ('Complementary colors', 'Color subtraction of light using filters'),
    ('Pigment', 'Color subtraction of light using filters'),
    ('Color filter', 'Color subtraction of light using filters');

INSERT INTO concept_occurrences (canonical_concept_id, subsection_id)
SELECT cc.id, s.id
FROM _g10_u6c_links l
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
    SELECT count(*) INTO expected FROM _g10_u6c_links;
    SELECT count(*) INTO actual
    FROM _g10_u6c_links l
    JOIN canonical_concepts cc ON cc.name = l.concept_name
    JOIN subsections s ON s.title = l.subsection_title
    JOIN textbook_units tu ON tu.id = s.unit_id
    JOIN subjects subj ON subj.id = tu.subject_id
    JOIN grades g ON g.id = tu.grade_id
    JOIN concept_occurrences co ON co.canonical_concept_id = cc.id AND co.subsection_id = s.id
    WHERE subj.name = 'Physics' AND g.number = 10 AND tu.unit_number = 6;
    IF actual <> expected THEN
        RAISE EXCEPTION 'G10 Unit 6 seed 042: expected % links, found % (apply seed 040 first)', expected, actual;
    END IF;
END $$;

COMMIT;
