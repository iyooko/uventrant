-- Seed: prerequisite graph edges for Physics Grade 10, Unit 5 "Magnetism".
-- Convention: from_concept = the prerequisite, to_concept = the dependent concept.
-- Requires seeds 035, 036 (for Electric current / Electric charge) and 038 applied.
-- Idempotent. Safety: aborts (and rolls back) if any edge fails to resolve.

BEGIN;

CREATE TEMP TABLE _g10_u5_rel (prereq text, dependent text, rtype text, tier text, notes text) ON COMMIT DROP;

INSERT INTO _g10_u5_rel (prereq, dependent, rtype, tier, notes) VALUES
    -- Section 5.1 (pp. 151-154)
    ('Magnet', 'Magnetism', 'prerequisite', 'SOURCE_EXPLICIT', 'p.151'),
    ('Magnet', 'Lodestone', 'prerequisite', 'SOURCE_SUPPORTED', 'p.151-152, naturally occurring magnet'),
    ('Magnet', 'Permanent magnet', 'prerequisite', 'SOURCE_EXPLICIT', 'p.152, category of magnet'),
    ('Magnet', 'Temporary magnet', 'prerequisite', 'SOURCE_EXPLICIT', 'p.153, category of magnet'),
    ('Magnet', 'Electromagnet', 'prerequisite', 'SOURCE_EXPLICIT', 'p.153, category of magnet'),
    ('Electric current', 'Electromagnet', 'prerequisite', 'SOURCE_EXPLICIT', 'p.153, coil conducts current to generate magnetic field'),
    ('Magnet', 'Magnetic poles', 'prerequisite', 'SOURCE_EXPLICIT', 'p.153-154'),
    -- Section 5.2 (pp. 155-158)
    ('Magnetic poles', 'Magnetic monopole', 'prerequisite', 'SOURCE_EXPLICIT', 'p.158, poles always come together'),
    ('Magnet', 'Magnetic field', 'prerequisite', 'SOURCE_EXPLICIT', 'p.155'),
    ('Magnetic field', 'Magnetic field lines', 'prerequisite', 'SOURCE_EXPLICIT', 'p.155-157'),
    ('Magnetic poles', 'Magnetic field lines', 'prerequisite', 'SOURCE_EXPLICIT', 'p.157, emerge from N and terminate at S outside magnet'),
    -- Section 5.3 (pp. 159-161)
    ('Magnetic field', 'Earth''s magnetic field', 'prerequisite', 'SOURCE_EXPLICIT', 'p.159-160'),
    ('Earth''s magnetic field', 'Compass', 'prerequisite', 'SOURCE_EXPLICIT', 'p.159, p.161, needle aligns with Earth''s magnetic field'),
    ('Magnetic field lines', 'Compass', 'prerequisite', 'SOURCE_SUPPORTED', 'p.155-156, compass used to draw field lines'),
    -- Section 5.4 (pp. 162-164)
    ('Electric current', 'Magnetic field of a straight current-carrying wire', 'prerequisite', 'SOURCE_EXPLICIT', 'p.162, eq 5.1'),
    ('Magnetic field', 'Magnetic field of a straight current-carrying wire', 'prerequisite', 'SOURCE_EXPLICIT', 'p.162, eq 5.1'),
    ('Permeability of free space', 'Magnetic field of a straight current-carrying wire', 'prerequisite', 'SOURCE_EXPLICIT', 'p.162, eq 5.1'),
    ('Magnetic field of a straight current-carrying wire', 'Right-hand rule (magnetic field)', 'prerequisite', 'SOURCE_EXPLICIT', 'p.163, fig 5.7'),
    -- Section 5.5 (pp. 165-167)
    ('Magnetic field', 'Uniform magnetic field', 'prerequisite', 'SOURCE_EXPLICIT', 'p.165'),
    ('Uniform magnetic field', 'Magnetic force on a moving charge', 'prerequisite', 'SOURCE_EXPLICIT', 'p.165, eq 5.2'),
    ('Electric charge', 'Magnetic force on a moving charge', 'prerequisite', 'SOURCE_EXPLICIT', 'p.165, eq 5.2'),
    ('Magnetic force on a moving charge', 'Right-hand rule (magnetic force)', 'prerequisite', 'SOURCE_EXPLICIT', 'p.166, fig 5.8'),
    -- Section 5.6 (pp. 167-169)
    ('Magnetic force on a moving charge', 'Magnetic force on a current-carrying wire', 'prerequisite', 'SOURCE_EXPLICIT', 'p.167, wire is a collection of moving charges'),
    ('Electric current', 'Magnetic force on a current-carrying wire', 'prerequisite', 'SOURCE_EXPLICIT', 'p.168, eq 5.3'),
    ('Uniform magnetic field', 'Magnetic force on a current-carrying wire', 'prerequisite', 'SOURCE_EXPLICIT', 'p.168, eq 5.3'),
    ('Right-hand rule (magnetic force)', 'Magnetic force on a current-carrying wire', 'prerequisite', 'SOURCE_EXPLICIT', 'p.168, fig 5.10'),
    -- Section 5.7 (pp. 170-171)
    ('Magnetic field of a straight current-carrying wire', 'Magnetic force between parallel current-carrying wires', 'prerequisite', 'SOURCE_EXPLICIT', 'p.170, refers back to section 5.4'),
    ('Magnetic force on a current-carrying wire', 'Magnetic force between parallel current-carrying wires', 'prerequisite', 'SOURCE_EXPLICIT', 'p.170, external field exerts force on wire'),
    -- Section 5.8 (pp. 171-174)
    ('Magnet', 'Magnetic Resonance Imaging (MRI)', 'prerequisite', 'SOURCE_EXPLICIT', 'p.172'),
    ('Magnet', 'Magnetic data storage', 'prerequisite', 'SOURCE_EXPLICIT', 'p.173'),
    ('Magnetic force on a current-carrying wire', 'Electric motor and generator (magnetic principle)', 'prerequisite', 'SOURCE_SUPPORTED', 'p.167-168, p.173');

INSERT INTO concept_relationships (from_concept_id, to_concept_id, relationship_type, evidence_tier, notes)
SELECT f.id, t.id, r.rtype::relationship_type, r.tier::evidence_tier, r.notes
FROM _g10_u5_rel r
JOIN canonical_concepts f ON f.name = r.prereq
JOIN canonical_concepts t ON t.name = r.dependent
ON CONFLICT (from_concept_id, to_concept_id, relationship_type) DO NOTHING;

DO $$
DECLARE expected int; actual int;
BEGIN
    SELECT count(*) INTO expected FROM _g10_u5_rel;
    SELECT count(*) INTO actual
    FROM _g10_u5_rel r
    JOIN canonical_concepts f ON f.name = r.prereq
    JOIN canonical_concepts t ON t.name = r.dependent
    JOIN concept_relationships cr ON cr.from_concept_id = f.id
        AND cr.to_concept_id = t.id
        AND cr.relationship_type = r.rtype::relationship_type;
    IF actual <> expected THEN
        RAISE EXCEPTION 'G10 Unit 5 seed 039: expected % edges, found % (apply seeds 035, 036, and 038 first)', expected, actual;
    END IF;
END $$;

COMMIT;
