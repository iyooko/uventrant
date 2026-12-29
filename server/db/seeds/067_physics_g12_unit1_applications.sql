-- Seed: Physics Grade 12, Unit 1 "Application of physics in other fields"
-- Sections 1.1-1.5 (pages 1-23).
-- Reuses existing canonical_concepts:
--   'Chemistry (related field)', 'Biophysics (related field)', 'Astrophysics',
--   'Geology (related field)', 'Engineering (related field)',
--   'Medical Physics (related field)', 'Magnetic Resonance Imaging (MRI)',
--   'X-rays', 'Radiation therapy', 'Optical fibre', 'Radio waves',
--   'Microwaves', 'Infrared waves'.
-- Inserts Grade 12 into grades (idempotent).
-- No people, institutions, or historical figures as concepts.
-- Textbook errors noted in docs/review-g12.md (not propagated into descriptions).

BEGIN;

-- 1. Grade 12 and Unit 1 rows.
INSERT INTO grades (number)
VALUES (12)
ON CONFLICT (number) DO NOTHING;

INSERT INTO textbook_units (subject_id, grade_id, unit_number, title)
SELECT
    (SELECT id FROM subjects WHERE name = 'Physics'),
    (SELECT id FROM grades WHERE number = 12),
    1,
    'Application of physics in other fields'
ON CONFLICT (subject_id, grade_id, unit_number) DO NOTHING;

UPDATE textbook_units
SET title = 'Application of physics in other fields'
WHERE subject_id = (SELECT id FROM subjects WHERE name = 'Physics')
  AND grade_id = (SELECT id FROM grades WHERE number = 12)
  AND unit_number = 1;

-- 2. Subsections (exact TOC / section headings without numbers, first printed page).
INSERT INTO subsections (unit_id, title, page_number, body_read)
SELECT
    (SELECT id FROM textbook_units
     WHERE subject_id = (SELECT id FROM subjects WHERE name = 'Physics')
       AND grade_id = (SELECT id FROM grades WHERE number = 12)
       AND unit_number = 1),
    v.title, v.page_number, true
FROM (VALUES
    ('Physics and other sciences', 2),
    ('Physics and engineering', 9),
    ('Medical physics', 12),
    ('Physics and defense technology', 17),
    ('Physics in communication', 20)
) AS v(title, page_number)
ON CONFLICT (unit_id, title) DO NOTHING;

