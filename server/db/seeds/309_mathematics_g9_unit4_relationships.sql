-- Seed: prerequisite graph edges for Mathematics Grade 9, Unit 4 "Solving Inequalities".
-- Convention: from_concept = the prerequisite, to_concept = the dependent concept.
-- Tiers follow migration 002: SOURCE_EXPLICIT / SOURCE_SUPPORTED / PEDAGOGICAL_INFERENCE / UNRESOLVED.
-- Requires seed 308 applied. Idempotent.
-- Safety: aborts (and rolls back) if any edge fails to resolve.
-- Only edges between concepts present in Unit 4 body text are included.

BEGIN;

CREATE TEMP TABLE _math_g9_u4_rel (prereq text, dependent text, rtype text, tier text, notes text) ON COMMIT DROP;

INSERT INTO _math_g9_u4_rel (prereq, dependent, rtype, tier, notes) VALUES
    -- 4.1 Revision on Linear Inequalities in One Variable
    ('Inequality', 'Linear inequality in one variable', 'prerequisite', 'SOURCE_EXPLICIT', 'p.152, inequality with a linear expression in one variable'),
    ('Inequality', 'Properties of inequalities', 'prerequisite', 'SOURCE_EXPLICIT', 'p.152, rules for adding/subtracting/multiplying/dividing both sides of an inequality'),
    ('Properties of inequalities', 'Linear inequality in one variable', 'prerequisite', 'SOURCE_EXPLICIT', 'p.152, properties used to solve linear inequalities'),
    ('Linear inequality in one variable', 'Solution of an inequality', 'prerequisite', 'SOURCE_EXPLICIT', 'p.152-153, solving linear inequalities yields a solution'),
    ('Solution of an inequality', 'Solution set', 'prerequisite', 'SOURCE_EXPLICIT', 'p.153, the set of all solutions'),
    ('Solution set', 'Interval', 'prerequisite', 'SOURCE_EXPLICIT', 'p.153, solution sets are expressed as intervals'),
    ('Interval', 'Open interval', 'prerequisite', 'SOURCE_EXPLICIT', 'p.153-154, interval types: open (a,b), closed [a,b], half-open'),
    ('Interval', 'Closed interval', 'prerequisite', 'SOURCE_EXPLICIT', 'p.153-154, interval types'),
    ('Interval', 'Half-open interval', 'prerequisite', 'SOURCE_EXPLICIT', 'p.153-154, interval types'),
    ('Interval', 'Infinite interval', 'prerequisite', 'SOURCE_EXPLICIT', 'p.155-156, intervals extending to infinity: (-∞, a), [a, ∞) etc.'),
    ('Solution set', 'Number line representation of inequality', 'prerequisite', 'SOURCE_EXPLICIT', 'p.154-156, graphing solution sets on a number line'),
    ('Number line representation of inequality', 'Boundary point', 'prerequisite', 'SOURCE_EXPLICIT', 'p.154-156, endpoints marked with open/closed dots'),

    -- 4.2 Systems of Linear Inequalities in Two Variables
    ('Linear inequality in one variable', 'Linear inequality in two variables', 'prerequisite', 'SOURCE_EXPLICIT', 'p.157, extends from one variable to two variables'),
    ('Inequality', 'Linear inequality in two variables', 'prerequisite', 'SOURCE_EXPLICIT', 'p.158, definition of linear inequality in two variables'),
    ('Linear inequality in two variables', 'Boundary line', 'prerequisite', 'SOURCE_EXPLICIT', 'p.158-159, the corresponding equation ax+by=c forms the boundary line'),
    ('Boundary line', 'Test point method', 'prerequisite', 'SOURCE_EXPLICIT', 'p.159-160, choose a test point not on the boundary to determine which side to shade'),
    ('Test point method', 'Half-plane', 'prerequisite', 'SOURCE_EXPLICIT', 'p.159-160, the side of the boundary line that satisfies the inequality'),
    ('Linear inequality in two variables', 'System of linear inequalities in two variables', 'prerequisite', 'SOURCE_EXPLICIT', 'p.159-160, a set of two or more linear inequalities in the same variables'),
    ('Half-plane', 'Solution region', 'prerequisite', 'SOURCE_EXPLICIT', 'p.160-165, the solution region is the intersection of individual half-planes'),
    ('System of linear inequalities in two variables', 'Solution region', 'prerequisite', 'SOURCE_EXPLICIT', 'p.160, the overlap of shading from individual inequalities'),

    -- 4.3 Inequalities Involving Absolute Value
    ('Linear inequality in one variable', 'Absolute value inequality', 'prerequisite', 'SOURCE_EXPLICIT', 'p.166, absolute value inequalities are solved by rewriting as compound linear inequalities'),
    ('Absolute value inequality', 'Absolute value inequality with less than', 'prerequisite', 'SOURCE_EXPLICIT', 'p.167-168, |k| < c equivalent to -c < k < c'),
    ('Absolute value inequality', 'Absolute value inequality with greater than', 'prerequisite', 'SOURCE_EXPLICIT', 'p.167-168, |k| > c equivalent to k < -c or k > c'),
    ('Absolute value inequality', 'Special case absolute value less than zero', 'prerequisite', 'SOURCE_EXPLICIT', 'p.169, |k| < 0 has no solution'),
    ('Absolute value inequality', 'Special case absolute value less than or equal zero', 'prerequisite', 'SOURCE_EXPLICIT', 'p.169, |k| ≤ 0 has exactly one solution (k=0)'),
    ('Absolute value inequality', 'Special case absolute value greater than negative', 'prerequisite', 'SOURCE_EXPLICIT', 'p.169, |k| > c for c<0 is true for all real numbers'),
    ('Absolute value inequality with less than', 'Compound inequality', 'prerequisite', 'SOURCE_EXPLICIT', 'p.167-168, -c < k < c is a compound inequality joined by "and"'),
    ('Absolute value inequality with greater than', 'Compound inequality', 'prerequisite', 'SOURCE_EXPLICIT', 'p.167-168, k < -c or k > c is a compound inequality joined by "or"'),

    -- 4.4 Quadratic Inequalities
    ('Linear inequality in one variable', 'Quadratic inequality', 'prerequisite', 'SOURCE_EXPLICIT', 'p.171, extends from linear to quadratic expressions'),
    ('Quadratic inequality', 'Product property for inequalities', 'prerequisite', 'SOURCE_EXPLICIT', 'p.171-172, product properties used to solve quadratic inequalities'),
    ('Product property for inequalities', 'Solving quadratic inequality by product rule', 'prerequisite', 'SOURCE_EXPLICIT', 'p.172-173, factor and use product property to find intervals'),
    ('Quadratic inequality', 'Sign chart', 'prerequisite', 'SOURCE_EXPLICIT', 'p.174, alternative method: sign chart'),
    ('Sign chart', 'Key point (sign chart)', 'prerequisite', 'SOURCE_EXPLICIT', 'p.174-175, roots of factors are key points dividing the number line'),
    ('Key point (sign chart)', 'Solving quadratic inequality by sign chart', 'prerequisite', 'SOURCE_EXPLICIT', 'p.174-175, use key points to build sign chart and find solution intervals'),
    ('Product property for inequalities', 'Solving quadratic inequality by sign chart', 'prerequisite', 'SOURCE_SUPPORTED', 'p.175, sign chart ultimately uses product property logic'),

    -- 4.5 Applications of Inequalities
    ('Compound inequality', 'Application of inequality', 'prerequisite', 'SOURCE_EXPLICIT', 'p.176-181, real-world problems often lead to compound inequalities'),
    ('System of linear inequalities in two variables', 'Application of inequality', 'prerequisite', 'SOURCE_EXPLICIT', 'p.178-181, applications with two variables use systems of inequalities'),
    ('Quadratic inequality', 'Application of inequality', 'prerequisite', 'SOURCE_EXPLICIT', 'p.180-181, some applications involve quadratic inequalities (area, projectile)'),
    ('Linear inequality in one variable', 'Application of inequality', 'prerequisite', 'SOURCE_EXPLICIT', 'p.176-177, simple applications use linear inequalities in one variable'),
    ('Absolute value inequality', 'Application of inequality', 'prerequisite', 'SOURCE_EXPLICIT', 'p.181, tolerance/measurement problems use absolute value inequalities');

INSERT INTO concept_relationships (from_concept_id, to_concept_id, relationship_type, evidence_tier, notes)
SELECT f.id, t.id, r.rtype::relationship_type, r.tier::evidence_tier, r.notes
FROM _math_g9_u4_rel r
JOIN canonical_concepts f ON f.name = r.prereq
JOIN canonical_concepts t ON t.name = r.dependent
ON CONFLICT (from_concept_id, to_concept_id, relationship_type) DO NOTHING;

DO $$
DECLARE expected int; actual int;
BEGIN
    SELECT count(*) INTO expected FROM _math_g9_u4_rel;
    SELECT count(*) INTO actual
    FROM _math_g9_u4_rel r
    JOIN canonical_concepts f ON f.name = r.prereq
    JOIN canonical_concepts t ON t.name = r.dependent
    JOIN concept_relationships cr ON cr.from_concept_id = f.id
        AND cr.to_concept_id = t.id
        AND cr.relationship_type = r.rtype::relationship_type;
    IF actual <> expected THEN
        RAISE EXCEPTION 'Mathematics G9 Unit 4 seed 309: expected % edges, found % (apply seed 308 first)', expected, actual;
    END IF;
END $$;

COMMIT;