-- Seed: Mathematics Grade 9, Unit 2 "The Number System" — part 1 of 2
-- (sections 2.1-2.3, printed pp. 27-60): number theory, rational numbers,
-- irrational numbers. Unit row already exists (seed 300). Part 2 is seed 304.
-- Reuses no existing concepts (all new; verified no collisions).
-- Safety: aborts (and rolls back) if any link fails to resolve.

BEGIN;

-- 1. Unit 2 row (Mathematics subject and Grade 9 already exist from seed 300).
INSERT INTO textbook_units (subject_id, grade_id, unit_number, title)
SELECT
    (SELECT id FROM subjects WHERE name = 'Mathematics'),
    (SELECT id FROM grades WHERE number = 9),
    2,
    'The Number System'
ON CONFLICT (subject_id, grade_id, unit_number) DO NOTHING;

UPDATE textbook_units
SET title = 'The Number System'
WHERE subject_id = (SELECT id FROM subjects WHERE name = 'Mathematics')
  AND grade_id = (SELECT id FROM grades WHERE number = 9)
  AND unit_number = 2;

-- 2. Subsections (book headings, first printed page).
INSERT INTO subsections (unit_id, title, page_number, body_read)
SELECT
    (SELECT id FROM textbook_units
     WHERE subject_id = (SELECT id FROM subjects WHERE name = 'Mathematics')
       AND grade_id = (SELECT id FROM grades WHERE number = 9)
       AND unit_number = 2),
    v.title, v.page_number, true
FROM (VALUES
    ('Revision on Natural Numbers and Integers', 28),
    ('Euclid''s Division Lemma', 30),
    ('Prime Numbers and Composite Numbers', 32),
    ('Divisibility Test', 35),
    ('Prime Factorization', 37),
    ('Greatest Common Factor', 39),
    ('Least Common Multiple', 42),
    ('Rational Numbers', 45),
    ('Representation of Rational Numbers by Decimals', 47),
    ('Conversion of Repeating Decimals into Fractions', 50),
    ('Irrational Numbers', 51),
    ('Neither Repeating Nor Terminating Numbers', 51),
    ('Locating Irrational Numbers on the Number Line', 55),
    ('Operations on Irrational Numbers', 57)
) AS v(title, page_number)
ON CONFLICT (unit_id, title) DO NOTHING;

-- 3. Canonical concepts (all new).
INSERT INTO canonical_concepts (name, description)
VALUES
    ('Natural numbers', 'The set of counting numbers N = {1, 2, 3, ...}.'),
    ('Integers', 'The set of whole numbers and their negatives Z = {..., -3, -2, -1, 0, 1, 2, 3, ...}. Every natural number is an integer.'),
    ('Euclid''s division lemma', 'For a non-negative integer a and a positive integer b there exist unique non-negative integers q and r such that a = b × q + r with 0 ≤ r < b (a is the dividend, b the divisor, q the quotient, r the remainder).'),
    ('Divisibility', 'For natural numbers a and b, a is divisible by b if there exists a natural number q such that a = b × q (equivalently, the remainder in the division lemma is zero); b is then a factor or divisor of a.'),
    ('Divisibility tests', 'Rules to check whether a number is divisible by 2, 3, 4, 5, 6, 8, 9 or 10 without actually performing the division, e.g. by 3 (or 9) if the sum of its digits is divisible by 3 (or 9), by 4 if the number formed by its last two digits is divisible by 4.'),
    ('Factor of a number', 'For natural numbers h and p, p is a factor (or divisor) of h if h = p × q for some natural number q; factors of a number are always less than or equal to the number.'),
    ('Multiple of a number', 'For natural numbers h and p, h is a multiple of p if there is a natural number q such that h = p × q.'),
    ('Prime number', 'A natural number that has exactly two distinct factors, namely 1 and itself. 1 is neither prime nor composite; 2 is the only even prime number.'),
    ('Composite number', 'A natural number that has more than two factors.'),
    ('Prime factorization', 'The expression of a composite number as a product of prime numbers (e.g. 72 = 2 × 2 × 2 × 3 × 3), which can be visualized with a factor tree.'),
    ('Fundamental theorem of arithmetic', 'Every composite number can be expressed (factored) as a product of primes, and this factorization is unique, apart from the order in which the prime factors occur.'),
    ('Greatest common factor', 'The Greatest Common Factor (GCF) or Highest Common Factor (HCF) of two or more natural numbers is the greatest natural number among their common factors; it can be found by listing factors (Venn diagram method) or as the product of common prime factors with the least powers.'),
    ('Least common multiple', 'For natural numbers a and b, the Least Common Multiple LCM(a, b) is the smallest multiple of both a and b; it can be found by the intersection (listing) method or as the product of all prime factors with the highest powers.'),
    ('Relatively prime', 'Two or more natural numbers whose GCF is 1 are called relatively prime.'),
    ('Product of GCF and LCM', 'For any two natural numbers a and b, GCF(a, b) × LCM(a, b) = a × b.'),
    ('Rational number', 'Any number that can be written in the form a/b where a and b are integers and b ≠ 0; the set of rational numbers is Q = {a/b : a, b ∈ Z and b ≠ 0}. Every natural number and every integer is a rational number.'),
    ('Proper fraction', 'A fraction a/b (with b ≠ 0) where a < b.'),
    ('Improper fraction', 'A fraction a/b (with b ≠ 0) where a ≥ b.'),
    ('Mixed fraction', 'A number written as a whole number together with a proper fraction, y = c + a/b where c is an integer and a/b is a proper fraction.'),
    ('Lowest form of a fraction', 'A fraction a/b is in simplest (lowest) form if a and b are relatively prime, i.e. GCF(a, b) = 1.'),
    ('Terminating decimal', 'A decimal representation in which the division process ends when a remainder of zero is obtained.'),
    ('Repeating decimal', 'A decimal representation in which the division process does not terminate but repeats, as the remainder never becomes zero; the repeating digit(s) are marked with bar notation.'),
    ('Number line', 'A line on which every real number corresponds to exactly one point, used to locate and compare numbers.'),
    ('Converting repeating decimals to fractions', 'The method of writing a repeating decimal as a ratio of two integers: let d be the decimal, multiply d by a power of 10 so the repeating parts align, subtract, and solve for d (e.g. if d = 0.555... then 10d − d = 5, so d = 5/9).'),
    ('Perfect square', 'A number that can be expressed as a product of two equal integers, e.g. 1, 4, 9 since 1 = 1², 4 = 2², 9 = 3².'),
    ('Square root', 'A square root of a number x is a number y such that y² = x; the radical sign √ denotes the principal (non-negative) square root.'),
    ('Irrational number', 'A decimal number that is neither terminating nor repeating, e.g. √2, π. If a is a natural number that is not a perfect square, then √a is irrational; the set of irrational numbers is not closed under addition, subtraction, multiplication or division.')
