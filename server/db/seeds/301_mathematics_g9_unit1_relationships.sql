-- Seed: prerequisite graph edges for Mathematics Grade 9, Unit 1 "Further on Sets".
-- Convention: from_concept = the prerequisite, to_concept = the dependent concept.
-- Tiers follow migration 002: SOURCE_EXPLICIT / SOURCE_SUPPORTED / PEDAGOGICAL_INFERENCE / UNRESOLVED.
-- Requires seed 300 applied. Idempotent.
-- Safety: aborts (and rolls back) if any edge fails to resolve.

BEGIN;

CREATE TEMP TABLE _math_g9_u1_rel (prereq text, dependent text, rtype text, tier text, notes text) ON COMMIT DROP;

INSERT INTO _math_g9_u1_rel (prereq, dependent, rtype, tier, notes) VALUES
    ('Set', 'Element of a set', 'prerequisite', 'SOURCE_EXPLICIT', 'p.2, a set is a collection of objects or elements; members are determined by well-definedness'),
    ('Set', 'Verbal description of a set', 'prerequisite', 'SOURCE_EXPLICIT', 'p.4, sets can be described in statement form (in words)'),
    ('Set', 'Complete listing method (roster method)', 'prerequisite', 'SOURCE_EXPLICIT', 'p.4, all elements of the set are listed within set braces'),
    ('Set', 'Partial listing method', 'prerequisite', 'SOURCE_SUPPORTED', 'p.5, a few elements are listed to describe the set when full listing is impractical'),
    ('Set', 'Set-builder notation', 'prerequisite', 'SOURCE_EXPLICIT', 'p.5, the set is described by a property its members must satisfy'),
    ('Element of a set', 'Set-builder notation', 'prerequisite', 'SOURCE_SUPPORTED', 'p.5-6, builder form uses membership of the representative x, e.g. {x | x ∈ N}'),
    ('Set', 'Empty set', 'prerequisite', 'SOURCE_EXPLICIT', 'p.7, a set which does not contain any element is an empty set'),
    ('Set', 'Finite set', 'prerequisite', 'SOURCE_EXPLICIT', 'p.7, a set which consists of a definite number of elements is a finite set'),
    ('Finite set', 'Infinite set', 'prerequisite', 'SOURCE_EXPLICIT', 'p.7, a set which is not finite is called an infinite set'),
    ('Finite set', 'Cardinality of a set', 'prerequisite', 'SOURCE_EXPLICIT', 'p.8, a finite set has a definite number of elements, denoted n(A)'),
    ('Cardinality of a set', 'Equivalent sets', 'prerequisite', 'SOURCE_EXPLICIT', 'p.8, two finite sets are equivalent iff they have equal number of elements n(A) = n(B)'),
    ('One-to-one correspondence', 'Equivalent sets', 'prerequisite', 'SOURCE_EXPLICIT', 'p.8, sets are equivalent if there is a one-to-one correspondence between them'),
    ('Element of a set', 'Equal sets', 'prerequisite', 'SOURCE_EXPLICIT', 'p.8, sets are equal iff they have exactly the same (identical) elements'),
    ('Element of a set', 'Subset', 'prerequisite', 'SOURCE_EXPLICIT', 'p.10, A ⊆ B if every element of A is also an element of B'),
    ('Empty set', 'Subset', 'prerequisite', 'SOURCE_EXPLICIT', 'p.10, empty set is a subset of every set'),
    ('Subset', 'Proper subset', 'prerequisite', 'SOURCE_EXPLICIT', 'p.10, A ⊂ B if A ⊆ B and A ≠ B'),
    ('Subset', 'Number of subsets of a finite set', 'prerequisite', 'SOURCE_EXPLICIT', 'p.10, if A is finite with n elements the number of subsets is 2^n'),
    ('Subset', 'Superset', 'prerequisite', 'SOURCE_EXPLICIT', 'p.11, if A ⊆ B, conversely B is a superset of A written B ⊃ A'),
    ('Subset', 'Complement of a set', 'prerequisite', 'SOURCE_EXPLICIT', 'p.15, let A be a subset of universal set U; A′ is the set of elements of U not in A'),
    ('Universal set', 'Complement of a set', 'prerequisite', 'SOURCE_EXPLICIT', 'p.15, A′ = {x | x ∈ U and x ∉ A} depends on the universal set'),
    ('Universal set', 'Venn diagram', 'prerequisite', 'SOURCE_EXPLICIT', 'p.12-13, in a Venn diagram the rectangle represents the universal set'),
    ('Set', 'Set operations', 'prerequisite', 'SOURCE_EXPLICIT', 'p.12, set operations are ways to create new sets from already defined sets'),
    ('Set', 'Union of sets', 'prerequisite', 'SOURCE_EXPLICIT', 'p.13, A ∪ B is the set of all elements in A or in B'),
    ('Set', 'Intersection of sets', 'prerequisite', 'SOURCE_EXPLICIT', 'p.13, A ∩ B is the set of all elements in both A and B'),
    ('Intersection of sets', 'Disjoint sets', 'prerequisite', 'SOURCE_EXPLICIT', 'p.13, two sets are disjoint if A ∩ B = ∅'),
    ('Intersection of sets', 'Identity laws of set operations', 'prerequisite', 'SOURCE_EXPLICIT', 'p.14, laws of ∅ and U stated for intersection: ∅ ∩ A = ∅, U ∩ A = A'),
    ('Intersection of sets', 'Commutative law of set operations', 'prerequisite', 'SOURCE_EXPLICIT', 'p.14, commutative law stated for intersection: A ∩ B = B ∩ A'),
    ('Intersection of sets', 'Associative law of set operations', 'prerequisite', 'SOURCE_EXPLICIT', 'p.14, associative law stated for intersection: (A ∩ B) ∩ C = A ∩ (B ∩ C)'),
    ('Union of sets', 'De Morgan''s laws', 'prerequisite', 'SOURCE_EXPLICIT', 'p.15-16, (A ∪ B)′ = A′ ∩ B′'),
    ('Intersection of sets', 'De Morgan''s laws', 'prerequisite', 'SOURCE_EXPLICIT', 'p.16, (A ∩ B)′ = A′ ∪ B′'),
    ('Complement of a set', 'De Morgan''s laws', 'prerequisite', 'SOURCE_EXPLICIT', 'p.15-16, De Morgan''s laws relate the complement of unions and intersections'),
    ('Intersection of sets', 'Difference of sets', 'prerequisite', 'SOURCE_EXPLICIT', 'p.17, Theorem 1.1: A − B = A ∩ B′'),
    ('Complement of a set', 'Difference of sets', 'prerequisite', 'SOURCE_EXPLICIT', 'p.17, Theorem 1.1: A − B = A ∩ B′ and A′ = U − A'),
    ('Venn diagram', 'Difference of sets', 'prerequisite', 'SOURCE_SUPPORTED', 'p.16-17, examples compute A − B and B − A from shaded Venn diagrams'),
    ('Difference of sets', 'Symmetric difference of sets', 'prerequisite', 'SOURCE_EXPLICIT', 'p.18, A∆B = (A\B) ∪ (B\A) uses set differences'),
    ('Union of sets', 'Symmetric difference of sets', 'prerequisite', 'SOURCE_EXPLICIT', 'p.18, A∆B = (A ∪ B)\(A ∩ B)'),
    ('Intersection of sets', 'Symmetric difference of sets', 'prerequisite', 'SOURCE_EXPLICIT', 'p.18, A∆B = (A ∪ B)\(A ∩ B)'),
    ('Ordered pair', 'Cartesian product of sets', 'prerequisite', 'SOURCE_EXPLICIT', 'p.19, A × B is the set of all ordered pairs (a, b) with a ∈ A and b ∈ B'),
    ('Set', 'Cartesian product of sets', 'prerequisite', 'SOURCE_EXPLICIT', 'p.19, the Cartesian product is a set formed from two sets'),
    ('Cardinality of a set', 'Inclusion-exclusion principle for two sets', 'prerequisite', 'SOURCE_EXPLICIT', 'p.20, formula n(A ∪ B) = n(A) + n(B) − n(A ∩ B) counts elements'),
    ('Union of sets', 'Inclusion-exclusion principle for two sets', 'prerequisite', 'SOURCE_EXPLICIT', 'p.20, the formula counts the number of elements of a union'),
    ('Intersection of sets', 'Inclusion-exclusion principle for two sets', 'prerequisite', 'SOURCE_EXPLICIT', 'p.20, the formula subtracts n(A ∩ B)');

INSERT INTO concept_relationships (from_concept_id, to_concept_id, relationship_type, evidence_tier, notes)
SELECT f.id, t.id, r.rtype::relationship_type, r.tier::evidence_tier, r.notes
FROM _math_g9_u1_rel r
JOIN canonical_concepts f ON f.name = r.prereq
JOIN canonical_concepts t ON t.name = r.dependent
ON CONFLICT (from_concept_id, to_concept_id, relationship_type) DO NOTHING;

DO $$
DECLARE expected int; actual int;
BEGIN
    SELECT count(*) INTO expected FROM _math_g9_u1_rel;
    SELECT count(*) INTO actual
    FROM _math_g9_u1_rel r
    JOIN canonical_concepts f ON f.name = r.prereq
    JOIN canonical_concepts t ON t.name = r.dependent
    JOIN concept_relationships cr ON cr.from_concept_id = f.id
        AND cr.to_concept_id = t.id
        AND cr.relationship_type = r.rtype::relationship_type;
    IF actual <> expected THEN
        RAISE EXCEPTION 'Mathematics G9 Unit 1 seed 301: expected % edges, found % (apply seed 300 first)', expected, actual;
    END IF;
END $$;

COMMIT;
