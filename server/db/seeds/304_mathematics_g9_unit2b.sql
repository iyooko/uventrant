-- Seed: Mathematics Grade 9, Unit 2 "The Number System" — part 2 of 2
-- (sections 2.4-2.5, printed pp. 61-95): real numbers, intervals, absolute value,
-- exponents and radicals, accuracy/bounds, scientific notation, rationalization.
-- Unit row already exists (seed 302). Reuses existing canonical_concepts:
-- 'Significant figures', 'Scientific notation', 'Accuracy' (Physics).
-- Safety: aborts (and rolls back) if any link fails to resolve.

BEGIN;

-- 1. Subsections (book headings, first printed page).
INSERT INTO subsections (unit_id, title, page_number, body_read)
SELECT
    (SELECT id FROM textbook_units
     WHERE subject_id = (SELECT id FROM subjects WHERE name = 'Mathematics')
       AND grade_id = (SELECT id FROM grades WHERE number = 9)
       AND unit_number = 2),
    v.title, v.page_number, true
FROM (VALUES
    ('Real Numbers', 61),
    ('Comparing Real Numbers', 62),
    ('Determining Real Numbers Between Two Numbers', 64),
    ('Intervals', 64),
    ('Absolute Values', 68),
    ('Exponents and Radicals', 69),
    ('Operations on Real Numbers', 76),
    ('Limit of Accuracy', 81),
    ('Rounding', 82),
    ('Decimal Place', 83),
    ('Significant Figures', 84),
    ('Accuracy', 85),
    ('Effect of Operation on Accuracy', 88),
    ('Scientific Notation (Standard Notation)', 90),
    ('Rationalization', 93),
    ('Applications', 95)
) AS v(title, page_number)
ON CONFLICT (unit_id, title) DO NOTHING;

-- 2. Canonical concepts (new; 'Significant figures', 'Scientific notation' and
--    'Accuracy' are reused via the links section).
INSERT INTO canonical_concepts (name, description)
VALUES
    ('Real number', 'A number is a real number if and only if it is either a rational number or an irrational number; the set of real numbers R is the union of the sets of rational and irrational numbers, and each real number corresponds to exactly one point on the number line.'),
    ('Trichotomy property', 'For any two real numbers a and b, exactly one of the following is true: a < b, a = b, or a > b.'),
    ('Transitive property of order', 'For any real numbers a, b and c, if a < b and b < c, then a < c.'),
    ('Density of real numbers', 'Between any two real numbers there are infinitely many other real numbers (e.g. averages of pairs of numbers).'),
    ('Interval notation', 'Notation for sets of real numbers between endpoints: [a, b] includes both endpoints, (a, b) excludes them, and the infinity symbols ∞ and −∞ denote unbounded ends; filled/empty circles on the number line show inclusion.'),
    ('Absolute value', 'The absolute value of a real number x, denoted |x|, is x if x ≥ 0 and −x if x < 0; it measures distance from zero (and |a − b| gives the distance between a and b on the number line).'),
    ('Exponential expression', 'An expression of the form a^n (n a positive integer) meaning a multiplied by itself n times, where a is the base and n is the exponent or power; with zero exponent a^0 = 1 (a ≠ 0) and negative exponent a^(−n) = 1/a^n.'),
    ('Laws of exponents', 'For real numbers a, b and positive integers n, m: a^n × a^m = a^(n+m); a^n/a^m = a^(n−m) (a ≠ 0); (a^n)^m = a^(nm); (a × b)^n = a^n × b^n; (a/b)^n = a^n/b^n (b ≠ 0).'),
    ('Fractional exponents (rational exponents)', 'For a real number b and positive integer n > 1, b^(1/n) = n-th root of b (whenever that root is a real number); more generally a^(m/n) = (a^(1/n))^m.'),
    ('Radical expression', 'An expression of the form n-th-root(b), where √ is the radical sign, n is the index and b is the radicand; when the index is not written the radical sign indicates the principal square root.'),
    ('nth root', 'If a^n = b for a positive integer n, then a is an nth root of b (square root for n = 2, cube root for n = 3).'),
    ('Principal nth root', 'For a real number b and integer n > 1, the principal nth root n-th-root(b) is the positive nth root of b if b > 0, the negative nth root if b < 0 and n is odd, and 0 if b = 0.'),
    ('Product rule for radicals', 'For a, b > 0: n-th-root(a) × n-th-root(b) = n-th-root(ab) (e.g. √2 × √3 = √6).'),
    ('Quotient rule for radicals', 'For a, b > 0: n-th-root(a) / n-th-root(b) = n-th-root(a/b) (e.g. √2/√3 = √(2/3)).'),
    ('Simplifying radicals', 'Rewriting radicals in simplest form using a√b = √(a²·b) and √(a²·b) = a√b (e.g. √8 + √2 = 2√2 + √2 = 3√2).'),
    ('Like radicals', 'Radicals that have the same index and the same radicand (e.g. 2√5, −3√5 and √5); only like radicals can be directly added or subtracted, sometimes after simplification.'),
    ('Rounding', 'A type of estimation that replaces a number with the nearest value at a stated level of accuracy: if the digit to the right of the rounding digit is 0-4 the rounding digit stays, if it is 5-9 it rounds up.'),
    ('Decimal places', 'Approximation of a number to a given number of figures after the decimal point (d.p.); 1 d.p. means nearest tenth, 2 d.p. means nearest hundredth.'),
    ('Upper and Lower Bounds', 'The maximum and minimum values that a rounded number could have had before rounding; for a number given to a stated accuracy, add and subtract half the place value (e.g. 10.7 to 1 d.p. lies in 10.65 ≤ x < 10.75).'),
    ('Rationalizing the denominator', 'The technique of transferring a radical expression from the denominator of a fraction to the numerator by multiplying by an equivalent form of 1, giving an equivalent number with a rational denominator.'),
    ('Conjugate of a radical expression', 'For a binomial with radicals, the expression with the opposite sign between its terms; products like (√a − √b)(√a + √b) = a − b are used as rationalizing factors.'),
    ('Closure property', 'A set is closed under an operation when performing that operation on members of the set always gives a member of the set; the real numbers are closed under addition, subtraction, multiplication and division (except by zero).'),
    ('Commutative property', 'For all a, b in R: a + b = b + a and ab = ba.'),
    ('Associative property', 'For all a, b, c in R: (a + b) + c = a + (b + c) and (ab)c = a(bc).'),
    ('Distributive property', 'Multiplication is distributive over addition: a(b + c) = ab + ac and (b + c)a = ba + ca.'),
    ('Additive identity', 'The real number 0 satisfies a + 0 = 0 + a = a for all a in R.'),
    ('Multiplicative identity', 'The real number 1 satisfies a × 1 = 1 × a = a for all a in R.'),
    ('Additive inverse', 'For each a in R there exists −a in R such that a + (−a) = 0; −a is called the additive inverse (opposite) of a.'),
    ('Multiplicative inverse (reciprocal)', 'For each non-zero a in R there exists 1/a in R such that a × (1/a) = 1; 1/a is called the multiplicative inverse or reciprocal of a.')
