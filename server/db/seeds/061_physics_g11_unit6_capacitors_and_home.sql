-- Seed: Physics Grade 11, Unit 6 "Electrostatics and Electric Circuit" (Part 3: Sections 6.6-6.7, pp. 270-282).
-- Requires seed 059 (creates Unit 6 and subsections).
-- Concepts are verbatim/near-verbatim textbook definitions.
-- Idempotent script. Follows the pattern of seeds 024/026/027/029.
-- Safety: aborts (and rolls back) if any link fails to resolve.

BEGIN;

-- 1. Canonical concepts.
INSERT INTO canonical_concepts (name, description)
VALUES
    ('Capacitor', 'A combination of two conductors placed close to each other without touching, used to store electric charge and electrostatic energy.'),
    ('Capacitance', 'The ratio of stored charge to potential difference across a capacitor: C = Q / V, independent of Q and V and determined by geometry and dielectric material.'),
    ('Farad (unit)', 'The SI unit of capacitance: 1 farad (F) = 1 coulomb per volt (1 C/V).'),
    ('Parallel-plate capacitor', 'Two large parallel conducting plates of area A separated by distance d; capacitance C = epsilon_0 A / d in vacuum, or C = k epsilon_0 A / d with dielectric constant k.'),
    ('Dielectric', 'An insulating/nonconducting material (glass, paraffin, wood, plastic) inserted between capacitor plates to increase capacitance.'),
    ('Polarization (dielectric)', 'The slight displacement of positive and negative charges within a dielectric placed in an electric field, reducing the internal electric field and potential difference.'),
    ('Dielectric constant', 'Also called relative permittivity: dimensionless ratio of capacitance with a dielectric to capacitance in vacuum (k = C / C0 >= 1).'),
    ('Dielectric strength', 'The maximum electric field (E_b) an insulating material can withstand without undergoing electrical breakdown and becoming conductive.'),
    ('Capacitors in parallel', 'Capacitors connected across the same potential difference V; charges add and equivalent capacitance is C_eq = C1 + C2 + C3 + ...'),
    ('Capacitors in series', 'Capacitors connected end-to-end carrying the same charge Q; voltages add and 1/C_eq = 1/C1 + 1/C2 + 1/C3 + ...'),
    ('Heating element', 'A component inside household heating appliances (kettle, iron, stove, hair dryer) that converts electrical energy into heat energy.'),
    ('Resistor color code', 'ISO standard colored bands on a resistor encoding its numerical resistance value (digits, power-of-10 multiplier) and tolerance percentage.')
ON CONFLICT (name) DO NOTHING;

-- 2. Links.
CREATE TEMP TABLE _g11_u6c_links (concept_name text, subsection_title text) ON COMMIT DROP;

INSERT INTO _g11_u6c_links (concept_name, subsection_title) VALUES
    ('Capacitor', 'Capacitors and Capacitance'),
    ('Capacitance', 'Capacitors and Capacitance'),
    ('Farad (unit)', 'Capacitors and Capacitance'),
    ('Parallel-plate capacitor', 'Capacitors and Capacitance'),
    ('Dielectric', 'Capacitors and Capacitance'),
    ('Polarization (dielectric)', 'Capacitors and Capacitance'),
    ('Dielectric constant', 'Capacitors and Capacitance'),
    ('Dielectric strength', 'Capacitors and Capacitance'),
    ('Capacitors in parallel', 'Capacitors and Capacitance'),
    ('Capacitors in series', 'Capacitors and Capacitance'),
    ('Heating element', 'Electric Circuits in Our Surroundings'),
    ('Resistor color code', 'Electric Circuits in Our Surroundings');

INSERT INTO concept_occurrences (canonical_concept_id, subsection_id)
SELECT cc.id, s.id
FROM _g11_u6c_links l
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
    SELECT count(*) INTO expected FROM _g11_u6c_links;
    SELECT count(*) INTO actual
    FROM _g11_u6c_links l
    JOIN canonical_concepts cc ON cc.name = l.concept_name
    JOIN subsections s ON s.title = l.subsection_title
    JOIN textbook_units tu ON tu.id = s.unit_id
    JOIN subjects subj ON subj.id = tu.subject_id
    JOIN grades g ON g.id = tu.grade_id
    JOIN concept_occurrences co ON co.canonical_concept_id = cc.id AND co.subsection_id = s.id
    WHERE subj.name = 'Physics' AND g.number = 11 AND tu.unit_number = 6;
    IF actual <> expected THEN
        RAISE EXCEPTION 'G11 Unit 6 seed 061: expected % links, found % (apply seed 059 first)', expected, actual;
    END IF;
END $$;

COMMIT;
