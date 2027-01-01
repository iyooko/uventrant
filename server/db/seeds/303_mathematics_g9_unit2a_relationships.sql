-- Seed: prerequisite graph edges for Mathematics Grade 9, Unit 2 "The Number System",
-- part 1 (sections 2.1-2.3: number theory, rational numbers, irrational numbers).
-- Convention: from_concept = the prerequisite, to_concept = the dependent concept.
-- Requires seed 302 applied. Idempotent.
-- Safety: aborts (and rolls back) if any edge fails to resolve.

BEGIN;

CREATE TEMP TABLE _math_g9_u2a_rel (prereq text, dependent text, rtype text, tier text, notes text) ON COMMIT DROP;

INSERT INTO _math_g9_u2a_rel (prereq, dependent, rtype, tier, notes) VALUES
    ('Natural numbers', 'Integers', 'prerequisite', 'SOURCE_EXPLICIT', 'p.29, natural numbers are integers; figure showing N inside Z'),
    ('Natural numbers', 'Rational number', 'prerequisite', 'SOURCE_EXPLICIT', 'p.45, every natural number is a rational number (figure 2.2)'),
    ('Integers', 'Rational number', 'prerequisite', 'SOURCE_EXPLICIT', 'p.45, every integer is a rational number; Q = {a/b : a, b in Z, b != 0}'),
    ('Rational number', 'Proper fraction', 'prerequisite', 'SOURCE_EXPLICIT', 'p.46, a fraction a/b with a < b is a proper fraction'),
    ('Rational number', 'Improper fraction', 'prerequisite', 'SOURCE_EXPLICIT', 'p.46, a fraction a/b with a >= b is an improper fraction'),
    ('Proper fraction', 'Mixed fraction', 'prerequisite', 'SOURCE_EXPLICIT', 'p.46, a mixed fraction is a whole number plus a proper fraction'),
    ('Relatively prime', 'Lowest form of a fraction', 'prerequisite', 'SOURCE_EXPLICIT', 'p.46, a/b is in simplest (lowest) form if a and b are relatively prime, GCF(a,b) = 1'),
    ('Rational number', 'Terminating decimal', 'prerequisite', 'SOURCE_EXPLICIT', 'p.47-48, dividing numerator by denominator ends with remainder zero gives a terminating decimal'),
    ('Rational number', 'Repeating decimal', 'prerequisite', 'SOURCE_EXPLICIT', 'p.47-48, division that never terminates but repeats gives a repeating decimal'),
    ('Repeating decimal', 'Converting repeating decimals to fractions', 'prerequisite', 'SOURCE_EXPLICIT', 'p.50, the method converts repeating decimals to fraction form'),
    ('Rational number', 'Converting repeating decimals to fractions', 'prerequisite', 'SOURCE_EXPLICIT', 'p.50, goal is to write the decimal as a ratio of two integers'),
    ('Euclid''s division lemma', 'Divisibility', 'prerequisite', 'SOURCE_EXPLICIT', 'p.31, in the division lemma a is divisible by b if the remainder r is zero'),
    ('Divisibility', 'Divisibility tests', 'prerequisite', 'SOURCE_EXPLICIT', 'p.35, divisibility tests check divisibility without performing the division process'),
    ('Factor of a number', 'Multiple of a number', 'prerequisite', 'SOURCE_SUPPORTED', 'p.33, h is a multiple of p exactly when p is a factor of h (h = p x q)'),
    ('Factor of a number', 'Prime number', 'prerequisite', 'SOURCE_EXPLICIT', 'p.33, a prime number has exactly two distinct factors, 1 and itself'),
    ('Factor of a number', 'Composite number', 'prerequisite', 'SOURCE_EXPLICIT', 'p.33, a composite number has more than two factors'),
    ('Prime number', 'Prime factorization', 'prerequisite', 'SOURCE_EXPLICIT', 'p.37, prime factorization expresses a number as a product of primes'),
    ('Composite number', 'Prime factorization', 'prerequisite', 'SOURCE_EXPLICIT', 'p.37, the expression of a composite number as a product of prime numbers'),
    ('Prime factorization', 'Fundamental theorem of arithmetic', 'prerequisite', 'SOURCE_EXPLICIT', 'p.38, every composite number factors into primes and the factorization is unique'),
    ('Factor of a number', 'Greatest common factor', 'prerequisite', 'SOURCE_EXPLICIT', 'p.39-40, GCF is the greatest of the common factors'),
    ('Greatest common factor', 'Product of GCF and LCM', 'prerequisite', 'SOURCE_EXPLICIT', 'p.44, GCF(a,b) x LCM(a,b) = ab'),
    ('Least common multiple', 'Product of GCF and LCM', 'prerequisite', 'SOURCE_EXPLICIT', 'p.44, GCF(a,b) x LCM(a,b) = ab'),
    ('Perfect square', 'Square root', 'prerequisite', 'SOURCE_SUPPORTED', 'p.51-52, perfect squares ground the estimation of square roots like sqrt(2)'),
    ('Square root', 'Irrational number', 'prerequisite', 'SOURCE_EXPLICIT', 'p.54, sqrt(2) is neither terminating nor repeating, hence irrational'),
    ('Perfect square', 'Irrational number', 'prerequisite', 'SOURCE_EXPLICIT', 'p.54, if a is a natural number that is not a perfect square, sqrt(a) is irrational');

INSERT INTO concept_relationships (from_concept_id, to_concept_id, relationship_type, evidence_tier, notes)
SELECT f.id, t.id, r.rtype::relationship_type, r.tier::evidence_tier, r.notes
FROM _math_g9_u2a_rel r
JOIN canonical_concepts f ON f.name = r.prereq
JOIN canonical_concepts t ON t.name = r.dependent
ON CONFLICT (from_concept_id, to_concept_id, relationship_type) DO NOTHING;

DO $$
DECLARE expected int; actual int;
BEGIN
    SELECT count(*) INTO expected FROM _math_g9_u2a_rel;
    SELECT count(*) INTO actual
    FROM _math_g9_u2a_rel r
    JOIN canonical_concepts f ON f.name = r.prereq
    JOIN canonical_concepts t ON t.name = r.dependent
    JOIN concept_relationships cr ON cr.from_concept_id = f.id
        AND cr.to_concept_id = t.id
        AND cr.relationship_type = r.rtype::relationship_type;
    IF actual <> expected THEN
        RAISE EXCEPTION 'Mathematics G9 Unit 2 part 1 seed 303: expected % edges, found % (apply seed 302 first)', expected, actual;
    END IF;
END $$;

COMMIT;