-- 3. Canonical concepts (reused names are skipped via ON CONFLICT DO NOTHING).
INSERT INTO canonical_concepts (name, description)
VALUES
    ('Chemistry (related field)', 'Discipline overlapping with physics in atomic structure, chemical bonding, molecular properties, thermodynamics, and spectroscopy.'),
    ('Spectroscopy', 'The study of the interaction between matter and electromagnetic radiation as a function of the wavelength or frequency of the radiation.'),
    ('Biophysics (related field)', 'Application of physics concepts—including mechanics, fluid flow, sound, electricity, and optics—to explain biological processes and structures.'),
    ('Center of gravity', 'The point at which a body''s weight effectively acts; a body under gravity is in stable equilibrium when its center of gravity lies directly over its base of support.'),
    ('Astrophysics', 'The study of the physics of astronomical objects—including planets, stars, galaxies, and the universe—using gravitation, optics, electromagnetism, and atomic physics.'),
    ('Apparent brightness', 'The observed brightness of an astronomical object, which obeys the inverse square law: apparent brightness is proportional to luminosity divided by distance squared.'),
    ('Luminosity', 'The true (intrinsic) brightness of an astronomical object.'),
    ('Light year', 'An astronomical unit of distance equal to the distance that light travels in one year.'),
    ('Bohr atomic model', 'A model of the atom in which electrons occupy discrete energy orbits; transitions between orbits emit or absorb photons with energy equal to the orbit energy difference.'),
    ('Photon', 'A quantum of electromagnetic radiation emitted when an electron jumps from a higher to a lower atomic orbit, or absorbed when an electron jumps from a lower to a higher orbit.'),
    ('Atomic emission and absorption spectra', 'Characteristic wavelengths of light emitted or absorbed during electron transitions in atoms, used to infer the composition, temperature, and motion of astronomical objects.'),
    ('Geology (related field)', 'Branch of Earth science studying the solid and liquid matter of the Earth using mechanics, stress and strain, optics, waves, radioactivity, electricity, magnetism, and fluid flow.'),
    ('Engineering (related field)', 'Discipline applying physical laws and mathematics to design, build, and maintain structures, machines, electrical systems, and industrial processes.'),
    ('Civil engineering', 'Branch of engineering focused on designing and building structures such as bridges, dams, skyscrapers, roads, and railways using forces, gravity, fluid pressure, and elasticity.'),
    ('Mechanical engineering', 'Branch of engineering focused on designing mechanical systems such as engines, vehicles, aircraft, and robotics using mechanics, dynamics, thermodynamics, stresses, and aerodynamics.'),
    ('Electrical engineering', 'Branch of engineering focused on designing electrical circuits, motors, electronic appliances, optical fiber networks, computers, and communication links using electromagnetism, mechanics, and thermodynamics.'),
    ('Chemical engineering', 'Branch of engineering focused on producing materials through chemical processes, applying molecular physics, bonding, and thermodynamics to process design and refining.'),
    ('Medical Physics (related field)', 'Branch of physics applying physical principles and technologies to the diagnosis and treatment of abnormal tissues and medical conditions.'),
    ('Medical imaging', 'Diagnostic techniques for viewing the interior of the human body using electromagnetic radiation (optical, X-ray, MRI, thermography), ultrasound, chemical, or electrical methods.'),
    ('Magnetic Resonance Imaging (MRI)', 'Diagnostic imaging technique using a strong magnetic field and pulsed radiofrequency energy to detect energy released by hydrogen nuclei (protons) in water-rich tissues.'),
    ('X-ray computed tomography (CT scan)', 'Diagnostic imaging technique in which rotating X-ray sources and detectors record multiple projections that a computer combines into detailed cross-sectional images (tomograms).'),
    ('X-rays', 'High-energy electromagnetic radiation differentially absorbed by body tissues according to density and atomic number to produce radiographic images.'),
    ('Stethoscope', 'An acoustic medical instrument with a bell-shaped cavity and hollow flexible tube that conducts internal body sounds (heart, lungs, blood flow) to the listener across tens to thousands of hertz.'),
    ('Ultrasound', 'Sound waves with frequencies above 20 kHz (0.02 MHz); medical diagnostic ultrasound typically uses 3.5–10 MHz waves whose reflections, scattering, and absorption form tissue images.'),
    ('Echogenicity (ultrasound imaging)', 'Classification of ultrasound image regions by reflected echo strength: anechoic (no echoes, black, fluid-filled), hypoechoic (few echoes, dark gray), and hyperechoic (strong echoes, light gray).'),
    ('Radiation therapy', 'Therapeutic use of controlled doses of ionizing radiation (from internal radioactive implants or external gamma-ray/X-ray beams) to destroy cancerous tissue while minimizing damage to healthy tissue.'),
    ('Radar (Radio Detection and Ranging)', 'Electronic system that transmits electromagnetic waves and analyzes reflected echoes to detect and range distant objects using R = ct / 2.'),
    ('Missile', 'A rocket- or jet-propelled guided weapon; cruise missiles are jet-propelled throughout flight, while ballistic missiles are rocket-powered initially and then follow an arc trajectory under gravity and air resistance.'),
    ('Infrared night vision', 'Imaging technology that detects thermal infrared radiation emitted by objects in proportion to their temperature to form electronic images without visible light.'),
    ('Communication system', 'A system that transfers information from a source to a receiver via a transmission medium; classified as wired (wires, optical fiber) or wireless (radio waves, microwaves, infrared waves).'),
    ('Optical fibre', 'A wired optical communication medium that transmits light signals over long distances.'),
    ('Radio waves', 'Long-wavelength electromagnetic waves used in wireless communication, broadcasting, and radar.'),
    ('Microwaves', 'Electromagnetic waves shorter than radio waves used in wireless and satellite communication.'),
    ('Infrared waves', 'Electromagnetic waves just beyond visible red light used in thermal imaging, night vision, and short-range wireless communication.')
