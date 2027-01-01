-- Seed: Mathematics Grade 9, Unit 4 "Solving Inequalities" (printed pp. 151-184, PDF 162-195).
-- Sections 4.1-4.5. Unit row inserted. NO concept reuse from Physics — only concepts
-- actually present in the Unit 4 body text are included.
-- Safety: aborts (and rolls back) if any link fails to resolve.

BEGIN;

-- 1. Unit 4 row (Mathematics subject and Grade 9 already exist from seed 300).
INSERT INTO textbook_units (subject_id, grade_id, unit_number, title)
SELECT
    (SELECT id FROM subjects WHERE name = 'Mathematics'),
    (SELECT id FROM grades WHERE number = 9),
    4,
    'Solving Inequalities'
ON CONFLICT (subject_id, grade_id, unit_number) DO NOTHING;

UPDATE textbook_units
SET title = 'Solving Inequalities'
WHERE subject_id = (SELECT id FROM subjects WHERE name = 'Mathematics')
  AND grade_id = (SELECT id FROM grades WHERE number = 9)
  AND unit_number = 4;

-- 2. Subsections (book headings, first printed page).
INSERT INTO subsections (unit_id, title, page_number, body_read)
SELECT
    (SELECT id FROM textbook_units
     WHERE subject_id = (SELECT id FROM subjects WHERE name = 'Mathematics')
       AND grade_id = (SELECT id FROM grades WHERE number = 9)
       AND unit_number = 4),
    v.title, v.page_number, true
FROM (VALUES
    ('Revision on Linear Inequalities in One Variable', 151),
    ('Systems of Linear Inequalities in Two Variables', 157),
    ('Inequalities Involving Absolute Value', 166),
    ('Quadratic Inequalities', 171),
    ('Applications of Inequalities', 176)
) AS v(title, page_number)
ON CONFLICT (unit_id, title) DO NOTHING;

