-- Seed: Physics Grade 11, Unit 1 "Physics and Human Society"
-- Sections 1.1-1.5 (pages 1-16).
-- Reuses existing canonical_concepts: 'Physics (definition)', 'Astrophysics',
-- 'Medical Physics (related field)', 'Engineering (related field)',
-- 'Geophysics (related field)'.
-- Inserts Grade 11 into grades (idempotent).
-- Concepts are verbatim/near-verbatim textbook definitions.
-- Idempotent script. Follows the pattern of seeds 024/026/027/029.
-- Safety: aborts (and rolls back) if any link fails to resolve.

BEGIN;

-- 1. Grade 11 and Unit 1 rows.
INSERT INTO grades (number)
VALUES (11)
ON CONFLICT (number) DO NOTHING;

INSERT INTO textbook_units (subject_id, grade_id, unit_number, title)
SELECT
    (SELECT id FROM subjects WHERE name = 'Physics'),
    (SELECT id FROM grades WHERE number = 11),
    1,
    'Physics and Human Society'
ON CONFLICT (subject_id, grade_id, unit_number) DO NOTHING;

UPDATE textbook_units
SET title = 'Physics and Human Society'
WHERE subject_id = (SELECT id FROM subjects WHERE name = 'Physics')
  AND grade_id = (SELECT id FROM grades WHERE number = 11)
  AND unit_number = 1;

-- 2. Subsections (exact TOC / section headings without numbers, first printed page).
INSERT INTO subsections (unit_id, title, page_number, body_read)
SELECT
    (SELECT id FROM textbook_units
     WHERE subject_id = (SELECT id FROM subjects WHERE name = 'Physics')
       AND grade_id = (SELECT id FROM grades WHERE number = 11)
       AND unit_number = 1),
    v.title, v.page_number, true
FROM (VALUES
    ('Importance of Physics to Society', 1),
    ('Physics Communities and Their Roles', 3),
    ('Making of Physics Knowledge', 5),
    ('The Mission of Physics and Career Awareness', 7),
    ('Current Status of Physics', 10)
) AS v(title, page_number)
ON CONFLICT (unit_id, title) DO NOTHING;

-- 3. Canonical concepts (reused names are skipped via ON CONFLICT DO NOTHING).
INSERT INTO canonical_concepts (name, description)
VALUES
    ('Physics (definition)', 'A science that generates fundamental knowledge needed for future technological advances, contributing to technological infrastructure, other sciences, medicine, transport, and daily life.'),
    ('Physics communities', 'An organized group of persons associated together for scientific purposes, established at national, continental, and worldwide levels based on their aims.'),
    ('Ethiopian Physical Society (EPS)', 'A community established by Ethiopian physics professionals to enhance physics research and education, promote conferences and curriculum participation, popularize physics, and disseminate scientific information.'),
    ('Ethiopian Physics Society in North America (EPSNA)', 'A society established to promote physics education and research among Ethiopians in Ethiopia and North America by donating educational materials, field equipment, computing facilities, and providing scholarships.'),
    ('African Association of Physics Students (aaps)', 'A student-run educational association comprising students and recent graduates interested in physics, encouraging scientific and professional work in African and international contexts.'),
    ('A posteriori knowledge (experiential knowledge)', 'Knowledge acquired through experience—seeing, hearing, or feeling something. Four main types are sensory perception, introspection, memory, and testimony.'),
    ('A priori knowledge (non-experiential knowledge)', 'Knowledge that does not come from experience, intuitively supplied from reason itself through rational insight, such as logical and mathematical truths (for example, 2 + 2 = 4).'),
    ('Sensory perception', 'The dominant source of experiential knowledge, gathered by seeing, touching, hearing, and other senses.'),
    ('Introspection', 'An experiential source of knowledge that allows inspection of internal feelings and thoughts, allowing a person to describe subjective states such as pain.'),
    ('Memory (knowledge source)', 'A recording-like experiential source of knowledge that captures events one experiences more or less in the order that they occur.'),
    ('Testimony (knowledge source)', 'An experiential source of knowledge obtained from written or oral sources; written testimonies are usually more reliable, depending on the integrity of the author, publisher, and fact-gathering methods.'),
    ('Scientific method', 'An ordered series of steps to acquire knowledge based on experimental evidence: observation, question, research, hypothesis, experiment, analysis, and conclusion.'),
    ('Astrophysics', 'A field of physics and career specialization studying the universe, collecting data from satellites and spacecraft, and operating radio and optical telescopes.'),
    ('Medical Physics (related field)', 'A healthcare career field overlapping significantly with biomedical engineering, involving creating, reviewing, and maintaining medical technologies in radiology, radiation oncology, and nuclear medicine.'),
    ('Engineering (related field)', 'A career sector where physics graduates improve and develop products and manufacturing processes across medicine, energy, transport, defense, space exploration, and telecommunications.'),
    ('Geophysics (related field)', 'An environmental career field concerned with understanding how the Earth functions and predicting natural disasters.'),
    ('Mission of physics', 'To advance science, engineering, and innovation throughout the world for the benefit of all and serving society.'),
    ('Exoplanet', 'An extrasolar planet located outside our solar system. Michel Mayor and Didier Queloz won the 2019 Nobel Prize in Physics for discovering exoplanets.'),
    ('Black hole', 'A region of space-time whose gravity is so strong that nothing can escape, not even light (electromagnetic wave). Roger Penrose, Reinhard Genzel, and Andrea M. Ghez won the 2020 Nobel Prize in Physics for black hole research.'),
    ('Quantum cryptography', 'An application of quantum physics that enhances the security of secret information exchange and encryption.'),
    ('Higgs boson', 'A basic subatomic particle (like photons, protons, and electrons) discovered by CERN scientists on July 4, 2012 after a 60-year experimental search.'),
    ('Gravitational wave', 'A wave predicted by Albert Einstein''s theory of gravity (1916) that travels at the speed of light (3.00 x 10^8 m/s); first detected in 2016 by LIGO using a laser interferometer.'),
    ('Global warming', 'An increase in Earth''s temperature and its impact on Earth''s climate. Syukuro Manabe and Klaus Hasselmann won the 2021 Nobel Prize in Physics for modeling Earth''s climate and reliably predicting global warming.'),
    ('Climate', 'Long-term weather variability averaged over many years and decades (typically 30 years according to the WMO), involving variables such as temperature, humidity, atmospheric pressure, and wind.'),
    ('James Webb Space Telescope (JWST)', 'An infrared telescope located 1,500,000 km beyond Earth''s orbit around the Sun, operating at -223 degrees C to detect galaxies, star formation, exoplanet atmospheres, and solar system objects.'),
    ('Planetarium', 'A dome-shaped theater inside the Ethiopian Science and Art Museum where visitors can view simulations from the solar system to stars and galaxies.')
