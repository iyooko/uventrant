-- Seed: Physics Grade 10, Unit 4 "Static and Current Electricity" (part 1: electrostatics)
-- Sections 4.1-4.6 (pages 91-107).
-- Concepts are verbatim/near-verbatim textbook definitions.
-- Idempotent script. Follows the pattern of seeds 024/026/027.
-- Safety: aborts (and rolls back) if any link fails to resolve.

BEGIN;

-- 1. Unit 4 row.
INSERT INTO textbook_units (subject_id, grade_id, unit_number, title)
SELECT
    (SELECT id FROM subjects WHERE name = 'Physics'),
    (SELECT id FROM grades WHERE number = 10),
    4,
    'Static and Current Electricity'
ON CONFLICT (subject_id, grade_id, unit_number) DO NOTHING;

UPDATE textbook_units
SET title = 'Static and Current Electricity'
WHERE subject_id = (SELECT id FROM subjects WHERE name = 'Physics')
  AND grade_id = (SELECT id FROM grades WHERE number = 10)
  AND unit_number = 4;

-- 2. Subsections for 4.1-4.6 (exact headings without numbers, first printed page).
INSERT INTO subsections (unit_id, title, page_number, body_read)
SELECT
    (SELECT id FROM textbook_units
     WHERE subject_id = (SELECT id FROM subjects WHERE name = 'Physics')
       AND grade_id = (SELECT id FROM grades WHERE number = 10)
       AND unit_number = 4),
    v.title, v.page_number, true
FROM (VALUES
    ('Charges in Nature', 92),
    ('Methods of Charging a Body', 94),
    ('The electroscope', 97),
    ('Electrical Discharge', 99),
    ('Coulomb''s law of electrostatics', 102),
    ('The electric field', 104)
) AS v(title, page_number)
ON CONFLICT (unit_id, title) DO NOTHING;

-- 3. Canonical concepts.
INSERT INTO canonical_concepts (name, description)
VALUES
    ('Electricity', 'Physical phenomenon associated with the presence and flow of electric charge.'),
    ('Electric charge', 'Fundamental property of matter existing in two types: positive (protons) and negative (electrons). Neutral objects contain equal numbers of positive and negative charges. SI unit: Coulomb (C); 1 C = charge of 6.25 x 10^18 electrons; elementary charge e = 1.6 x 10^-19 C.'),
    ('Law of conservation of charge', 'During electrification, electric charges are neither created nor destroyed, but are transferred from one material to another. The total electric charge in an isolated system never changes.'),
    ('Quantization of charge', 'Electric charge occurs only in discrete amounts as integral multiples of the elementary charge e (magnitude of charge of an electron or proton): q = ne, where n is a positive or negative integer.'),
    ('Charging', 'The process of electrifying bodies by removing or adding electric charges (electrons).'),
    ('Charging by rubbing', 'Occurs when two different neutral materials are rubbed together and electric charges are transferred from one object to the other, leaving the two bodies with opposite signs of charge.'),
    ('Charging by conduction', 'Also called charging by contact: occurs when a charged object makes contact with a neutral object, transferring electrons so both bodies end up with the same sign of charge (weaker than the original).'),
    ('Charging by induction', 'A process where a charged object is held near (without touching) an uncharged conductive material that is grounded, causing the uncharged conductor to develop a net charge of the opposite polarity after removing the ground and then the charged object.'),
    ('Electroscope', 'A sensitive instrument (such as a gold-leaf electroscope) used to detect the presence and type of electric charge, measure the quantity of charge, and identify whether an object is a conductor or insulator by the collapsing or diverging of its leaves.'),
    ('Discharging', 'The process of removing excess electric charges from a charged body (for example, by touching it with a conductor), making the body neutral.'),
    ('Electrical discharge', 'The very rapid transfer of trapped electric charges when they are given a path to escape; sparks are an example.'),
    ('Lightning', 'A very large atmospheric electrical discharge caused by induction between charged regions in a thunderstorm cloud and the Earth (or between cloud regions). Rapid heating and expansion of the air causes thunder.'),
    ('Grounding', 'The process of providing a conducting pathway (such as a wire or pipe) to drain excess electric charge harmlessly into the Earth''s surface.'),
    ('Lightning rod', 'Also called lightning conductor: a metal rod fitted to the top of a building and connected by metal cables to the ground to safely conduct lightning charge into the Earth.'),
    ('Coulomb''s law', 'The electrostatic force between two point charges is directly proportional to the product of the magnitudes of the charges and inversely proportional to the square of the distance between them, directed along the line joining the charges: F = k |q1||q2| / r^2.'),
    ('Electrostatic constant (k)', 'The proportionality constant in Coulomb''s law: k = 1 / (4 pi epsilon_0), approximately 9 x 10^9 N m^2 / C^2.'),
    ('Permittivity of free space', 'The constant epsilon_0 = 8.85 x 10^-12 C^2 / (N m^2) appearing in the electrostatic constant k = 1 / (4 pi epsilon_0).'),
    ('Electric field', 'A region in space around a charge or arrangement of charges where another electric charge experiences an electric force.'),
    ('Test charge', 'A positive electric charge so small that it does not significantly disturb the charges that create the electric field it is used to detect.'),
    ('Electric field lines', 'Lines introduced by Michael Faraday to visualize electric fields. They originate on positive charges, terminate on negative charges, are perpendicular to the charge surface, never intersect, and their number is proportional to the magnitude of the charge.'),
    ('Electric field strength', 'The force per unit charge exerted on a positive test charge at a point in space: E = F / q (vector, direction of force on a positive charge). SI unit: N/C.'),
    ('Electric field due to a point charge', 'At distance r from a point charge q, E = k q / r^2, directed radially outward from a positive charge and radially inward toward a negative charge.')