-- 3. Canonical concepts (all new; verified no name collisions with existing 739 concepts).
-- Only concepts explicitly present in the Unit 4 body text are included.
-- Unit-opener vocabulary words (discriminant, quadratic equation, complete listing, linear equation)
-- that do NOT appear in the body are EXCLUDED.
INSERT INTO canonical_concepts (name, description)
VALUES
    -- 4.1 Revision on Linear Inequalities in One Variable
    ('Inequality', 'A mathematical sentence connecting an expression to a value, variable, or another expression with an inequality sign (<, ≤, >, or ≥).'),
    ('Linear inequality in one variable', 'An inequality of the form ax + b < 0, ax + b ≤ 0, ax + b > 0, or ax + b ≥ 0 where a ≠ 0 and a, b are real numbers.'),
    ('Properties of inequalities', 'Rules for manipulating inequalities: adding/subtracting the same number preserves the inequality; multiplying/dividing by a positive number preserves the inequality; multiplying/dividing by a negative number reverses the inequality sign.'),
    ('Solution of an inequality', 'A value or set of values that makes the inequality true when substituted for the variable.'),
    ('Solution set', 'The set of all solutions of an inequality.'),
    ('Interval', 'A set of real numbers between two endpoints. Types: open interval (a, b) = {x | a < x < b}, closed interval [a, b] = {x | a ≤ x ≤ b}, half-open intervals [a, b) and (a, b].'),
    ('Open interval', 'An interval (a, b) that does not include its endpoints; a < x < b.'),
    ('Closed interval', 'An interval [a, b] that includes both endpoints; a ≤ x ≤ b.'),
    ('Half-open interval', 'An interval that includes one endpoint but not the other: [a, b) or (a, b].'),
    ('Infinite interval', 'An interval extending to infinity: (−∞, a), (−∞, a], (a, ∞), [a, ∞), or (−∞, ∞) = R.'),
    ('Number line representation of inequality', 'Graphing the solution set of an inequality on a number line using open dots for strict inequalities (<, >) and closed dots for non-strict inequalities (≤, ≥).'),
    ('Boundary point', 'The endpoint of an interval that separates the solution region from the non-solution region on a number line.'),

    -- 4.2 Systems of Linear Inequalities in Two Variables
    ('Linear inequality in two variables', 'An inequality of the form ax + by < c, ax + by ≤ c, ax + by > c, or ax + by ≥ c where a, b are not both zero.'),
    ('Boundary line', 'The line corresponding to the equality form of a linear inequality in two variables (ax + by = c); solid for ≤ or ≥, dashed for < or >.'),
    ('Test point method', 'Choosing a point not on the boundary line and substituting into the inequality to determine which side of the line to shade.'),
    ('Half-plane', 'The region on one side of a boundary line that satisfies a linear inequality in two variables.'),
    ('System of linear inequalities in two variables', 'A set of two or more linear inequalities in the same variables; the solution is the intersection of the individual solution half-planes.'),
    ('Solution region', 'The overlap (intersection) of the shaded regions of all inequalities in a system; the set of all points that satisfy every inequality in the system.'),

    -- 4.3 Inequalities Involving Absolute Value
    ('Absolute value inequality', 'An inequality involving an absolute value expression, e.g. |x − a| < b, |x − a| ≤ b, |x − a| > b, |x − a| ≥ b.'),
    ('Absolute value inequality with less than', 'For c > 0, |k| < c is equivalent to −c < k < c; |k| ≤ c is equivalent to −c ≤ k ≤ c.'),
    ('Absolute value inequality with greater than', 'For c > 0, |k| > c is equivalent to k < −c or k > c; |k| ≥ c is equivalent to k ≤ −c or k ≥ c.'),
    ('Special case absolute value less than zero', '|k| < 0 has no solution since absolute value is always non-negative.'),
    ('Special case absolute value less than or equal zero', '|k| ≤ 0 has exactly one solution: the value that makes k = 0.'),
    ('Special case absolute value greater than negative', '|k| > c for c < 0 is true for all real numbers; |k| ≥ c for c < 0 is true for all real numbers.'),

    -- 4.4 Quadratic Inequalities
    ('Quadratic inequality', 'An inequality of the form ax^2 + bx + c < 0, ax^2 + bx + c ≤ 0, ax^2 + bx + c > 0, or ax^2 + bx + c ≥ 0 where a ≠ 0 and a, b, c ∈ R.'),
    ('Product property for inequalities', 'For real numbers m and n: mn > 0 iff (m > 0 and n > 0) or (m < 0 and n < 0); mn < 0 iff (m > 0 and n < 0) or (m < 0 and n > 0); mn ≥ 0 and mn ≤ 0 extend similarly.'),
    ('Solving quadratic inequality by product rule', 'Factor the quadratic, find the roots, then use the product property to determine intervals where the inequality holds.'),
    ('Sign chart', 'A table or number line display showing the sign of each factor of a factorable expression in each interval determined by its roots; used to solve inequalities.'),
    ('Key point (sign chart)', 'A root of a factor in a sign chart; divides the number line into intervals for sign analysis.'),
    ('Solving quadratic inequality by sign chart', 'Factor the expression, list key points, determine the sign of each factor in each interval, and find where the product has the required sign.'),

    -- 4.5 Applications of Inequalities
    ('Compound inequality', 'Two or more inequalities joined by "and" or "or"; "and" means intersection (both must hold), "or" means union (at least one holds).'),
    ('Application of inequality', 'Using inequalities to model real-world situations such as budget constraints, speed limits, measurement tolerances, or geometric constraints.')
ON CONFLICT (name) DO NOTHING;

-- 4. Links.
CREATE TEMP TABLE _math_g9_u4_links (concept_name text, subsection_title text) ON COMMIT DROP;