ON CONFLICT (name) DO NOTHING;

-- 4. Links.
CREATE TEMP TABLE _g11_u1_links (concept_name text, subsection_title text) ON COMMIT DROP;

INSERT INTO _g11_u1_links (concept_name, subsection_title) VALUES
    ('Physics (definition)', 'Importance of Physics to Society'),
    ('Physics communities', 'Physics Communities and Their Roles'),
    ('Ethiopian Physical Society (EPS)', 'Physics Communities and Their Roles'),
    ('Ethiopian Physics Society in North America (EPSNA)', 'Physics Communities and Their Roles'),
    ('African Association of Physics Students (aaps)', 'Physics Communities and Their Roles'),
    ('A posteriori knowledge (experiential knowledge)', 'Making of Physics Knowledge'),
    ('A priori knowledge (non-experiential knowledge)', 'Making of Physics Knowledge'),
    ('Sensory perception', 'Making of Physics Knowledge'),
    ('Introspection', 'Making of Physics Knowledge'),
    ('Memory (knowledge source)', 'Making of Physics Knowledge'),
    ('Testimony (knowledge source)', 'Making of Physics Knowledge'),
    ('Scientific method', 'Making of Physics Knowledge'),
    ('Astrophysics', 'The Mission of Physics and Career Awareness'),
    ('Medical Physics (related field)', 'The Mission of Physics and Career Awareness'),
    ('Engineering (related field)', 'The Mission of Physics and Career Awareness'),
    ('Geophysics (related field)', 'The Mission of Physics and Career Awareness'),
    ('Mission of physics', 'The Mission of Physics and Career Awareness'),
    ('Exoplanet', 'Current Status of Physics'),
    ('Black hole', 'Current Status of Physics'),
    ('Quantum cryptography', 'Current Status of Physics'),
    ('Higgs boson', 'Current Status of Physics'),
    ('Gravitational wave', 'Current Status of Physics'),
    ('Global warming', 'Current Status of Physics'),
    ('Climate', 'Current Status of Physics'),
    ('James Webb Space Telescope (JWST)', 'Current Status of Physics'),
    ('Planetarium', 'Current Status of Physics');

INSERT INTO concept_occurrences (canonical_concept_id, subsection_id)
SELECT cc.id, s.id
FROM _g11_u1_links l
JOIN canonical_concepts cc ON cc.name = l.concept_name
JOIN subsections s ON s.title = l.subsection_title
JOIN textbook_units tu ON tu.id = s.unit_id
JOIN subjects subj ON subj.id = tu.subject_id
JOIN grades g ON g.id = tu.grade_id
WHERE subj.name = 'Physics' AND g.number = 11 AND tu.unit_number = 1
ON CONFLICT (canonical_concept_id, subsection_id) DO NOTHING;

DO $$
DECLARE expected int; actual int;
BEGIN
    SELECT count(*) INTO expected FROM _g11_u1_links;
    SELECT count(*) INTO actual
    FROM _g11_u1_links l
    JOIN canonical_concepts cc ON cc.name = l.concept_name
    JOIN subsections s ON s.title = l.subsection_title
    JOIN textbook_units tu ON tu.id = s.unit_id
    JOIN subjects subj ON subj.id = tu.subject_id
    JOIN grades g ON g.id = tu.grade_id
    JOIN concept_occurrences co ON co.canonical_concept_id = cc.id AND co.subsection_id = s.id
    WHERE subj.name = 'Physics' AND g.number = 11 AND tu.unit_number = 1;
    IF actual <> expected THEN
        RAISE EXCEPTION 'G11 Unit 1 seed 045: expected % links, found % (check subsection titles / concept names)', expected, actual;
    END IF;
END $$;

COMMIT;
