-- Seed: prerequisite graph edges for Mathematics Grade 9, Unit 2 "The Number System",
-- part 2 (sections 2.4-2.5: real numbers, exponents and radicals, accuracy,
-- scientific notation, rationalization) plus cross-part edges from part 1 concepts.
-- Convention: from_concept = the prerequisite, to_concept = the dependent concept.
-- Requires seeds 302 and 304 applied. Idempotent.
-- Safety: aborts (and rolls back) if any edge fails to resolve.

BEGIN;

CREATE TEMP TABLE _math_g9_u2b_rel (prereq text, dependent text, rtype text, tier text, notes text) ON COMMIT DROP;

INSERT INTO _math_g9_u2b_rel (prereq, dependent, rtype, tier, notes) VALUES
    ('Rational number', 'Real number', 'prerequisite', 'SOURCE_EXPLICIT', 'p.61-62, R = {x : x is rational or x is irrational}'),
    ('Irrational number', 'Real number', 'prerequisite', 'SOURCE_EXPLICIT', 'p.61-62, R is the union of the rational and irrational numbers'),
    ('Real number', 'Trichotomy property', 'prerequisite', 'SOURCE_EXPLICIT', 'p.62, for any two real numbers a < b, a = b or a > b (trichotomy)'),
    ('Real number', 'Transitive property of order', 'prerequisite', 'SOURCE_EXPLICIT', 'p.62, if a < b and b < c then a < c for real numbers'),
    ('Real number', 'Density of real numbers', 'prerequisite', 'SOURCE_EXPLICIT', 'p.64, there are infinitely many real numbers between two real numbers'),
    ('Number line', 'Density of real numbers', 'prerequisite', 'SOURCE_SUPPORTED', 'p.62-64, one-to-one correspondence between points and reals grounds density'),
    ('Real number', 'Interval notation', 'prerequisite', 'SOURCE_EXPLICIT', 'p.64-65, a real interval is a set containing all real numbers between two numbers'),
    ('Number line', 'Interval notation', 'prerequisite', 'SOURCE_SUPPORTED', 'p.65-67, intervals are represented by filled/empty circles on the number line'),
    ('Real number', 'Absolute value', 'prerequisite', 'SOURCE_EXPLICIT', 'p.68, |x| = x if x >= 0, -x if x < 0 for real x'),
    ('Exponential expression', 'Laws of exponents', 'prerequisite', 'SOURCE_EXPLICIT', 'p.73, laws of exponents govern products, quotients and powers of exponential expressions'),
    ('Exponential expression', 'Fractional exponents (rational exponents)', 'prerequisite', 'SOURCE_EXPLICIT', 'p.71-72, b^(1/n) = n-th root of b'),
    ('nth root', 'Fractional exponents (rational exponents)', 'prerequisite', 'SOURCE_EXPLICIT', 'p.71-72, definition 2.12 equates b^(1/n) with the n-th root of b'),
    ('nth root', 'Principal nth root', 'prerequisite', 'SOURCE_EXPLICIT', 'p.71, definition 2.11 defines the principal n-th root n-th-root(b)'),
    ('nth root', 'Radical expression', 'prerequisite', 'SOURCE_EXPLICIT', 'p.71, radical expression n-th-root(b) with radical sign, index n and radicand b'),
    ('Square root', 'nth root', 'prerequisite', 'SOURCE_SUPPORTED', 'p.71, definition 2.10 generalizes square and cube roots to the n-th root'),
    ('Square root', 'Radical expression', 'prerequisite', 'SOURCE_EXPLICIT', 'p.52, the radical sign is introduced for square roots'),
    ('Product rule for radicals', 'Simplifying radicals', 'prerequisite', 'SOURCE_EXPLICIT', 'p.59-60 and p.74, sqrt(a^2 b) = a sqrt(b) follows from the product rule for radicals'),
    ('Perfect square', 'Simplifying radicals', 'prerequisite', 'SOURCE_EXPLICIT', 'p.74, sqrt(50) = sqrt(25 x 2) = 5 sqrt(2) extracts the perfect-square factor'),
    ('Multiplicative identity', 'Rationalizing the denominator', 'prerequisite', 'SOURCE_EXPLICIT', 'p.93, the rationalizing factor is equivalent to 1 (multiplicative identity)'),
    ('Irrational number', 'Rationalizing the denominator', 'prerequisite', 'SOURCE_EXPLICIT', 'p.93, used whenever the denominator of a ratio is irrational'),
    ('Conjugate of a radical expression', 'Rationalizing the denominator', 'prerequisite', 'SOURCE_EXPLICIT', 'p.94, table 2.3 lists conjugate rationalizing factors, e.g. (sqrt(a)-sqrt(b))(sqrt(a)+sqrt(b)) = a-b'),
    ('Real number', 'Closure property', 'prerequisite', 'SOURCE_EXPLICIT', 'p.79, R is closed under addition and multiplication'),
    ('Real number', 'Commutative property', 'prerequisite', 'SOURCE_EXPLICIT', 'p.79-80, addition and multiplication are commutative in R'),
    ('Real number', 'Associative property', 'prerequisite', 'SOURCE_EXPLICIT', 'p.80, addition and multiplication are associative in R'),
    ('Real number', 'Distributive property', 'prerequisite', 'SOURCE_EXPLICIT', 'p.80, multiplication is distributive over addition in R'),
    ('Real number', 'Additive identity', 'prerequisite', 'SOURCE_EXPLICIT', 'p.80, a + 0 = 0 + a = a'),
    ('Real number', 'Multiplicative identity', 'prerequisite', 'SOURCE_EXPLICIT', 'p.80, a x 1 = 1 x a = a'),
    ('Real number', 'Additive inverse', 'prerequisite', 'SOURCE_EXPLICIT', 'p.80, a + (-a) = 0 for each a in R'),
    ('Real number', 'Multiplicative inverse (reciprocal)', 'prerequisite', 'SOURCE_EXPLICIT', 'p.80, a x (1/a) = 1 for each non-zero a in R'),
    ('Rounding', 'Decimal places', 'prerequisite', 'SOURCE_SUPPORTED', 'p.83-84, approximating to d.p. applies the rounding rules'),
    ('Rounding', 'Upper and Lower Bounds', 'prerequisite', 'SOURCE_EXPLICIT', 'p.86, bounds are the maximum and minimum values a number could have had before rounding'),
    ('Decimal places', 'Upper and Lower Bounds', 'prerequisite', 'SOURCE_SUPPORTED', 'p.87, bounds are found from the place value of the stated accuracy (e.g. 1 d.p.)'),
    ('Exponential expression', 'Scientific notation', 'prerequisite', 'SOURCE_SUPPORTED', 'p.90-91, a x 10^n form uses powers of ten'),
    ('Laws of exponents', 'Scientific notation', 'prerequisite', 'SOURCE_SUPPORTED', 'p.92, computing products and quotients of numbers in scientific notation uses the laws of exponents');

INSERT INTO concept_relationships (from_concept_id, to_concept_id, relationship_type, evidence_tier, notes)
SELECT f.id, t.id, r.rtype::relationship_type, r.tier::evidence_tier, r.notes
FROM _math_g9_u2b_rel r
JOIN canonical_concepts f ON f.name = r.prereq
JOIN canonical_concepts t ON t.name = r.dependent
ON CONFLICT (from_concept_id, to_concept_id, relationship_type) DO NOTHING;

DO $$
DECLARE expected int; actual int;
BEGIN
    SELECT count(*) INTO expected FROM _math_g9_u2b_rel;
    SELECT count(*) INTO actual
    FROM _math_g9_u2b_rel r
    JOIN canonical_concepts f ON f.name = r.prereq
    JOIN canonical_concepts t ON t.name = r.dependent
    JOIN concept_relationships cr ON cr.from_concept_id = f.id
        AND cr.to_concept_id = t.id
        AND cr.relationship_type = r.rtype::relationship_type;
    IF actual <> expected THEN
        RAISE EXCEPTION 'Mathematics G9 Unit 2 part 2 seed 305: expected % edges, found % (apply seeds 302 and 304 first)', expected, actual;
    END IF;
END $$;

COMMIT;