ON CONFLICT (name) DO NOTHING;

-- 4. Links.
CREATE TEMP TABLE _g10_u4a_links (concept_name text, subsection_title text) ON COMMIT DROP;

INSERT INTO _g10_u4a_links (concept_name, subsection_title) VALUES
    ('Electricity', 'Charges in Nature'),
    ('Electric charge', 'Charges in Nature'),
    ('Law of conservation of charge', 'Charges in Nature'),
    ('Quantization of charge', 'Charges in Nature'),
    ('Charging', 'Methods of Charging a Body'),
    ('Charging by rubbing', 'Methods of Charging a Body'),
    ('Charging by conduction', 'Methods of Charging a Body'),
    ('Charging by induction', 'Methods of Charging a Body'),
    ('Electroscope', 'The electroscope'),
    ('Discharging', 'Electrical Discharge'),
    ('Electrical discharge', 'Electrical Discharge'),
    ('Lightning', 'Electrical Discharge'),
    ('Grounding', 'Electrical Discharge'),
    ('Lightning rod', 'Electrical Discharge'),
    ('Coulomb''s law', 'Coulomb''s law of electrostatics'),
    ('Electrostatic constant (k)', 'Coulomb''s law of electrostatics'),
    ('Permittivity of free space', 'Coulomb''s law of electrostatics'),
    ('Electric field', 'The electric field'),
    ('Test charge', 'The electric field'),
    ('Electric field lines', 'The electric field'),
    ('Electric field strength', 'The electric field'),
    ('Electric field due to a point charge', 'The electric field');

INSERT INTO concept_occurrences (canonical_concept_id, subsection_id)
SELECT cc.id, s.id
FROM _g10_u4a_links l
JOIN canonical_concepts cc ON cc.name = l.concept_name
JOIN subsections s ON s.title = l.subsection_title
JOIN textbook_units tu ON tu.id = s.unit_id
JOIN subjects subj ON subj.id = tu.subject_id
JOIN grades g ON g.id = tu.grade_id
WHERE subj.name = 'Physics' AND g.number = 10 AND tu.unit_number = 4
ON CONFLICT (canonical_concept_id, subsection_id) DO NOTHING;

DO $$
DECLARE expected int; actual int;
BEGIN
    SELECT count(*) INTO expected FROM _g10_u4a_links;
    SELECT count(*) INTO actual
    FROM _g10_u4a_links l
    JOIN canonical_concepts cc ON cc.name = l.concept_name
    JOIN subsections s ON s.title = l.subsection_title
    JOIN textbook_units tu ON tu.id = s.unit_id
    JOIN subjects subj ON subj.id = tu.subject_id
    JOIN grades g ON g.id = tu.grade_id
    JOIN concept_occurrences co ON co.canonical_concept_id = cc.id AND co.subsection_id = s.id
    WHERE subj.name = 'Physics' AND g.number = 10 AND tu.unit_number = 4;
    IF actual <> expected THEN
        RAISE EXCEPTION 'G10 Unit 4 seed 035: expected % links, found % (check subsection titles / concept names)', expected, actual;
    END IF;
END $$;

COMMIT;
