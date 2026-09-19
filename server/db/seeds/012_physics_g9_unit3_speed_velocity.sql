-- Seed: more canonical concepts for Physics Grade 9, Unit 3
-- "Motion in a Straight Line".
-- Sources: "Average Speed and Instantaneous Speed" (page 45) and
-- "Average Velocity and Instantaneous Velocity" (page 47).
-- Concepts are verbatim/near-verbatim textbook definitions.
-- Idempotent script. Follows the pattern of seed 011.

BEGIN;

INSERT INTO canonical_concepts (name, description)
VALUES
    ('Speed', 'The rate at which an object changes its location; a scalar quantity, distance covered per unit time. SI unit: meter per second (m/s).'),
    ('Average speed', 'The total distance travelled divided by the total time taken to travel that distance.'),
    ('Instantaneous speed', 'The speed of a body at a particular instant in time.'),
    ('Velocity', 'The rate of change of displacement; a vector quantity. SI unit: meter per second (m/s).'),
    ('Average velocity', 'The total displacement of a body over a time interval.'),
    ('Instantaneous velocity', 'The velocity of a body at a specific instant in time.')
ON CONFLICT (name) DO NOTHING;

-- Link "Speed" trio to "Average Speed and Instantaneous Speed" (page 45),
-- the "Velocity" trio to "Average Velocity and Instantaneous Velocity"
-- (page 47).
INSERT INTO concept_occurrences (canonical_concept_id, subsection_id)
SELECT cc.id, s.id
FROM canonical_concepts cc
JOIN (VALUES
    ('Speed', 'Average Speed and Instantaneous Speed'),
    ('Average speed', 'Average Speed and Instantaneous Speed'),
    ('Instantaneous speed', 'Average Speed and Instantaneous Speed'),
    ('Velocity', 'Average Velocity and Instantaneous Velocity'),
    ('Average velocity', 'Average Velocity and Instantaneous Velocity'),
    ('Instantaneous velocity', 'Average Velocity and Instantaneous Velocity')
) AS v(concept_name, subsection_title)
    ON cc.name = v.concept_name
JOIN subsections s ON s.title = v.subsection_title
JOIN textbook_units tu ON tu.id = s.unit_id
JOIN subjects subj ON subj.id = tu.subject_id
JOIN grades g ON g.id = tu.grade_id
WHERE subj.name = 'Physics'
  AND g.number = 9
  AND tu.unit_number = 3
ON CONFLICT (canonical_concept_id, subsection_id) DO NOTHING;

COMMIT;