ON CONFLICT (name) DO NOTHING;

-- 4. Links.
CREATE TEMP TABLE _math_g9_u2a_links (concept_name text, subsection_title text) ON COMMIT DROP;

INSERT INTO _math_g9_u2a_links (concept_name, subsection_title) VALUES
    ('Natural numbers', 'Revision on Natural Numbers and Integers'),
    ('Integers', 'Revision on Natural Numbers and Integers'),
    ('Euclid''s division lemma', 'Euclid''s Division Lemma'),
    ('Divisibility', 'Euclid''s Division Lemma'),
    ('Divisibility tests', 'Divisibility Test'),
    ('Factor of a number', 'Prime Numbers and Composite Numbers'),
    ('Multiple of a number', 'Prime Numbers and Composite Numbers'),
    ('Prime number', 'Prime Numbers and Composite Numbers'),
    ('Composite number', 'Prime Numbers and Composite Numbers'),
    ('Prime factorization', 'Prime Factorization'),
    ('Fundamental theorem of arithmetic', 'Prime Factorization'),
    ('Greatest common factor', 'Greatest Common Factor'),
    ('Relatively prime', 'Greatest Common Factor'),
    ('Least common multiple', 'Least Common Multiple'),
    ('Product of GCF and LCM', 'Least Common Multiple'),
    ('Rational number', 'Rational Numbers'),
    ('Proper fraction', 'Rational Numbers'),
    ('Improper fraction', 'Rational Numbers'),
    ('Mixed fraction', 'Rational Numbers'),
    ('Lowest form of a fraction', 'Rational Numbers'),
    ('Terminating decimal', 'Representation of Rational Numbers by Decimals'),
    ('Repeating decimal', 'Representation of Rational Numbers by Decimals'),
    ('Number line', 'Representation of Rational Numbers by Decimals'),
    ('Converting repeating decimals to fractions', 'Conversion of Repeating Decimals into Fractions'),
    ('Perfect square', 'Neither Repeating Nor Terminating Numbers'),
    ('Square root', 'Neither Repeating Nor Terminating Numbers'),
    ('Irrational number', 'Irrational Numbers');

INSERT INTO concept_occurrences (canonical_concept_id, subsection_id)
SELECT cc.id, s.id
FROM _math_g9_u2a_links l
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
    SELECT count(*) INTO expected FROM _math_g9_u2a_links;
    SELECT count(*) INTO actual
    FROM _math_g9_u2a_links l
    JOIN canonical_concepts cc ON cc.name = l.concept_name
    JOIN subsections s ON s.title = l.subsection_title
    JOIN textbook_units tu ON tu.id = s.unit_id
    JOIN subjects subj ON subj.id = tu.subject_id
    JOIN grades g ON g.id = tu.grade_id
    JOIN concept_occurrences co ON co.canonical_concept_id = cc.id AND co.subsection_id = s.id
    WHERE subj.name = 'Mathematics' AND g.number = 9 AND tu.unit_number = 2;
    IF actual <> expected THEN
        RAISE EXCEPTION 'Mathematics G9 Unit 2 part 1 seed 302: expected % links, found % (check subsection titles / concept names)', expected, actual;
    END IF;
END $$;

COMMIT;
