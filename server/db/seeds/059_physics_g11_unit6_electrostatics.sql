-- Seed: Physics Grade 11, Unit 6 "Electrostatics and Electric Circuit" (Part 1: Sections 6.1-6.3, pp. 218-238).
-- Requires seed 045 (creates Physics/Grade 11).
-- Reuses existing canonical_concepts: 'Electric charge', 'Law of conservation of charge',
-- 'Quantization of charge', 'Coulomb''s law', 'Electrostatic constant (k)',
-- 'Permittivity of free space', 'Electric field', 'Electric field lines',
-- 'Electric field strength', 'Electric field due to a point charge',
-- 'Electric potential difference'.
-- Concepts are verbatim/near-verbatim textbook definitions.
-- Idempotent script. Follows the pattern of seeds 024/026/027/029.
-- Safety: aborts (and rolls back) if any link fails to resolve.

BEGIN;

-- 1. Unit 6 row.
INSERT INTO textbook_units (subject_id, grade_id, unit_number, title)
SELECT
    (SELECT id FROM subjects WHERE name = 'Physics'),
    (SELECT id FROM grades WHERE number = 11),
    6,
    'Electrostatics and Electric Circuit'
ON CONFLICT (subject_id, grade_id, unit_number) DO NOTHING;

UPDATE textbook_units
SET title = 'Electrostatics and Electric Circuit'
WHERE subject_id = (SELECT id FROM subjects WHERE name = 'Physics')
  AND grade_id = (SELECT id FROM grades WHERE number = 11)
  AND unit_number = 6;

-- 2. Subsections (all 6 exact headings without numbers; note textbook skips 6.5).
INSERT INTO subsections (unit_id, title, page_number, body_read)
SELECT
    (SELECT id FROM textbook_units
     WHERE subject_id = (SELECT id FROM subjects WHERE name = 'Physics')
       AND grade_id = (SELECT id FROM grades WHERE number = 11)
       AND unit_number = 6),
    v.title, v.page_number, true
FROM (VALUES
    ('Coulomb''s Law', 218),
    ('Electric Fields', 225),
    ('Electric Potential', 232),
    ('Electric Current, Resistance and ohm''s law', 240),
    ('Capacitors and Capacitance', 270),
    ('Electric Circuits in Our Surroundings', 280)
) AS v(title, page_number)
ON CONFLICT (unit_id, title) DO NOTHING;

-- 3. Canonical concepts (reused names are skipped via ON CONFLICT DO NOTHING).
INSERT INTO canonical_concepts (name, description)
VALUES
    ('Electric charge', 'A fundamental property of matter associated with electrons (negative) and protons (positive). Like charges repel and unlike charges attract.'),
    ('Law of conservation of charge', 'Electric charge cannot be created or destroyed; in any charging process, electrons gained by one object equal electrons lost by another.'),
    ('Quantization of charge', 'Electric charge always occurs as an integral multiple of the elementary charge e: q = +/- n*e (n = 1, 2, 3, ...).'),
    ('Elementary charge', 'The smallest unit of charge carried by one electron or proton: |e| = 1.6 x 10^-19 C (electron -1.6 x 10^-19 C, proton +1.6 x 10^-19 C).'),
    ('Coulomb''s law', 'Any two point charges exert an electrostatic force on each other directly proportional to the product of their charges and inversely proportional to the square of their separation: F = k |q1 q2| / r^2.'),
    ('Electrostatic constant (k)', 'The proportionality constant in Coulomb''s law: k = 1 / (4*pi*epsilon_0) = 9.0 x 10^9 N m^2 / C^2.'),
    ('Permittivity of free space', 'The physical constant epsilon_0 = 8.85 x 10^-12 C^2 / (N m^2) appearing in Coulomb''s law and parallel-plate capacitance.'),
    ('Superposition principle (electrostatic force)', 'When multiple charges act on a particle, the resultant electrostatic force is the vector sum of the individual forces: F_net = F_12 + F_13 + ... + F_1n.'),
    ('Electric field', 'A region in space where one electric charge experiences a force from another electric charge.'),
    ('Electric field lines', 'Lines of force drawn in the direction a positive charge would move. They never cross, begin on positive charges, end on negative charges, are perpendicular to charged surfaces, and are closer where the field is stronger.'),
    ('Electric field strength', 'The force acting per unit positive test charge: E = F / q. Vector quantity with SI unit N/C (= V/m).'),
    ('Electric field due to a point charge', 'Magnitude of the electric field created by source charge Q at distance r: E = kQ / r^2, independent of the test charge q.'),
    ('Electric flux', 'A measure of the number of electric field lines crossing a given surface area: phi = E . A = E A cos(theta). Scalar quantity with SI unit N m^2 / C.'),
    ('Electric potential energy', 'The work done by an external agent in bringing a test charge q from infinity to distance r from source charge Q: U = k Q q / r.'),
    ('Electric potential', 'Work done per unit positive charge in carrying a test charge from infinity to a point in an electric field: V = W/q = U/q = kQ/r. Scalar quantity with SI unit volt (V).'),
    ('Volt (unit)', 'SI unit of electric potential and potential difference, named after Alessandro Volta: 1 V = 1 J/C.'),
    ('Electric potential difference', 'The work required to move a unit positive test charge between two points in an electric field: delta V = W / q. In a uniform field, delta V = E * d.'),
    ('Equipotential surface (line)', 'Lines or surfaces connecting points of the same electric potential. They never intersect, are always perpendicular to electric field lines, and require zero work to move a charge along them.')
