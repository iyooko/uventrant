-- Seed: prerequisite graph edges for Physics Grade 10, Unit 2 "Uniformly Accelerated Motion".
-- Convention: from_concept = the prerequisite, to_concept = the dependent concept.
-- Requires seeds 029 and 031 applied. Idempotent.
-- Safety: aborts (and rolls back) if any edge fails to resolve.

BEGIN;

CREATE TEMP TABLE _g10_u2_rel (prereq text, dependent text, rtype text, tier text, notes text) ON COMMIT DROP;

INSERT INTO _g10_u2_rel (prereq, dependent, rtype, tier, notes) VALUES
    -- Section 2.1 (pp. 22-25)
    ('Frame of reference', 'Position', 'prerequisite', 'SOURCE_EXPLICIT', 'p.22, position specified relative to frame of reference'),
    ('Position', 'Displacement', 'prerequisite', 'SOURCE_EXPLICIT', 'p.23, eq 2.1, delta s = s - s0'),
    -- Section 2.2 (pp. 25-29)
    ('Distance', 'Average speed', 'prerequisite', 'SOURCE_EXPLICIT', 'p.26, eq 2.3'),
    ('Displacement', 'Velocity', 'prerequisite', 'SOURCE_EXPLICIT', 'p.26, rate of change of displacement'),
    ('Displacement', 'Average velocity', 'prerequisite', 'SOURCE_EXPLICIT', 'p.26, eq 2.2'),
    ('Velocity', 'Average velocity', 'prerequisite', 'SOURCE_SUPPORTED', 'p.26'),
    ('Average velocity', 'Instantaneous velocity', 'prerequisite', 'SOURCE_EXPLICIT', 'p.27, eq 2.4, as delta t approaches 0'),
    ('Instantaneous velocity', 'Instantaneous speed', 'prerequisite', 'SOURCE_EXPLICIT', 'p.27, p.29, magnitude of instantaneous velocity'),
    -- Section 2.3 (pp. 30-35)
    ('Velocity', 'Acceleration', 'prerequisite', 'SOURCE_EXPLICIT', 'p.30, rate of change of velocity'),
    ('Velocity', 'Average acceleration', 'prerequisite', 'SOURCE_EXPLICIT', 'p.31, eq 2.5'),
    ('Acceleration', 'Deceleration', 'prerequisite', 'SOURCE_EXPLICIT', 'p.31, p.34, acceleration opposite to motion'),
    ('Average acceleration', 'Instantaneous acceleration', 'prerequisite', 'SOURCE_EXPLICIT', 'p.32-33, eq 2.6, as delta t approaches 0'),
    -- Section 2.4 (pp. 36-41)
    ('Acceleration', 'Uniform acceleration', 'prerequisite', 'SOURCE_EXPLICIT', 'p.36'),
    ('Average acceleration', 'Uniform acceleration', 'prerequisite', 'SOURCE_EXPLICIT', 'p.36, equal to instantaneous acceleration'),
    ('Instantaneous acceleration', 'Uniform acceleration', 'prerequisite', 'SOURCE_EXPLICIT', 'p.36'),
    ('Uniform acceleration', 'Equations of uniformly accelerated motion', 'prerequisite', 'SOURCE_EXPLICIT', 'p.36-37, eq 2.7-2.12'),
    ('Average velocity', 'Equations of uniformly accelerated motion', 'prerequisite', 'SOURCE_EXPLICIT', 'p.37, eq 2.8-2.9 used to derive eq 2.10'),
    ('Displacement', 'Equations of uniformly accelerated motion', 'prerequisite', 'SOURCE_EXPLICIT', 'p.37, eq 2.9-2.12'),
    ('Uniform acceleration', 'Free fall', 'prerequisite', 'SOURCE_EXPLICIT', 'p.39, free fall is equivalent to constant acceleration'),
    ('Acceleration due to gravity', 'Free fall', 'prerequisite', 'SOURCE_EXPLICIT', 'p.39'),
    ('Free fall', 'Equations of free fall', 'prerequisite', 'SOURCE_EXPLICIT', 'p.39-40, eq 2.13-2.15'),
    ('Equations of uniformly accelerated motion', 'Equations of free fall', 'prerequisite', 'SOURCE_EXPLICIT', 'p.39-40, replace a with g and s with h'),
    ('Acceleration due to gravity', 'Equations of free fall', 'prerequisite', 'SOURCE_EXPLICIT', 'p.40, eq 2.13-2.15'),
    -- Section 2.5 (pp. 42-49)
    ('Equations of uniformly accelerated motion', 'Position-time graph (uniform acceleration)', 'prerequisite', 'SOURCE_EXPLICIT', 'p.43, quadratic equation gives parabola'),
    ('Position-time graph (uniform acceleration)', 'Tangent line', 'prerequisite', 'SOURCE_EXPLICIT', 'p.43, fig 2.8(b)'),
    ('Tangent line', 'Slope of a position-time graph', 'prerequisite', 'SOURCE_EXPLICIT', 'p.43-44, eq 2.16'),
    ('Instantaneous velocity', 'Slope of a position-time graph', 'prerequisite', 'SOURCE_EXPLICIT', 'p.43-44, slope of tangent equals instantaneous velocity'),
    ('Uniform acceleration', 'Velocity-time graph (uniform acceleration)', 'prerequisite', 'SOURCE_EXPLICIT', 'p.45'),
    ('Velocity-time graph (uniform acceleration)', 'Area under a velocity-time graph', 'prerequisite', 'SOURCE_EXPLICIT', 'p.45-46'),
    ('Displacement', 'Area under a velocity-time graph', 'prerequisite', 'SOURCE_EXPLICIT', 'p.46, area equals displacement'),
    ('Velocity-time graph (uniform acceleration)', 'Slope of a velocity-time graph', 'prerequisite', 'SOURCE_EXPLICIT', 'p.46, eq 2.17'),
    ('Acceleration', 'Slope of a velocity-time graph', 'prerequisite', 'SOURCE_EXPLICIT', 'p.46, eq 2.17'),
    ('Uniform acceleration', 'Acceleration-time graph', 'prerequisite', 'SOURCE_EXPLICIT', 'p.48'),
    ('Acceleration-time graph', 'Area under an acceleration-time graph', 'prerequisite', 'SOURCE_EXPLICIT', 'p.48'),
    ('Velocity', 'Area under an acceleration-time graph', 'prerequisite', 'SOURCE_SUPPORTED', 'p.48, area equals change in velocity'),
    -- Section 2.6 (pp. 50-53)
    ('Frame of reference', 'Relative motion', 'prerequisite', 'SOURCE_EXPLICIT', 'p.51'),
    ('Relative motion', 'Relative velocity', 'prerequisite', 'SOURCE_EXPLICIT', 'p.51'),
    ('Velocity', 'Relative velocity', 'prerequisite', 'SOURCE_EXPLICIT', 'p.51');

INSERT INTO concept_relationships (from_concept_id, to_concept_id, relationship_type, evidence_tier, notes)
SELECT f.id, t.id, r.rtype::relationship_type, r.tier::evidence_tier, r.notes
FROM _g10_u2_rel r
JOIN canonical_concepts f ON f.name = r.prereq
JOIN canonical_concepts t ON t.name = r.dependent
ON CONFLICT (from_concept_id, to_concept_id, relationship_type) DO NOTHING;

DO $$
DECLARE expected int; actual int;
BEGIN
    SELECT count(*) INTO expected FROM _g10_u2_rel;
    SELECT count(*) INTO actual
    FROM _g10_u2_rel r
    JOIN canonical_concepts f ON f.name = r.prereq
    JOIN canonical_concepts t ON t.name = r.dependent
    JOIN concept_relationships cr ON cr.from_concept_id = f.id
        AND cr.to_concept_id = t.id
        AND cr.relationship_type = r.rtype::relationship_type;
    IF actual <> expected THEN
        RAISE EXCEPTION 'G10 Unit 2 seed 032: expected % edges, found % (apply seeds 029 and 031 first)', expected, actual;
    END IF;
END $$;

COMMIT;
