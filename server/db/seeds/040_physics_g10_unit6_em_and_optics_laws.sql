-- Seed: Physics Grade 10, Unit 6 "Electromagnetic Waves and Geometrical Optics"
-- Part 1: Sections 6.1-6.4 (pages 177-202).
-- Reuses existing Grade 9 canonical_concepts: 'Optics', 'Mechanical wave',
-- 'Electromagnetic wave', 'Transverse wave', 'Longitudinal wave', 'Wave speed equation'.
-- Concepts are verbatim/near-verbatim textbook definitions.
-- Idempotent script. Follows the pattern of seeds 024/026/027.
-- Safety: aborts (and rolls back) if any link fails to resolve.

BEGIN;

-- 1. Unit 6 row.
INSERT INTO textbook_units (subject_id, grade_id, unit_number, title)
SELECT
    (SELECT id FROM subjects WHERE name = 'Physics'),
    (SELECT id FROM grades WHERE number = 10),
    6,
    'Electromagnetic Waves and Geometrical Optics'
ON CONFLICT (subject_id, grade_id, unit_number) DO NOTHING;

UPDATE textbook_units
SET title = 'Electromagnetic Waves and Geometrical Optics'
WHERE subject_id = (SELECT id FROM subjects WHERE name = 'Physics')
  AND grade_id = (SELECT id FROM grades WHERE number = 10)
  AND unit_number = 6;

-- 2. Subsections for 6.1-6.4 (exact TOC / section headings without numbers, first printed page).
INSERT INTO subsections (unit_id, title, page_number, body_read)
SELECT
    (SELECT id FROM textbook_units
     WHERE subject_id = (SELECT id FROM subjects WHERE name = 'Physics')
       AND grade_id = (SELECT id FROM grades WHERE number = 10)
       AND unit_number = 6),
    v.title, v.page_number, true
FROM (VALUES
    ('Electromagnetic (EM) waves', 178),
    ('EM Spectrum', 180),
    ('Light as a wave', 186),
    ('Laws of reflection & refraction', 190)
) AS v(title, page_number)
ON CONFLICT (unit_id, title) DO NOTHING;

-- 3. Canonical concepts (reused G9 names are skipped via ON CONFLICT DO NOTHING).
INSERT INTO canonical_concepts (name, description)
VALUES
    ('Optics', 'The study of how light interacts with materials.'),
    ('Geometrical optics', 'The branch of optics modeling light with rays, focusing on the shape of materials and the angles at which light rays strike them.'),
    ('Mechanical wave', 'A wave that uses matter to transfer energy and cannot travel through empty space.'),
    ('Electromagnetic wave', 'A transverse wave consisting of oscillating electric and magnetic fields that can travel through empty space or matter at the speed of light.'),
    ('Transverse wave', 'A wave in which the direction of oscillation is perpendicular to the direction of propagation.'),
    ('Longitudinal wave', 'A wave in which the direction of oscillation is parallel to the direction of propagation.'),
    ('Radiant energy', 'The energy carried by electromagnetic waves (such as from the Sun).'),
    ('Electromagnetic spectrum', 'The complete range of EM wave frequencies and wavelengths: radio waves, microwaves, infrared, visible light, ultraviolet, X-rays, and gamma rays. Gamma rays have the highest energy and are most penetrating; radio waves have the lowest energy.'),
    ('Radio waves', 'EM waves with the lowest frequencies (about 500 kHz to 1000 MHz) and longest wavelengths (around 1 m to thousands of meters), used mainly for communications.'),
    ('Microwaves', 'High-frequency radio waves with wavelengths of a couple of centimeters, used for cooking, mobile phones, speed cameras, and radar.'),
    ('Infrared waves', 'EM waves just below visible red light, emitted by warm/hot objects and felt as warmth; used in remote controls, heat lamps, night vision, and weather satellites.'),
    ('Visible light', 'The small portion of the EM spectrum detectable by human eyes: frequency about 4 x 10^14 Hz to 7 x 10^14 Hz, wavelength in vacuum about 700 nm to 400 nm.'),
    ('Ultraviolet rays', 'EM radiation with wavelengths from about 400 nm down to 0.6 nm; mostly absorbed by the ozone layer, used for sterilization and vitamin D production, harmful to eyes and skin in large doses.'),
    ('X-rays', 'Very high-frequency, high-energy EM waves that pass through most substances, used in medical imaging and airport security.'),
    ('Gamma rays', 'Extremely high-frequency, highest-energy EM waves emitted by stars and radioactive substances; used in radiotherapy, tracers, and sterilization; require lead or concrete shielding.'),
    ('Speed of light', 'Constant speed of all EM waves in a vacuum: c = 2.99792458 x 10^8 m/s (approximately 3.00 x 10^8 m/s). Light slows down when traveling through matter.'),
    ('Wave speed equation', 'For EM waves in vacuum, c = lambda x f, where lambda is wavelength and f is frequency.'),
    ('Light ray', 'An arrow-headed straight line representing the direction of propagation of light. A collection of rays is called a beam.'),
    ('Ray diagram', 'A drawing using straight arrow-headed lines that shows the path of light rays.'),
    ('Reflection of light', 'The change in direction (bouncing back) of light rays at a surface that causes them to move away from the surface.'),
    ('Law of reflection', 'The angle of incidence equals the angle of reflection (theta_i = theta_r), and the incident ray, normal, and reflected ray all lie in the same plane.'),
    ('Specular reflection', 'Reflection from a smooth shiny surface in which parallel incident rays reflect in the same direction.'),
    ('Diffuse reflection', 'Reflection from a rough surface in which reflected light is sent out in many directions.'),
    ('Refraction of light', 'The bending of light as it moves from one optical medium to another due to a change in its speed.'),
    ('Snell''s law', 'Law of refraction: the incident ray, refracted ray, and normal lie in the same plane, and n1 sin(theta_1) = n2 sin(theta_2).'),
    ('Refractive index', 'The absolute refractive index n of a medium is the ratio of the speed of light in a vacuum to its speed in the medium: n = c / v. Relative refractive index n21 = v1 / v2.'),
    ('Total internal reflection', 'Complete reflection of light back into an optically denser medium when light travels toward a rarer medium at an angle of incidence exceeding the critical angle theta_c = sin^-1(n2 / n1).'),
    ('Optical fibre', 'A thin flexible fibre that guides light (such as laser pulses) over long distances by multiple total internal reflections; used in telecommunications and medical endoscopes.'),
    ('Dispersion of light', 'The splitting of white light into its component color spectrum (VIBGYOR) as it passes through a prism or water droplets, because red refracts least and violet refracts most.')
