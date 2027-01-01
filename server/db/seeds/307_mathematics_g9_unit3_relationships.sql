-- Seed: prerequisite graph edges for Mathematics Grade 9, Unit 3 "Solving Equations".
-- Convention: from_concept = the prerequisite, to_concept = the dependent concept.
-- Requires seed 306 applied. Idempotent.
-- Safety: aborts (and rolls back) if any edge fails to resolve.

BEGIN;

CREATE TEMP TABLE _math_g9_u3_rel (prereq text, dependent text, rtype text, tier text, notes text) ON COMMIT DROP;

INSERT INTO _math_g9_u3_rel (prereq, dependent, rtype, tier, notes) VALUES
    ('Equation', 'Linear equation in one variable', 'prerequisite', 'SOURCE_EXPLICIT', 'p.106-107, definition 3.1: an equation in one variable with exponent 1'),
    ('Equation', 'Linear equation in two variables', 'prerequisite', 'SOURCE_EXPLICIT', 'p.109, definition 3.2: an equation of the type ax + by = c'),
    ('Linear equation in one variable', 'System of linear equations', 'prerequisite', 'SOURCE_EXPLICIT', 'p.109, a system consists of two or more linear equations'),
    ('Linear equation in two variables', 'System of linear equations', 'prerequisite', 'SOURCE_EXPLICIT', 'p.109, systems of linear equations in two variables consist of two such equations'),
    ('System of linear equations', 'Solution of a system of linear equations', 'prerequisite', 'SOURCE_EXPLICIT', 'p.110-111, the solution is any ordered pair that satisfies each equation independently'),
    ('System of linear equations', 'Solving systems of equations using tables', 'prerequisite', 'SOURCE_EXPLICIT', 'p.110, method 1: tabulate both equations and find the common pair'),
    ('System of linear equations', 'Substitution method', 'prerequisite', 'SOURCE_EXPLICIT', 'p.112, method 2: substitute one equation into the other'),
    ('System of linear equations', 'Elimination method', 'prerequisite', 'SOURCE_EXPLICIT', 'p.114, method 3: addition (elimination) of equations'),
    ('System of linear equations', 'Graphical method for systems of linear equations', 'prerequisite', 'SOURCE_EXPLICIT', 'p.119, method 4: graph both equations on the same axes'),
    ('Linear equation in two variables', 'Graphical method for systems of linear equations', 'prerequisite', 'SOURCE_SUPPORTED', 'p.119-120, the graph of each equation is a straight line'),
    ('Slope of a line', 'Independent system', 'prerequisite', 'SOURCE_EXPLICIT', 'p.121, different slopes: the lines intersect at one point (one solution)'),
    ('Slope of a line', 'Dependent system', 'prerequisite', 'SOURCE_EXPLICIT', 'p.121, same slope and same y-intercepts: the lines coincide (infinitely many solutions)'),
    ('Slope of a line', 'Inconsistent system', 'prerequisite', 'SOURCE_EXPLICIT', 'p.121, same slope and different y-intercepts: parallel lines (no solution)'),
    ('Solution of an equation', 'Solution of a system of linear equations', 'prerequisite', 'SOURCE_SUPPORTED', 'p.111, checking a candidate pair means verifying it solves both equations'),
    ('Equation', 'Absolute value equation', 'prerequisite', 'SOURCE_EXPLICIT', 'p.123, equations involving absolute value form a class of equations'),
    ('Absolute value', 'Absolute value equation', 'prerequisite', 'SOURCE_EXPLICIT', 'p.124-125, |x| = p means x = p or x = -p for non-negative p'),
    ('Equation', 'Quadratic equation', 'prerequisite', 'SOURCE_EXPLICIT', 'p.127, definition 3.3: an equation of the form ax^2 + bx + c = 0, a != 0'),
    ('Quadratic equation', 'Solving quadratic equations by factorization', 'prerequisite', 'SOURCE_EXPLICIT', 'p.127-128, method 1 for solving quadratic equations'),
    ('Zero product property', 'Solving quadratic equations by factorization', 'prerequisite', 'SOURCE_EXPLICIT', 'p.128, ab = 0 iff a = 0 or b = 0 lets each factor be set to zero'),
    ('Quadratic equation', 'Completing the square', 'prerequisite', 'SOURCE_EXPLICIT', 'p.130, method 2: convert ax^2 + bx + c = 0 into a perfect square plus constant'),
    ('Completing the square', 'Quadratic formula', 'prerequisite', 'SOURCE_EXPLICIT', 'p.132, the quadratic formula is derived from the completing-the-square form'),
    ('Quadratic equation', 'Quadratic formula', 'prerequisite', 'SOURCE_EXPLICIT', 'p.132, x = (-b +/- sqrt(b^2 - 4ac)) / (2a) solves ax^2 + bx + c = 0'),
    ('Quadratic formula', 'Discriminant', 'prerequisite', 'SOURCE_EXPLICIT', 'p.133, the discriminant b^2 - 4ac is the value under the radical sign in the formula'),
    ('Quadratic formula', 'Sum and product of roots of a quadratic equation', 'prerequisite', 'SOURCE_EXPLICIT', 'p.135, from the formula roots: r1 + r2 = -b/a and r1 r2 = c/a'),
    ('Equation', 'Exponential equation', 'prerequisite', 'SOURCE_EXPLICIT', 'p.137, equations in which the variable appears in an exponent'),
    ('Laws of exponents', 'Exponential equation', 'prerequisite', 'SOURCE_EXPLICIT', 'p.137-138, exponential equations are solved using the rules of exponents and equating exponents'),
    ('Equation', 'Radical equation', 'prerequisite', 'SOURCE_EXPLICIT', 'p.140, definition 3.4: equations that contain variables in the radicand'),
    ('Radical expression', 'Radical equation', 'prerequisite', 'SOURCE_EXPLICIT', 'p.140, a radical equation has the variable under a radical symbol (radicand)'),
    ('Radical equation', 'Quadratic equation', 'prerequisite', 'SOURCE_SUPPORTED', 'p.141-142, squaring both sides of a radical equation typically produces a quadratic equation'),
    ('Absolute value equation', 'Linear equation in one variable', 'prerequisite', 'SOURCE_SUPPORTED', 'p.125, |expression| = p is split into two linear equations solved separately'),
    ('Perfect square', 'Completing the square', 'prerequisite', 'SOURCE_SUPPORTED', 'p.130, the method rewrites the quadratic as a perfect square expression');

INSERT INTO concept_relationships (from_concept_id, to_concept_id, relationship_type, evidence_tier, notes)
SELECT f.id, t.id, r.rtype::relationship_type, r.tier::evidence_tier, r.notes
FROM _math_g9_u3_rel r
JOIN canonical_concepts f ON f.name = r.prereq
JOIN canonical_concepts t ON t.name = r.dependent
ON CONFLICT (from_concept_id, to_concept_id, relationship_type) DO NOTHING;

DO $$
DECLARE expected int; actual int;
BEGIN
    SELECT count(*) INTO expected FROM _math_g9_u3_rel;
    SELECT count(*) INTO actual
    FROM _math_g9_u3_rel r
    JOIN canonical_concepts f ON f.name = r.prereq
    JOIN canonical_concepts t ON t.name = r.dependent
    JOIN concept_relationships cr ON cr.from_concept_id = f.id
        AND cr.to_concept_id = t.id
        AND cr.relationship_type = r.rtype::relationship_type;
    IF actual <> expected THEN
        RAISE EXCEPTION 'Mathematics G9 Unit 3 seed 307: expected % edges, found % (apply seed 306 first)', expected, actual;
    END IF;
END $$;

COMMIT;
