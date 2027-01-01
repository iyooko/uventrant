-- Seed: Mathematics Grade 9, Unit 1 "Further on Sets" (printed pp. 1-26, PDF 12-37).
-- Sections 1.1-1.5. Inserts Mathematics into subjects (idempotent). Reuses existing
-- Grade 9 (number = 9). No canonical_concepts existed for set theory; all new here.
-- Excludes people, history, worked examples and word problems.
-- Safety: aborts (and rolls back) if any link fails to resolve.

BEGIN;

-- 1. Mathematics subject and Grade 9 Unit 1 rows (Grade 9 already exists).
INSERT INTO subjects (name)
VALUES ('Mathematics')
ON CONFLICT (name) DO NOTHING;

INSERT INTO textbook_units (subject_id, grade_id, unit_number, title)
SELECT
    (SELECT id FROM subjects WHERE name = 'Mathematics'),
    (SELECT id FROM grades WHERE number = 9),
    1,
    'Further on Sets'
ON CONFLICT (subject_id, grade_id, unit_number) DO NOTHING;

UPDATE textbook_units
SET title = 'Further on Sets'
WHERE subject_id = (SELECT id FROM subjects WHERE name = 'Mathematics')
  AND grade_id = (SELECT id FROM grades WHERE number = 9)
  AND unit_number = 1;

-- 2. Subsections (book headings, first printed page).
INSERT INTO subsections (unit_id, title, page_number, body_read)
SELECT
    (SELECT id FROM textbook_units
     WHERE subject_id = (SELECT id FROM subjects WHERE name = 'Mathematics')
       AND grade_id = (SELECT id FROM grades WHERE number = 9)
       AND unit_number = 1),
    v.title, v.page_number, true
FROM (VALUES
    ('Sets and Elements', 2),
    ('Set Description', 4),
    ('The Notion of Sets', 7),
    ('Empty Set', 7),
    ('Finite Set and Infinite Set', 7),
    ('Equal Sets', 8),
    ('Equivalent Sets', 8),
    ('Universal Set', 9),
    ('Subset', 10),
    ('Proper Subset', 10),
    ('Operations on Sets', 12),
    ('Union and Intersection', 12),
    ('Venn Diagrams', 12),
    ('Complement of Sets', 15),
    ('Difference of Sets', 16),
    ('Symmetric Difference of Two Sets', 18),
    ('Cartesian Product of Two Sets', 19),
    ('Application', 20),
    ('Number of Elements of Union of Two Sets', 20)
) AS v(title, page_number)
ON CONFLICT (unit_id, title) DO NOTHING;