ON CONFLICT (name) DO NOTHING;

-- 4. Links.
CREATE TEMP TABLE _g10_u6a_links (concept_name text, subsection_title text) ON COMMIT DROP;

INSERT INTO _g10_u6a_links (concept_name, subsection_title) VALUES
    ('Optics', 'Electromagnetic (EM) waves'),
    ('Geometrical optics', 'Electromagnetic (EM) waves'),
    ('Mechanical wave', 'Electromagnetic (EM) waves'),
    ('Electromagnetic wave', 'Electromagnetic (EM) waves'),
    ('Transverse wave', 'Electromagnetic (EM) waves'),
    ('Longitudinal wave', 'Electromagnetic (EM) waves'),
    ('Radiant energy', 'Electromagnetic (EM) waves'),
    ('Electromagnetic spectrum', 'EM Spectrum'),
    ('Radio waves', 'EM Spectrum'),
    ('Microwaves', 'EM Spectrum'),
    ('Infrared waves', 'EM Spectrum'),
    ('Visible light', 'EM Spectrum'),
    ('Ultraviolet rays', 'EM Spectrum'),
    ('X-rays', 'EM Spectrum'),
    ('Gamma rays', 'EM Spectrum'),
    ('Speed of light', 'Light as a wave'),
    ('Wave speed equation', 'Light as a wave'),
    ('Light ray', 'Light as a wave'),
    ('Ray diagram', 'Light as a wave'),
    ('Reflection of light', 'Laws of reflection & refraction'),
    ('Law of reflection', 'Laws of reflection & refraction'),
    ('Specular reflection', 'Laws of reflection & refraction'),
    ('Diffuse reflection', 'Laws of reflection & refraction'),
    ('Refraction of light', 'Laws of reflection & refraction'),
    ('Snell''s law', 'Laws of reflection & refraction'),
    ('Refractive index', 'Laws of reflection & refraction'),
    ('Total internal reflection', 'Laws of reflection & refraction'),
    ('Optical fibre', 'Laws of reflection & refraction'),
    ('Dispersion of light', 'Laws of reflection & refraction');

INSERT INTO concept_occurrences (canonical_concept_id, subsection_id)
SELECT cc.id, s.id
FROM _g10_u6a_links l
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
    SELECT count(*) INTO expected FROM _g10_u6a_links;
    SELECT count(*) INTO actual
    FROM _g10_u6a_links l
    JOIN canonical_concepts cc ON cc.name = l.concept_name
    JOIN subsections s ON s.title = l.subsection_title
    JOIN textbook_units tu ON tu.id = s.unit_id
    JOIN subjects subj ON subj.id = tu.subject_id
    JOIN grades g ON g.id = tu.grade_id
    JOIN concept_occurrences co ON co.canonical_concept_id = cc.id AND co.subsection_id = s.id
    WHERE subj.name = 'Physics' AND g.number = 10 AND tu.unit_number = 6;
    IF actual <> expected THEN
        RAISE EXCEPTION 'G10 Unit 6 seed 040: expected % links, found % (check subsection titles / concept names)', expected, actual;
    END IF;
END $$;

COMMIT;
