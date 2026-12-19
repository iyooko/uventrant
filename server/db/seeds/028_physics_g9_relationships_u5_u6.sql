-- Seed: prerequisite graph edges for Physics Grade 9, Units 5 and 6.
-- Convention: from_concept = the prerequisite, to_concept = the dependent concept.
-- Matches the direction used in seed 006.
-- Tiers follow migration 002: explicit / supported = textbook-derived,
-- PEDAGOGICAL_INFERENCE = our own reasoning (never upgraded silently).
-- Requires seeds 020-027 applied. Idempotent.
-- Safety: aborts (and rolls back) if any edge fails to resolve.

BEGIN;

CREATE TEMP TABLE _rel (prereq text, dependent text, rtype text, tier text, notes text) ON COMMIT DROP;

INSERT INTO _rel (prereq, dependent, rtype, tier, notes) VALUES
    -- Unit 6: wave characteristics (pp120-122)
    ('Period (T)', 'Relation between period and frequency', 'prerequisite', 'SOURCE_EXPLICIT', 'p121, eq 6.1'),
    ('Frequency (f)', 'Relation between period and frequency', 'prerequisite', 'SOURCE_EXPLICIT', 'p121, eq 6.1'),
    ('Frequency (f)', 'Wave speed equation', 'prerequisite', 'SOURCE_EXPLICIT', 'p121-122, eq 6.2'),
    ('Wavelength', 'Wave speed equation', 'prerequisite', 'SOURCE_EXPLICIT', 'p121-122, eq 6.2'),
    ('Wave speed (v)', 'Wave speed equation', 'prerequisite', 'SOURCE_EXPLICIT', 'p121-122, eq 6.2'),
    -- Unit 6: pendulum and spring (pp123-128)
    ('Periodic motion', 'Simple pendulum', 'prerequisite', 'SOURCE_SUPPORTED', 'p123, pendulum given as an example of periodic motion'),
    ('Simple pendulum', 'Period of a simple pendulum', 'prerequisite', 'SOURCE_EXPLICIT', 'p124, eq 6.3'),
    ('Period (T)', 'Period of a simple pendulum', 'prerequisite', 'SOURCE_SUPPORTED', 'p124'),
    ('Restoring force', 'Hooke''s law', 'prerequisite', 'SOURCE_EXPLICIT', 'p125, law stated in terms of restoring force'),
    ('Hooke''s law', 'Spring constant', 'prerequisite', 'SOURCE_SUPPORTED', 'p126, k introduced in eq 6.4'),
    ('Hooke''s law', 'Period of a spring-mass system', 'prerequisite', 'PEDAGOGICAL_INFERENCE', 'ordering is ours; text does not cite it'),
    ('Spring constant', 'Period of a spring-mass system', 'prerequisite', 'SOURCE_EXPLICIT', 'p128, eq 6.6'),
    ('Periodic motion', 'Period of a spring-mass system', 'prerequisite', 'SOURCE_SUPPORTED', 'p125-128'),
    -- Unit 6: propagation of waves (pp129-131)
    ('Wave', 'Mechanical wave', 'prerequisite', 'SOURCE_EXPLICIT', 'p129'),
    ('Wave', 'Electromagnetic wave', 'prerequisite', 'SOURCE_EXPLICIT', 'p129'),
    ('Wave', 'Transverse wave', 'prerequisite', 'SOURCE_SUPPORTED', 'p130'),
    ('Wave', 'Longitudinal wave', 'prerequisite', 'SOURCE_SUPPORTED', 'p130'),
    ('Longitudinal wave', 'Compression', 'prerequisite', 'SOURCE_EXPLICIT', 'p130-131'),
    ('Longitudinal wave', 'Rarefaction', 'prerequisite', 'SOURCE_EXPLICIT', 'p130-131'),
    -- Unit 6: sound waves (pp131-136)
    ('Longitudinal wave', 'Sound wave', 'prerequisite', 'SOURCE_EXPLICIT', 'p132, sound is the most common longitudinal wave'),
    ('Mechanical wave', 'Sound wave', 'prerequisite', 'SOURCE_SUPPORTED', 'p129, sound waves listed as mechanical'),
    ('Sound wave', 'Speed of sound in air', 'prerequisite', 'SOURCE_SUPPORTED', 'p133'),
    ('Sound wave', 'Speed of sound in different media', 'prerequisite', 'SOURCE_SUPPORTED', 'p133-134'),
    ('Sound wave', 'Reflection of sound', 'prerequisite', 'SOURCE_SUPPORTED', 'p134'),
    ('Reflection of sound', 'Echo', 'prerequisite', 'SOURCE_EXPLICIT', 'p134, echo = reflection from hard surfaces'),
    ('Echo', 'SONAR', 'prerequisite', 'SOURCE_EXPLICIT', 'p134'),
    ('Sound wave', 'Refraction of sound', 'prerequisite', 'SOURCE_SUPPORTED', 'p135-136'),
    ('Speed of sound in different media', 'Refraction of sound', 'prerequisite', 'SOURCE_EXPLICIT', 'p136, bending due to change in speed'),
    ('Sound wave', 'Diffraction of sound', 'prerequisite', 'SOURCE_SUPPORTED', 'p136'),
    ('Wavelength', 'Diffraction of sound', 'prerequisite', 'SOURCE_EXPLICIT', 'p136, more pronounced with longer wavelength'),
    -- Unit 6: superposition (pp137-138)
    ('Superposition principle', 'Interference', 'prerequisite', 'SOURCE_EXPLICIT', 'p137, superposition is also known as interference'),
    ('Interference', 'Constructive interference', 'prerequisite', 'SOURCE_EXPLICIT', 'p137'),
    ('Interference', 'Destructive interference', 'prerequisite', 'SOURCE_EXPLICIT', 'p137'),
    ('In phase', 'Constructive interference', 'prerequisite', 'SOURCE_EXPLICIT', 'p137'),
    ('Superposition principle', 'Standing wave', 'prerequisite', 'SOURCE_EXPLICIT', 'p137'),
    ('Standing wave', 'Node', 'prerequisite', 'SOURCE_EXPLICIT', 'p137-138'),
    ('Standing wave', 'Antinode', 'prerequisite', 'SOURCE_EXPLICIT', 'p137-138'),
    -- Unit 6: characteristics of sound (pp138-139)
    ('Frequency (f)', 'Pitch', 'prerequisite', 'SOURCE_EXPLICIT', 'p138, pitch depends on frequency'),
    ('Amplitude (A)', 'Loudness', 'prerequisite', 'SOURCE_EXPLICIT', 'p139, loudness depends on amplitude'),
    ('Loudness', 'Sound pollution', 'prerequisite', 'SOURCE_SUPPORTED', 'p139'),
    -- Unit 5: purposes and definitions (pp86-87)
    ('Machine', 'Simple machine', 'prerequisite', 'SOURCE_SUPPORTED', 'p86'),
    ('Effort', 'Work input', 'prerequisite', 'SOURCE_EXPLICIT', 'p86-87, work input = effort x distance'),
    ('Load', 'Work output', 'prerequisite', 'SOURCE_EXPLICIT', 'p86-87, work output = load x distance'),
    ('Effort', 'Force multiplier', 'prerequisite', 'SOURCE_SUPPORTED', 'p86, defined by load vs effort'),
    ('Load', 'Force multiplier', 'prerequisite', 'SOURCE_SUPPORTED', 'p86, defined by load vs effort'),
    ('Effort', 'Distance multiplier', 'prerequisite', 'SOURCE_SUPPORTED', 'p86'),
    ('Load', 'Distance multiplier', 'prerequisite', 'SOURCE_SUPPORTED', 'p86'),
    -- Unit 5: machine types (pp96-114)
    ('Simple machine', 'First-class lever', 'prerequisite', 'PEDAGOGICAL_INFERENCE', 'classification text on p93 not yet checked'),
    ('Simple machine', 'Second-class lever', 'prerequisite', 'PEDAGOGICAL_INFERENCE', 'classification text on p93 not yet checked'),
    ('Simple machine', 'Third-class lever', 'prerequisite', 'PEDAGOGICAL_INFERENCE', 'classification text on p93 not yet checked'),
    ('Simple machine', 'Inclined plane', 'prerequisite', 'PEDAGOGICAL_INFERENCE', 'classification text on p93 not yet checked'),
    ('Simple machine', 'Wedge', 'prerequisite', 'PEDAGOGICAL_INFERENCE', 'classification text on p93 not yet checked'),
    ('Simple machine', 'Screw', 'prerequisite', 'PEDAGOGICAL_INFERENCE', 'classification text on p93 not yet checked'),
    ('Simple machine', 'Wheel and axle', 'prerequisite', 'PEDAGOGICAL_INFERENCE', 'classification text on p93 not yet checked'),
    ('Simple machine', 'Pulley', 'prerequisite', 'PEDAGOGICAL_INFERENCE', 'classification text on p93 not yet checked'),
    ('Screw', 'Pitch of a screw', 'prerequisite', 'SOURCE_SUPPORTED', 'p110'),
    ('Wheel and axle', 'Windlass', 'prerequisite', 'SOURCE_SUPPORTED', 'p111'),
    ('Wheel and axle', 'Mechanical advantage of wheel and axle', 'prerequisite', 'SOURCE_SUPPORTED', 'p111'),
    ('Wheel and axle', 'Velocity ratio of wheel and axle', 'prerequisite', 'SOURCE_SUPPORTED', 'p111'),
    ('Pulley', 'Fixed pulley', 'prerequisite', 'SOURCE_EXPLICIT', 'p111, kinds of pulleys'),
    ('Pulley', 'Movable pulley', 'prerequisite', 'SOURCE_EXPLICIT', 'p111, kinds of pulleys'),
    ('Pulley', 'Compound pulley', 'prerequisite', 'SOURCE_EXPLICIT', 'p111, kinds of pulleys'),
    ('Fixed pulley', 'Compound pulley', 'prerequisite', 'SOURCE_EXPLICIT', 'p112, compound = fixed + movable'),
    ('Movable pulley', 'Compound pulley', 'prerequisite', 'SOURCE_EXPLICIT', 'p112, compound = fixed + movable');

INSERT INTO concept_relationships (from_concept_id, to_concept_id, relationship_type, evidence_tier, notes)
SELECT f.id, t.id, r.rtype::relationship_type, r.tier::evidence_tier, r.notes
FROM _rel r
JOIN canonical_concepts f ON f.name = r.prereq
JOIN canonical_concepts t ON t.name = r.dependent
ON CONFLICT (from_concept_id, to_concept_id, relationship_type) DO NOTHING;

DO $$
DECLARE expected int; actual int;
BEGIN
    SELECT count(*) INTO expected FROM _rel;
    SELECT count(*) INTO actual
    FROM _rel r
    JOIN canonical_concepts f ON f.name = r.prereq
    JOIN canonical_concepts t ON t.name = r.dependent
    JOIN concept_relationships cr ON cr.from_concept_id = f.id
        AND cr.to_concept_id = t.id
        AND cr.relationship_type = r.rtype::relationship_type;
    IF actual <> expected THEN
        RAISE EXCEPTION 'Seed 028: expected % edges, found % (a concept name did not resolve; apply 020-027 first)', expected, actual;
    END IF;
END $$;

COMMIT;
