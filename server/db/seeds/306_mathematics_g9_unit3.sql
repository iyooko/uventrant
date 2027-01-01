-- Seed: Mathematics Grade 9, Unit 3 "Solving Equations" (printed pp. 105-150,
-- PDF 116-161). Sections 3.1-3.4. Unit row inserted here (idempotent).
-- Word problems and worked examples excluded per AGENTS.md concept rules.
-- Reuses existing concepts: 'Absolute value', 'Laws of exponents', 'Radical
-- expression', 'Perfect square' (all from Maths Unit 2, same seeds batch).
-- Safety: aborts (and rolls back) if any link fails to resolve.

BEGIN;

-- 1. Unit 3 row (Mathematics subject and Grade 9 already exist from seed 300).
INSERT INTO textbook_units (subject_id, grade_id, unit_number, title)
SELECT
    (SELECT id FROM subjects WHERE name = 'Mathematics'),
    (SELECT id FROM grades WHERE number = 9),
    3,
    'Solving Equations'
ON CONFLICT (subject_id, grade_id, unit_number) DO NOTHING;

UPDATE textbook_units
SET title = 'Solving Equations'
WHERE subject_id = (SELECT id FROM subjects WHERE name = 'Mathematics')
  AND grade_id = (SELECT id FROM grades WHERE number = 9)
  AND unit_number = 3;

-- 2. Subsections (book headings, first printed page).
INSERT INTO subsections (unit_id, title, page_number, body_read)
SELECT
    (SELECT id FROM textbook_units
     WHERE subject_id = (SELECT id FROM subjects WHERE name = 'Mathematics')
       AND grade_id = (SELECT id FROM grades WHERE number = 9)
       AND unit_number = 3),
    v.title, v.page_number, true
FROM (VALUES
    ('Revision on Linear Equation in One Variable', 106),
    ('Systems of Linear Equations in Two Variables', 109),
    ('Solving Systems of Linear Equations in Two Variables Using Tables', 110),
    ('Solving Systems of Linear Equations by Substitution', 112),
    ('Solving Systems of Linear Equations by Addition (Elimination) Method', 114),
    ('Word Problems Involving Equations in Two Variables', 118),
    ('Graphical Method of Solving Systems of Linear Equations', 119),
    ('Solving Nonlinear Equations', 123),
    ('Equations Involving Absolute Value', 123),
    ('Quadratic Equations', 127),
    ('Equations Involving Exponents and Radicals', 137),
    ('Some Applications of Solving Equations', 143)
) AS v(title, page_number)
ON CONFLICT (unit_id, title) DO NOTHING;

-- 3. Canonical concepts.
INSERT INTO canonical_concepts (name, description)
VALUES
    ('Equation', 'A mathematical statement asserting that two expressions are equal; whatever is on one side of the equal sign must have exactly the same value as the other side.'),
    ('Linear equation in one variable', 'An equation in one variable with exponent 1, of the form ax + b = 0 where x is the variable, a and b are real coefficients and a ≠ 0; it has exactly one solution.'),
    ('Solution of an equation', 'A value of the variable that makes an equation true; solutions are verified by substituting them into the original equation and checking LHS = RHS.'),
    ('Linear equation in two variables', 'An equation of the type ax + by = c where a, b and c are constants with a ≠ 0 and b ≠ 0; its solutions are infinitely many points and its graph is a straight line.'),
    ('System of linear equations', 'Two or more linear equations made up of two or more variables such that all equations in the system are considered simultaneously, e.g. two equations in two variables.'),
    ('Solution of a system of linear equations', 'An ordered pair (x, y) that satisfies every equation of the system at the same time; a system may have one solution, no solution or infinitely many solutions.'),
    ('Solving systems of equations using tables', 'A method of solving a system of linear equations in two variables by tabulating values of each equation and finding the pair (x, y) that appears in both tables.'),
    ('Substitution method', 'A method of solving a system of linear equations: solve one equation for one variable, substitute the resulting expression into the other equation, solve, and check in both equations.'),
    ('Elimination method', 'The addition (elimination) method of solving a system of linear equations: align the equations, multiply by non-zero constants if needed so one variable has opposite coefficients, add the equations to eliminate that variable, then solve.'),
    ('Graphical method for systems of linear equations', 'Solving a system by graphing both equations on the same axes: intersecting lines give one solution, parallel lines no solution, coincident lines infinitely many.'),
    ('Independent system', 'A system of linear equations with exactly one solution; geometrically the lines intersect at one point (different slopes).'),
    ('Inconsistent system', 'A system of linear equations with no solution; geometrically the lines are parallel (same slope, different y-intercepts).'),
    ('Dependent system', 'A system of linear equations with infinitely many solutions; geometrically the lines coincide (same slope and same y-intercept).'),
    ('Slope of a line', 'The steepness of a straight line; used to classify systems of linear equations (different slopes intersect once, equal slopes are parallel or coincident).'),
    ('Absolute value equation', 'An equation involving the absolute value of an expression, e.g. |x + 7| = 14; for a non-negative p, |x| = p means x = p or x = −p, and an absolute value equal to a negative number has no solution.'),
    ('Quadratic equation', 'An equation of the form ax² + bx + c = 0 where a, b, c are real numbers and a ≠ 0 (a is the leading coefficient, b the middle-term coefficient, c the constant term).'),
    ('Zero product property', 'For real numbers a and b, ab = 0 if and only if a = 0 or b = 0; used to solve factored equations by setting each factor equal to zero.'),
    ('Solving quadratic equations by factorization', 'Method for solving a quadratic equation: move all terms to one side, factorize, set each factor equal to zero (zero product property), solve and check.'),
    ('Completing the square', 'Method of solving a quadratic equation by adding the square of half the coefficient of the middle term (and its opposite) to rewrite ax² + bx + c = 0 as a perfect square plus constant: (x + b/(2a))² + (4ac − b²)/(4a²) = 0.'),
    ('Quadratic formula', 'The formula x = (−b ± √(b² − 4ac)) / (2a) giving the roots of the quadratic equation ax² + bx + c = 0 (a ≠ 0), derived from completing the square.'),
    ('Discriminant', 'The quantity D = b² − 4ac under the radical sign in the quadratic formula: D > 0 gives two distinct real roots, D = 0 one (repeated) real root, D < 0 no real roots.'),
    ('Sum and product of roots of a quadratic equation', 'If r₁ and r₂ are the roots of ax² + bx + c = 0, then r₁ + r₂ = −b/a and r₁ · r₂ = c/a.'),
    ('Exponential equation', 'An equation in which the variable appears in an exponent, e.g. 2^x = 8; for a > 0, a^x = a^y if and only if x = y, so equations are solved by writing both sides with the same base and equating exponents.'),
    ('Radical equation', 'An equation that contains variables in the radicand (the expression under a radical symbol), e.g. √(3x + 18) = x; solved by isolating the radical, squaring both sides, and checking candidates against the domain.')