-- 3. Canonical concepts (all new; verified no name collisions with Physics/Chemistry).
INSERT INTO canonical_concepts (name, description)
VALUES
    ('Set', 'A collection of well-defined objects or elements: given any object, it can be determined whether the object belongs to the collection or not. Sets are denoted by capital letters.'),
    ('Element of a set', 'An object that belongs to a set (a member of the set). If a is an element of set A we write a ∈ A ("a belongs to A"); otherwise a ∉ A.'),
    ('Verbal description of a set', 'Describing a set by writing the well-defined description of its elements in ordinary statement form (in words).'),
    ('Complete listing method (roster method)', 'Describing a set by listing all of its elements, separated by commas and enclosed within set braces, e.g. {2, 4, 6}.'),
    ('Partial listing method', 'Describing a set by listing a few of its elements followed by three dots, used when listing all elements is difficult or impossible, e.g. {0, 1, 2, 3, ...}.'),
    ('Set-builder notation', 'Describing a set by a property its members must satisfy: a representative x is written inside set braces followed by the condition after a vertical line or colon, e.g. {x | x ∈ N and x < 11}.'),
    ('Empty set', 'A set which does not contain any element, also called a void set or null set, denoted by { } or Ø.'),
    ('Finite set', 'A set which consists of a definite (limited) number of elements.'),
    ('Infinite set', 'A set which is not finite, i.e. whose elements continue without end, such as the set of whole numbers.'),
    ('Cardinality of a set', 'The number of elements of a set, denoted n(A) for a set A and read as "number of elements of set A".'),
    ('Equal sets', 'Two sets A and B are equal if and only if they have exactly the same (identical) elements; written A = B.'),
    ('Equivalent sets', 'Two sets A and B are equivalent if there is a one-to-one correspondence between them (written A ↔ B); two finite sets are equivalent if and only if they have the same number of elements.'),
    ('One-to-one correspondence', 'A pairing of the elements of two sets in which every element of each set is paired with exactly one element of the other set.'),
    ('Universal set', 'A set (usually denoted U) which has elements of all the related sets under discussion, without any repetition of elements.'),
    ('Subset', 'Set A is a subset of set B (written A ⊆ B) if every element of A is also an element of B. Any set is a subset of itself and the empty set is a subset of every set.'),
    ('Number of subsets of a finite set', 'If a finite set A has n elements, then the number of subsets of A is 2^n (and the number of proper subsets is 2^n − 1).'),
    ('Proper subset', 'A is a proper subset of B (written A ⊂ B) if A ⊆ B and A ≠ B. A set is not a proper subset of itself, and the empty set is a proper subset of any other set.'),
    ('Superset', 'If A is a subset of B, then conversely B is a superset of A, written B ⊃ A.'),
    ('Set operations', 'The processes of forming new sets from sets that have already been defined, such as union, intersection, complement and difference.'),
    ('Union of sets', 'The union of two sets A and B, denoted A ∪ B, is the set of all elements that are in A or in B (or in both): A ∪ B = {x | x ∈ A or x ∈ B}.'),
    ('Intersection of sets', 'The intersection of two sets A and B, denoted A ∩ B, is the set of all elements that are both in A and in B: A ∩ B = {x | x ∈ A and x ∈ B}.'),
    ('Disjoint sets', 'Two sets A and B are disjoint if their intersection is empty: A ∩ B = ∅.'),
    ('Venn diagram', 'A schematic or pictorial representation of sets involved in a discussion, usually drawn as interlocking circles enclosed in a rectangle that represents the universal set.'),
    ('Complement of a set', 'For a subset A of a universal set U, the absolute complement of A, denoted A′, is the set of all elements of U that are not in A: A′ = {x | x ∈ U and x ∉ A}. Also (A′)′ = A and A′ = U − A.'),
    ('Difference of sets', 'The difference between two sets A and B, denoted A − B or A\B, is the set of all elements in A that are not in B: A − B = {x | x ∈ A and x ∉ B}; also called the relative complement, and A − B = A ∩ B′.'),
    ('De Morgan''s laws', 'Laws relating complements with union and intersection: (A ∪ B)′ = A′ ∩ B′ (first statement) and (A ∩ B)′ = A′ ∪ B′ (second statement).'),
    ('Symmetric difference of sets', 'For two sets A and B, the symmetric difference A∆B is (A\B) ∪ (B\A), equivalently (A ∪ B)\(A ∩ B).'),
    ('Cartesian product of sets', 'The Cartesian product of two sets A and B, denoted A × B, is the set of all ordered pairs (a, b) where a ∈ A and b ∈ B.'),
    ('Ordered pair', 'A pair of elements (a, b) in which the order matters: (a, b) and (b, a) are generally different pairs.'),
    ('Inclusion-exclusion principle for two sets', 'For finite sets A and B, n(A ∪ B) = n(A) + n(B) − n(A ∩ B); in the special case A ∩ B = ∅ this reduces to n(A ∪ B) = n(A) + n(B).'),
    ('Commutative law of set operations', 'The order of the operands does not change the result of a set operation, e.g. A ∩ B = B ∩ A (and likewise A ∪ B = B ∪ A).'),
    ('Associative law of set operations', 'The grouping of operands does not change the result of a set operation, e.g. (A ∩ B) ∩ C = A ∩ (B ∩ C) (and likewise for union).'),
    ('Identity laws of set operations', 'Laws involving the empty set and the universal set, e.g. ∅ ∩ A = ∅ and U ∩ A = A (and ∅ ∪ A = A, U ∪ A = U).')