INSERT INTO _math_g9_u4_links (concept_name, subsection_title) VALUES
    -- 4.1 Revision on Linear Inequalities in One Variable
    ('Inequality', 'Revision on Linear Inequalities in One Variable'),
    ('Linear inequality in one variable', 'Revision on Linear Inequalities in One Variable'),
    ('Properties of inequalities', 'Revision on Linear Inequalities in One Variable'),
    ('Solution of an inequality', 'Revision on Linear Inequalities in One Variable'),
    ('Solution set', 'Revision on Linear Inequalities in One Variable'),
    ('Interval', 'Revision on Linear Inequalities in One Variable'),
    ('Open interval', 'Revision on Linear Inequalities in One Variable'),
    ('Closed interval', 'Revision on Linear Inequalities in One Variable'),
    ('Half-open interval', 'Revision on Linear Inequalities in One Variable'),
    ('Infinite interval', 'Revision on Linear Inequalities in One Variable'),
    ('Number line representation of inequality', 'Revision on Linear Inequalities in One Variable'),
    ('Boundary point', 'Revision on Linear Inequalities in One Variable'),
    -- 4.2 Systems of Linear Inequalities in Two Variables
    ('Linear inequality in two variables', 'Systems of Linear Inequalities in Two Variables'),
    ('Boundary line', 'Systems of Linear Inequalities in Two Variables'),
    ('Test point method', 'Systems of Linear Inequalities in Two Variables'),
    ('Half-plane', 'Systems of Linear Inequalities in Two Variables'),
    ('System of linear inequalities in two variables', 'Systems of Linear Inequalities in Two Variables'),
    ('Solution region', 'Systems of Linear Inequalities in Two Variables'),
    -- 4.3 Inequalities Involving Absolute Value
    ('Absolute value inequality', 'Inequalities Involving Absolute Value'),
    ('Absolute value inequality with less than', 'Inequalities Involving Absolute Value'),
    ('Absolute value inequality with greater than', 'Inequalities Involving Absolute Value'),
    ('Special case absolute value less than zero', 'Inequalities Involving Absolute Value'),
    ('Special case absolute value less than or equal zero', 'Inequalities Involving Absolute Value'),
    ('Special case absolute value greater than negative', 'Inequalities Involving Absolute Value'),
    -- 4.4 Quadratic Inequalities
    ('Quadratic inequality', 'Quadratic Inequalities'),
    ('Product property for inequalities', 'Quadratic Inequalities'),
    ('Solving quadratic inequality by product rule', 'Quadratic Inequalities'),
    ('Sign chart', 'Quadratic Inequalities'),
    ('Key point (sign chart)', 'Quadratic Inequalities'),
    ('Solving quadratic inequality by sign chart', 'Quadratic Inequalities'),
    -- 4.5 Applications of Inequalities
    ('Compound inequality', 'Applications of Inequalities'),
    ('Application of inequality', 'Applications of Inequalities');

INSERT INTO concept_occurrences (canonical_concept_id, subsection_id)
SELECT cc.id, s.id
FROM _math_g9_u4_links l
JOIN canonical_concepts cc ON cc.name = l.concept_name
JOIN subsections s ON s.title = l.subsection_title
JOIN textbook_units tu ON tu.id = s.unit_id
JOIN subjects subj ON subj.id = tu.subject_id
JOIN grades g ON g.id = tu.grade_id
WHERE subj.name = 'Mathematics' AND g.number = 9 AND tu.unit_number = 4
ON CONFLICT (canonical_concept_id, subsection_id) DO NOTHING;

DO $$
DECLARE expected int; actual int;
BEGIN
    SELECT count(*) INTO expected FROM _math_g9_u4_links;
    SELECT count(*) INTO actual
    FROM _math_g9_u4_links l
    JOIN canonical_concepts cc ON cc.name = l.concept_name
    JOIN subsections s ON s.title = l.subsection_title
    JOIN textbook_units tu ON tu.id = s.unit_id
    JOIN subjects subj ON subj.id = tu.subject_id
    JOIN grades g ON g.id = tu.grade_id
    JOIN concept_occurrences co ON co.canonical_concept_id = cc.id AND co.subsection_id = s.id
    WHERE subj.name = 'Mathematics' AND g.number = 9 AND tu.unit_number = 4;
    IF actual <> expected THEN
        RAISE EXCEPTION 'Mathematics G9 Unit 4 seed 308: expected % links, found % (check subsection titles / concept names)', expected, actual;
    END IF;
END $$;

COMMIT;