ON CONFLICT (name) DO NOTHING;

-- 4. Links.
CREATE TEMP TABLE _math_g9_u3_links (concept_name text, subsection_title text) ON COMMIT DROP;

INSERT INTO _math_g9_u3_links (concept_name, subsection_title) VALUES
    ('Equation', 'Revision on Linear Equation in One Variable'),
    ('Linear equation in one variable', 'Revision on Linear Equation in One Variable'),
    ('Solution of an equation', 'Revision on Linear Equation in One Variable'),
    ('Linear equation in two variables', 'Systems of Linear Equations in Two Variables'),
    ('System of linear equations', 'Systems of Linear Equations in Two Variables'),
    ('Solution of a system of linear equations', 'Solving Systems of Linear Equations in Two Variables Using Tables'),
    ('Solving systems of equations using tables', 'Solving Systems of Linear Equations in Two Variables Using Tables'),
    ('Substitution method', 'Solving Systems of Linear Equations by Substitution'),
    ('Elimination method', 'Solving Systems of Linear Equations by Addition (Elimination) Method'),
    ('Graphical method for systems of linear equations', 'Graphical Method of Solving Systems of Linear Equations'),
    ('Independent system', 'Graphical Method of Solving Systems of Linear Equations'),
    ('Inconsistent system', 'Graphical Method of Solving Systems of Linear Equations'),
    ('Dependent system', 'Graphical Method of Solving Systems of Linear Equations'),
    ('Slope of a line', 'Graphical Method of Solving Systems of Linear Equations'),
    ('Absolute value equation', 'Equations Involving Absolute Value'),
    ('Absolute value', 'Equations Involving Absolute Value'),
    ('Quadratic equation', 'Quadratic Equations'),
    ('Zero product property', 'Quadratic Equations'),
    ('Solving quadratic equations by factorization', 'Quadratic Equations'),
    ('Completing the square', 'Quadratic Equations'),
    ('Quadratic formula', 'Quadratic Equations'),
    ('Discriminant', 'Quadratic Equations'),
    ('Sum and product of roots of a quadratic equation', 'Quadratic Equations'),
    ('Exponential equation', 'Equations Involving Exponents and Radicals'),
    ('Radical equation', 'Equations Involving Exponents and Radicals');

INSERT INTO concept_occurrences (canonical_concept_id, subsection_id)
SELECT cc.id, s.id
FROM _math_g9_u3_links l
JOIN canonical_concepts cc ON cc.name = l.concept_name
JOIN subsections s ON s.title = l.subsection_title
JOIN textbook_units tu ON tu.id = s.unit_id
JOIN subjects subj ON subj.id = tu.subject_id
JOIN grades g ON g.id = tu.grade_id
WHERE subj.name = 'Mathematics' AND g.number = 9 AND tu.unit_number = 3
ON CONFLICT (canonical_concept_id, subsection_id) DO NOTHING;

DO $$
DECLARE expected int; actual int;
BEGIN
    SELECT count(*) INTO expected FROM _math_g9_u3_links;
    SELECT count(*) INTO actual
    FROM _math_g9_u3_links l
    JOIN canonical_concepts cc ON cc.name = l.concept_name
    JOIN subsections s ON s.title = l.subsection_title
    JOIN textbook_units tu ON tu.id = s.unit_id
    JOIN subjects subj ON subj.id = tu.subject_id
    JOIN grades g ON g.id = tu.grade_id
    JOIN concept_occurrences co ON co.canonical_concept_id = cc.id AND co.subsection_id = s.id
    WHERE subj.name = 'Mathematics' AND g.number = 9 AND tu.unit_number = 3;
    IF actual <> expected THEN
        RAISE EXCEPTION 'Mathematics G9 Unit 3 seed 306: expected % links, found % (check subsection titles / concept names)', expected, actual;
    END IF;
END $$;

COMMIT;