ON CONFLICT (name) DO NOTHING;

-- 3. Links (including reused concepts 'Significant figures', 'Scientific notation', 'Accuracy').
CREATE TEMP TABLE _math_g9_u2b_links (concept_name text, subsection_title text) ON COMMIT DROP;

INSERT INTO _math_g9_u2b_links (concept_name, subsection_title) VALUES
    ('Real number', 'Real Numbers'),
    ('Trichotomy property', 'Comparing Real Numbers'),
    ('Transitive property of order', 'Comparing Real Numbers'),
    ('Density of real numbers', 'Determining Real Numbers Between Two Numbers'),
    ('Interval notation', 'Intervals'),
    ('Absolute value', 'Absolute Values'),
    ('Exponential expression', 'Exponents and Radicals'),
    ('Laws of exponents', 'Exponents and Radicals'),
    ('Fractional exponents (rational exponents)', 'Exponents and Radicals'),
    ('Radical expression', 'Exponents and Radicals'),
    ('nth root', 'Exponents and Radicals'),
    ('Principal nth root', 'Exponents and Radicals'),
    ('Product rule for radicals', 'Operations on Irrational Numbers'),
    ('Quotient rule for radicals', 'Operations on Irrational Numbers'),
    ('Simplifying radicals', 'Operations on Irrational Numbers'),
    ('Like radicals', 'Exponents and Radicals'),
    ('Closure property', 'Operations on Real Numbers'),
    ('Commutative property', 'Operations on Real Numbers'),
    ('Associative property', 'Operations on Real Numbers'),
    ('Distributive property', 'Operations on Real Numbers'),
    ('Additive identity', 'Operations on Real Numbers'),
    ('Multiplicative identity', 'Operations on Real Numbers'),
    ('Additive inverse', 'Operations on Real Numbers'),
    ('Multiplicative inverse (reciprocal)', 'Operations on Real Numbers'),
    ('Rounding', 'Rounding'),
    ('Decimal places', 'Decimal Place'),
    ('Significant figures', 'Significant Figures'),
    ('Accuracy', 'Limit of Accuracy'),
    ('Upper and Lower Bounds', 'Accuracy'),
    ('Scientific notation', 'Scientific Notation (Standard Notation)'),
    ('Rationalizing the denominator', 'Rationalization'),
    ('Conjugate of a radical expression', 'Rationalization');

INSERT INTO concept_occurrences (canonical_concept_id, subsection_id)
SELECT cc.id, s.id
FROM _math_g9_u2b_links l
JOIN canonical_concepts cc ON cc.name = l.concept_name
JOIN subsections s ON s.title = l.subsection_title
JOIN textbook_units tu ON tu.id = s.unit_id
JOIN subjects subj ON subj.id = tu.subject_id
JOIN grades g ON g.id = tu.grade_id
WHERE subj.name = 'Mathematics' AND g.number = 9 AND tu.unit_number = 2
ON CONFLICT (canonical_concept_id, subsection_id) DO NOTHING;

DO $$
DECLARE expected int; actual int;
BEGIN
    SELECT count(*) INTO expected FROM _math_g9_u2b_links;
    SELECT count(*) INTO actual
    FROM _math_g9_u2b_links l
    JOIN canonical_concepts cc ON cc.name = l.concept_name
    JOIN subsections s ON s.title = l.subsection_title
    JOIN textbook_units tu ON tu.id = s.unit_id
    JOIN subjects subj ON subj.id = tu.subject_id
    JOIN grades g ON g.id = tu.grade_id
    JOIN concept_occurrences co ON co.canonical_concept_id = cc.id AND co.subsection_id = s.id
    WHERE subj.name = 'Mathematics' AND g.number = 9 AND tu.unit_number = 2;
    IF actual <> expected THEN
        RAISE EXCEPTION 'Mathematics G9 Unit 2 part 2 seed 304: expected % links, found % (check subsection titles / concept names)', expected, actual;
    END IF;
END $$;

COMMIT;