ON CONFLICT (name) DO NOTHING;

-- 4. Links.
CREATE TEMP TABLE _g12_u1_links (concept_name text, subsection_title text) ON COMMIT DROP;

INSERT INTO _g12_u1_links (concept_name, subsection_title) VALUES
    ('Chemistry (related field)', 'Physics and other sciences'),
    ('Spectroscopy', 'Physics and other sciences'),
    ('Biophysics (related field)', 'Physics and other sciences'),
    ('Center of gravity', 'Physics and other sciences'),
    ('Astrophysics', 'Physics and other sciences'),
    ('Apparent brightness', 'Physics and other sciences'),
    ('Luminosity', 'Physics and other sciences'),
    ('Light year', 'Physics and other sciences'),
    ('Bohr atomic model', 'Physics and other sciences'),
    ('Photon', 'Physics and other sciences'),
    ('Atomic emission and absorption spectra', 'Physics and other sciences'),
    ('Geology (related field)', 'Physics and other sciences'),
    ('Engineering (related field)', 'Physics and engineering'),
    ('Civil engineering', 'Physics and engineering'),
    ('Mechanical engineering', 'Physics and engineering'),
    ('Electrical engineering', 'Physics and engineering'),
    ('Chemical engineering', 'Physics and engineering'),
    ('Medical Physics (related field)', 'Medical physics'),
    ('Medical imaging', 'Medical physics'),
    ('Magnetic Resonance Imaging (MRI)', 'Medical physics'),
    ('X-ray computed tomography (CT scan)', 'Medical physics'),
    ('X-rays', 'Medical physics'),
    ('Stethoscope', 'Medical physics'),
    ('Ultrasound', 'Medical physics'),
    ('Echogenicity (ultrasound imaging)', 'Medical physics'),
    ('Radiation therapy', 'Medical physics'),
    ('Radar (Radio Detection and Ranging)', 'Physics and defense technology'),
    ('Missile', 'Physics and defense technology'),
    ('Infrared night vision', 'Physics and defense technology'),
    ('Communication system', 'Physics in communication'),
    ('Optical fibre', 'Physics in communication'),
    ('Radio waves', 'Physics in communication'),
    ('Microwaves', 'Physics in communication'),
    ('Infrared waves', 'Physics in communication');

INSERT INTO concept_occurrences (canonical_concept_id, subsection_id)
SELECT cc.id, s.id
FROM _g12_u1_links l
JOIN canonical_concepts cc ON cc.name = l.concept_name
JOIN subsections s ON s.title = l.subsection_title
JOIN textbook_units tu ON tu.id = s.unit_id
JOIN subjects subj ON subj.id = tu.subject_id
JOIN grades g ON g.id = tu.grade_id
WHERE subj.name = 'Physics' AND g.number = 12 AND tu.unit_number = 1
ON CONFLICT (canonical_concept_id, subsection_id) DO NOTHING;

DO $$
DECLARE expected int; actual int;
BEGIN
    SELECT count(*) INTO expected FROM _g12_u1_links;
    SELECT count(*) INTO actual
    FROM _g12_u1_links l
    JOIN canonical_concepts cc ON cc.name = l.concept_name
    JOIN subsections s ON s.title = l.subsection_title
    JOIN textbook_units tu ON tu.id = s.unit_id
    JOIN subjects subj ON subj.id = tu.subject_id
    JOIN grades g ON g.id = tu.grade_id
    JOIN concept_occurrences co ON co.canonical_concept_id = cc.id AND co.subsection_id = s.id
    WHERE subj.name = 'Physics' AND g.number = 12 AND tu.unit_number = 1;
    IF actual <> expected THEN
        RAISE EXCEPTION 'G12 Unit 1 seed 067: expected % links, found %', expected, actual;
    END IF;
END $$;

COMMIT;
