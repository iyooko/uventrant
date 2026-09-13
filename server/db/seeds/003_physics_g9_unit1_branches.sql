-- Seed: canonical concepts for the 6 branches of physics listed in
-- Physics Grade 9 Unit 1, subsection "Branches of Physics" (page 3).
-- Source: textbook table-of-contents style listing, no per-branch
-- definitions given -> name only, no descriptions yet.
-- Evidence tier: SOURCE_LISTED (explicitly named in textbook, undefined)
-- idempotent script

BEGIN;

INSERT INTO canonical_concepts (name)
VALUES
    ('Mechanics'),
    ('Acoustics'),
    ('Optics'),
    ('Thermodynamics'),
    ('Electromagnetism'),
    ('Nuclear Physics')
ON CONFLICT (name) DO NOTHING;

INSERT INTO concept_occurrences (canonical_concept_id, subsection_id)
SELECT cc.id, s.id
FROM canonical_concepts cc
JOIN subsections s ON s.title = 'Branches of Physics'
JOIN textbook_units tu ON tu.id = s.unit_id
JOIN subjects subj ON subj.id = tu.subject_id
JOIN grades g ON g.id = tu.grade_id
WHERE cc.name IN (
        'Mechanics',
        'Acoustics',
        'Optics',
        'Thermodynamics',
        'Electromagnetism',
        'Nuclear Physics'
    )
  AND subj.name = 'Physics'
  AND g.number = 9
  AND tu.unit_number = 1
ON CONFLICT (canonical_concept_id, subsection_id) DO NOTHING;

COMMIT;