ON CONFLICT (name) DO NOTHING;

-- 4. Links.
CREATE TEMP TABLE _math_g9_u1_links (concept_name text, subsection_title text) ON COMMIT DROP;

INSERT INTO _math_g9_u1_links (concept_name, subsection_title) VALUES
    ('Set', 'Sets and Elements'),
    ('Element of a set', 'Sets and Elements'),
    ('Verbal description of a set', 'Set Description'),
    ('Complete listing method (roster method)', 'Set Description'),
    ('Partial listing method', 'Set Description'),
    ('Set-builder notation', 'Set Description'),
    ('Empty set', 'Empty Set'),
    ('Finite set', 'Finite Set and Infinite Set'),
    ('Infinite set', 'Finite Set and Infinite Set'),
    ('Cardinality of a set', 'Finite Set and Infinite Set'),
    ('Equal sets', 'Equal Sets'),
    ('Equivalent sets', 'Equivalent Sets'),
    ('One-to-one correspondence', 'Equivalent Sets'),
    ('Universal set', 'Universal Set'),
    ('Subset', 'Subset'),
    ('Number of subsets of a finite set', 'Subset'),
    ('Proper subset', 'Proper Subset'),
    ('Superset', 'Proper Subset'),
    ('Set operations', 'Operations on Sets'),
    ('Union of sets', 'Union and Intersection'),
    ('Intersection of sets', 'Union and Intersection'),
    ('Disjoint sets', 'Union and Intersection'),
    ('Identity laws of set operations', 'Union and Intersection'),
    ('Commutative law of set operations', 'Union and Intersection'),
    ('Associative law of set operations', 'Union and Intersection'),
    ('Venn diagram', 'Venn Diagrams'),
    ('Complement of a set', 'Complement of Sets'),
    ('De Morgan''s laws', 'Complement of Sets'),
    ('Difference of sets', 'Difference of Sets'),
    ('Symmetric difference of sets', 'Symmetric Difference of Two Sets'),
    ('Cartesian product of sets', 'Cartesian Product of Two Sets'),
    ('Ordered pair', 'Cartesian Product of Two Sets'),
    ('Inclusion-exclusion principle for two sets', 'Number of Elements of Union of Two Sets');

INSERT INTO concept_occurrences (canonical_concept_id, subsection_id)
SELECT cc.id, s.id
FROM _math_g9_u1_links l
JOIN canonical_concepts cc ON cc.name = l.concept_name
JOIN subsections s ON s.title = l.subsection_title
JOIN textbook_units tu ON tu.id = s.unit_id
JOIN subjects subj ON subj.id = tu.subject_id
JOIN grades g ON g.id = tu.grade_id
WHERE subj.name = 'Mathematics' AND g.number = 9 AND tu.unit_number = 1
ON CONFLICT (canonical_concept_id, subsection_id) DO NOTHING;

DO $$
DECLARE expected int; actual int;
BEGIN
    SELECT count(*) INTO expected FROM _math_g9_u1_links;
    SELECT count(*) INTO actual
    FROM _math_g9_u1_links l
    JOIN canonical_concepts cc ON cc.name = l.concept_name
    JOIN subsections s ON s.title = l.subsection_title
    JOIN textbook_units tu ON tu.id = s.unit_id
    JOIN subjects subj ON subj.id = tu.subject_id
    JOIN grades g ON g.id = tu.grade_id
    JOIN concept_occurrences co ON co.canonical_concept_id = cc.id AND co.subsection_id = s.id
    WHERE subj.name = 'Mathematics' AND g.number = 9 AND tu.unit_number = 1;
    IF actual <> expected THEN
        RAISE EXCEPTION 'Mathematics G9 Unit 1 seed 300: expected % links, found % (check subsection titles / concept names)', expected, actual;
    END IF;
END $$;

COMMIT;
