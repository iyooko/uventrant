-- Seed data for Grade 9 Physics Unit 1
-- Source: ISBN 978-99990-0-032-1, First Published August 2023,
-- GEQIP-E New Curriculum, Ministry of Education
-- idempotent script

BEGIN;

-- Insert Physics subject if it doesn't exist
INSERT INTO subjects (name, track)
VALUES ('Physics', 'natural_science')
ON CONFLICT (name) DO NOTHING;

-- Insert Grade 9 if it doesn't exist
INSERT INTO grades (number)
VALUES (9)
ON CONFLICT (number) DO NOTHING;

-- Insert Unit 1: real title verified from table of contents
INSERT INTO textbook_units (subject_id, grade_id, unit_number, title)
SELECT
    (SELECT id FROM subjects WHERE name = 'Physics'),
    (SELECT id FROM grades WHERE number = 9),
    1,
    'Physics and Human Society'
ON CONFLICT (subject_id, grade_id, unit_number) DO NOTHING;

-- Update title in case the placeholder row already exists from a prior run
UPDATE textbook_units
SET title = 'Physics and Human Society'
WHERE subject_id = (SELECT id FROM subjects WHERE name = 'Physics')
  AND grade_id = (SELECT id FROM grades WHERE number = 9)
  AND unit_number = 1;

-- Subsections: table of contents only read so far, body_read = false
INSERT INTO subsections (unit_id, title, page_number, body_read)
SELECT
    (SELECT id FROM textbook_units
     WHERE subject_id = (SELECT id FROM subjects WHERE name = 'Physics')
       AND grade_id = (SELECT id FROM grades WHERE number = 9)
       AND unit_number = 1),
    v.title, v.page_number, false
FROM (VALUES
    ('Definition and Nature of Physics', 2),
    ('Branches of Physics', 3),
    ('Related Fields to Physics', 3),
    ('Historical Issues and Contributors', 5)
) AS v(title, page_number)
ON CONFLICT (unit_id, title) DO NOTHING;

COMMIT;
