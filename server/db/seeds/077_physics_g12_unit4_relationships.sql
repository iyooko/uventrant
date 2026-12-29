-- Seed: prerequisite graph edges for Physics Grade 12, Unit 4 "Electromagnetism".
-- Convention: from_concept = prerequisite, to_concept = dependent concept.
-- Requires seeds 075 and 076 applied. No people as concepts or prerequisites.
-- Avoids duplicating existing G10 U5 edges (check docs/audit-graph.md / db_snapshot).

BEGIN;

CREATE TEMP TABLE _g12_u4_rel (prereq text, dependent text, rtype text, tier text, notes text) ON COMMIT DROP;

INSERT INTO _g12_u4_rel (prereq, dependent, rtype, tier, notes) VALUES
    -- Sections 4.1-4.3 (only edges NOT already in G10 U5)
    ('Magnetic field', 'Tesla (unit)', 'prerequisite', 'SOURCE_EXPLICIT', 'p.119, p.123, SI unit of magnetic field strength'),
    ('Magnetic field', 'Ampere''s law', 'prerequisite', 'SOURCE_EXPLICIT', 'p.122, relates magnetic field to electric current'),
    ('Permeability of free space', 'Ampere''s law', 'prerequisite', 'SOURCE_EXPLICIT', 'p.122, proportionality constant mu_0 in Ampere''s law'),
    ('Ampere''s law', 'Magnetic field of a straight current-carrying wire', 'prerequisite', 'SOURCE_SUPPORTED', 'p.122-123, eq 4.1, B = mu_0 I / (2 pi r)'),
    -- Section 4.4: Electromagnetic Induction
    ('Magnetic field', 'Magnetic flux', 'prerequisite', 'SOURCE_EXPLICIT', 'p.128, eq 4.2, Phi_B = B A cos(theta)'),
    ('Magnetic field lines', 'Magnetic flux', 'prerequisite', 'SOURCE_EXPLICIT', 'p.128, flux measures total magnetic field lines passing through area A'),
    ('Magnetic flux', 'Weber (unit)', 'prerequisite', 'SOURCE_EXPLICIT', 'p.128, SI unit of magnetic flux'),
    ('Magnetic field', 'Electromagnetic induction', 'prerequisite', 'SOURCE_EXPLICIT', 'p.126, changing magnetic field induces emf'),
    ('Electromagnetic induction', 'Induced emf', 'prerequisite', 'SOURCE_EXPLICIT', 'p.126, changing magnetic field produces emf'),
    ('Induced emf', 'Induced current', 'prerequisite', 'SOURCE_EXPLICIT', 'p.126, induced emf drives induced current in a closed circuit'),
    -- Section 4.5: Faraday's Law & Lenz's Law
    ('Magnetic flux', 'Faraday''s law of electromagnetic induction', 'prerequisite', 'SOURCE_EXPLICIT', 'p.129, eq 4.3-4.4, emf = -N Delta Phi_B / Delta t'),
    ('Induced emf', 'Faraday''s law of electromagnetic induction', 'prerequisite', 'SOURCE_EXPLICIT', 'p.129, quantifies magnitude of induced emf'),
    ('Faraday''s law of electromagnetic induction', 'Lenz''s law', 'prerequisite', 'SOURCE_EXPLICIT', 'p.129, negative sign represents Lenz''s law'),
    ('Induced current', 'Lenz''s law', 'prerequisite', 'SOURCE_EXPLICIT', 'p.129-130, determines direction of induced current'),
    -- Section 4.6: Transformers
    ('Electromagnetic induction', 'Transformer', 'prerequisite', 'SOURCE_EXPLICIT', 'p.131, operating principle of a transformer'),
    ('Alternating current (AC)', 'Transformer', 'prerequisite', 'SOURCE_EXPLICIT', 'p.131, varying primary AC produces changing linking magnetic flux'),
    ('Magnetic flux', 'Transformer', 'prerequisite', 'SOURCE_EXPLICIT', 'p.131, varying flux links primary and secondary coils'),
    ('Transformer', 'Step-up transformer', 'prerequisite', 'SOURCE_EXPLICIT', 'p.131-132, type of transformer increasing voltage'),
    ('Transformer', 'Step-down transformer', 'prerequisite', 'SOURCE_EXPLICIT', 'p.131-132, type of transformer decreasing voltage'),
    ('Transformer', 'Turns ratio', 'prerequisite', 'SOURCE_EXPLICIT', 'p.132, eq 4.5, N_p / N_s = V_p / V_s'),
    ('Turns ratio', 'Step-up transformer', 'prerequisite', 'SOURCE_SUPPORTED', 'p.132, N_s > N_p gives V_s > V_p'),
    ('Turns ratio', 'Step-down transformer', 'prerequisite', 'SOURCE_SUPPORTED', 'p.132, N_s < N_p gives V_s < V_p'),
    -- Section 4.7: Applications
    ('Electromagnet', 'Magnetic relay', 'prerequisite', 'SOURCE_EXPLICIT', 'p.135, coil magnetizes metal blades to close circuit gap'),
    ('Electromagnet', 'Electric bell', 'prerequisite', 'SOURCE_EXPLICIT', 'p.135-136, electromagnet pulls hammer repeatedly'),
    ('Electromagnet', 'DC electric motor', 'prerequisite', 'SOURCE_EXPLICIT', 'p.136, current loop acts as electromagnet inside permanent magnet'),
    ('Permanent magnet', 'DC electric motor', 'prerequisite', 'SOURCE_EXPLICIT', 'p.136-137, permanent magnet supplies stationary field'),
    ('Faraday''s law of electromagnetic induction', 'AC generator', 'prerequisite', 'SOURCE_EXPLICIT', 'p.137, coil rotating in magnetic field induces alternating emf'),
    ('Alternating current (AC)', 'AC generator', 'prerequisite', 'SOURCE_SUPPORTED', 'p.137, generator produces alternating emf');

INSERT INTO concept_relationships (from_concept_id, to_concept_id, relationship_type, evidence_tier, notes)
SELECT f.id, t.id, r.rtype::relationship_type, r.tier::evidence_tier, r.notes
FROM _g12_u4_rel r
JOIN canonical_concepts f ON f.name = r.prereq
JOIN canonical_concepts t ON t.name = r.dependent
ON CONFLICT (from_concept_id, to_concept_id, relationship_type) DO NOTHING;

DO $$
DECLARE expected int; actual int;
BEGIN
    SELECT count(*) INTO expected FROM _g12_u4_rel;
    SELECT count(*) INTO actual
    FROM _g12_u4_rel r
    JOIN canonical_concepts f ON f.name = r.prereq
    JOIN canonical_concepts t ON t.name = r.dependent
    JOIN concept_relationships cr ON cr.from_concept_id = f.id
        AND cr.to_concept_id = t.id
        AND cr.relationship_type = r.rtype::relationship_type;
    IF actual <> expected THEN
        RAISE EXCEPTION 'G12 Unit 4 seed 077: expected % edges, found % (apply seeds 075-076 first)', expected, actual;
    END IF;
END $$;

COMMIT;