ON CONFLICT (name) DO NOTHING;

-- 4. Links.
CREATE TEMP TABLE _g11_u6a_links (concept_name text, subsection_title text) ON COMMIT DROP;

INSERT INTO _g11_u6a_links (concept_name, subsection_title) VALUES
    ('Electric charge', 'Coulomb''s Law'),
    ('Law of conservation of charge', 'Coulomb''s Law'),
    ('Quantization of charge', 'Coulomb''s Law'),
    ('Elementary charge', 'Coulomb''s Law'),
    ('Coulomb''s law', 'Coulomb''s Law'),
    ('Electrostatic constant (k)', 'Coulomb''s Law'),
    ('Permittivity of free space', 'Coulomb''s Law'),
    ('Superposition principle (electrostatic force)', 'Coulomb''s Law'),
    ('Electric field', 'Electric Fields'),
    ('Electric field lines', 'Electric Fields'),
    ('Electric field strength', 'Electric Fields'),
    ('Electric field due to a point charge', 'Electric Fields'),
    ('Electric flux', 'Electric Fields'),
    ('Electric potential energy', 'Electric Potential'),
    ('Electric potential', 'Electric Potential'),
    ('Volt (unit)', 'Electric Potential'),
    ('Electric potential difference', 'Electric Potential'),
    ('Equipotential surface (line)', 'Electric Potential');

INSERT INTO concept_occurrences (canonical_concept_id, subsection_id)
SELECT cc.id, s.id
FROM _g11_u6a_links l
JOIN canonical_concepts cc ON cc.name = l.concept_name
JOIN subsections s ON s.title = l.subsection_title
JOIN textbook_units tu ON tu.id = s.unit_id
JOIN subjects subj ON subj.id = tu.subject_id
JOIN grades g ON g.id = tu.grade_id
WHERE subj.name = 'Physics' AND g.number = 11 AND tu.unit_number = 6
ON CONFLICT (canonical_concept_id, subsection_id) DO NOTHING;

DO $$
DECLARE expected int; actual int;
BEGIN
    SELECT count(*) INTO expected FROM _g11_u6a_links;
    SELECT count(*) INTO actual
    FROM _g11_u6a_links l
    JOIN canonical_concepts cc ON cc.name = l.concept_name
    JOIN subsections s ON s.title = l.subsection_title
    JOIN textbook_units tu ON tu.id = s.unit_id
    JOIN subjects subj ON subj.id = tu.subject_id
    JOIN grades g ON g.id = tu.grade_id
    JOIN concept_occurrences co ON co.canonical_concept_id = cc.id AND co.subsection_id = s.id
    WHERE subj.name = 'Physics' AND g.number = 11 AND tu.unit_number = 6;
    IF actual <> expected THEN
        RAISE EXCEPTION 'G11 Unit 6 seed 059: expected % links, found % (check subsection titles / concept names)', expected, actual;
    END IF;
END $$;

COMMIT;
