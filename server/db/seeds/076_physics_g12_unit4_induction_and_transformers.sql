-- Seed: Physics Grade 12, Unit 4 "Electromagnetism" (Part 2)
-- Sections 4.4-4.7 (pages 126-141).
-- Requires seed 075 applied (creates Unit 4 and subsections).
-- No people as concepts.

BEGIN;

INSERT INTO canonical_concepts (name, description)
VALUES
    ('Electromagnetic induction', 'Phenomenon in which relative motion between a conductor and a magnetic field, or a changing magnetic flux through a coil, produces an electromotive force (emf) and, in a closed circuit, an induced current.'),
    ('Induced emf', 'Electromotive force (voltage) generated across a conductor or coil by a changing magnetic flux.'),
    ('Induced current', 'Electric current driven around a closed conducting circuit by an induced emf.'),
    ('Magnetic flux', 'Measure of the total magnetic field passing through a given surface area A: Phi_B = B dot A = B A cos(theta), where theta is the angle between B and the area normal.'),
    ('Weber (unit)', 'The SI unit of magnetic flux, symbol Wb (1 Wb = 1 T*m^2).'),
    ('Faraday''s law of electromagnetic induction', 'The magnitude of the induced emf in a closed coil of N turns equals N times the rate of change of magnetic flux through the coil: emf = -N Delta Phi_B / Delta t.'),
    ('Lenz''s law', 'The direction of an induced current is such that it opposes the change in magnetic flux that caused it, reflecting conservation of energy.'),
    ('Alternating current (AC)', 'Electric current whose magnitude and direction vary periodically at a certain frequency, as supplied by power grids and household outlets.'),
    ('Transformer', 'Electrical device transferring AC electrical energy between electrically isolated primary and secondary coils wound on a common core via electromagnetic induction, changing voltage without altering frequency.'),
    ('Step-up transformer', 'A transformer with more secondary turns than primary turns (N_s > N_p) that increases AC voltage from low primary voltage to high secondary voltage.'),
    ('Step-down transformer', 'A transformer with fewer secondary turns than primary turns (N_s < N_p) that decreases AC voltage from high primary voltage to low secondary voltage.'),
    ('Turns ratio', 'Ratio of primary coil turns to secondary coil turns in a transformer, relating coil voltages: N_p / N_s = V_p / V_s.'),
    ('Magnetic relay', 'Electromagnetic switch (such as a reed relay) in which current in a coil generates a magnetic field that closes or opens metallic switch contacts.'),
    ('Electric bell', 'Device using an electromagnet and a spring-mounted hammer with a make-and-break contact screw that repeatedly strikes a bell while powered.'),
    ('DC electric motor', 'Device converting DC electrical energy into rotational mechanical energy via a current-carrying coil, commutator, brushes, and permanent magnets.'),
    ('AC generator', 'Device converting mechanical energy into alternating emf using a coil rotating in a magnetic field according to Faraday''s law.')
ON CONFLICT (name) DO NOTHING;

CREATE TEMP TABLE _g12_u4b_links (concept_name text, subsection_title text) ON COMMIT DROP;

INSERT INTO _g12_u4b_links (concept_name, subsection_title) VALUES
    ('Electromagnetic induction', 'Electromagnetic Induction'),
    ('Induced emf', 'Electromagnetic Induction'),
    ('Induced current', 'Electromagnetic Induction'),
    ('Magnetic flux', 'Electromagnetic Induction'),
    ('Weber (unit)', 'Electromagnetic Induction'),
    ('Faraday''s law of electromagnetic induction', 'Faraday''s Law of electromagnetic Induction'),
    ('Lenz''s law', 'Faraday''s Law of electromagnetic Induction'),
    ('Alternating current (AC)', 'Transformers'),
    ('Transformer', 'Transformers'),
    ('Step-up transformer', 'Transformers'),
    ('Step-down transformer', 'Transformers'),
    ('Turns ratio', 'Transformers'),
    ('Magnetic relay', 'Application and safety'),
    ('Electric bell', 'Application and safety'),
    ('DC electric motor', 'Application and safety'),
    ('AC generator', 'Application and safety');

INSERT INTO concept_occurrences (canonical_concept_id, subsection_id)
SELECT cc.id, s.id
FROM _g12_u4b_links l
JOIN canonical_concepts cc ON cc.name = l.concept_name
JOIN subsections s ON s.title = l.subsection_title
JOIN textbook_units tu ON tu.id = s.unit_id
JOIN subjects subj ON subj.id = tu.subject_id
JOIN grades g ON g.id = tu.grade_id
WHERE subj.name = 'Physics' AND g.number = 12 AND tu.unit_number = 4
ON CONFLICT (canonical_concept_id, subsection_id) DO NOTHING;

DO $$
DECLARE expected int; actual int;
BEGIN
    SELECT count(*) INTO expected FROM _g12_u4b_links;
    SELECT count(*) INTO actual
    FROM _g12_u4b_links l
    JOIN canonical_concepts cc ON cc.name = l.concept_name
    JOIN subsections s ON s.title = l.subsection_title
    JOIN textbook_units tu ON tu.id = s.unit_id
    JOIN subjects subj ON subj.id = tu.subject_id
    JOIN grades g ON g.id = tu.grade_id
    JOIN concept_occurrences co ON co.canonical_concept_id = cc.id AND co.subsection_id = s.id
    WHERE subj.name = 'Physics' AND g.number = 12 AND tu.unit_number = 4;
    IF actual <> expected THEN
        RAISE EXCEPTION 'G12 Unit 4 seed 076: expected % links, found %', expected, actual;
    END IF;
END $$;

COMMIT;
