-- Seed: canonical concepts for Physics Grade 9, Unit 1
-- Source: textbook boxed "Key Concept" definition + explicit text,
-- page 2, subsection "Definition and Nature of Physics"
-- Evidence tier: SOURCE_EXPLICIT (verbatim/near-verbatim from textbook)

BEGIN;

INSERT INTO canonical_concepts (name, description)
VALUES
    ('Physics (definition)', 'A branch of natural science that attempts to describe the basic mechanisms that make our universe behave the way it does.'),
    ('Physicist', 'A person who studies physics.')
ON CONFLICT (name) DO NOTHING;

INSERT INTO concept_occurrences (canonical_concept_id, subsection_id)
SELECT cc.id, s.id
FROM canonical_concepts cc
JOIN subsections s ON s.title = 'Definition and Nature of Physics'
JOIN textbook_units tu ON tu.id = s.unit_id
JOIN subjects subj ON subj.id = tu.subject_id
JOIN grades g ON g.id = tu.grade_id
WHERE cc.name IN ('Physics (definition)', 'Physicist')
  AND subj.name = 'Physics'
  AND g.number = 9
  AND tu.unit_number = 1
ON CONFLICT (canonical_concept_id, subsection_id) DO NOTHING;

COMMIT;
