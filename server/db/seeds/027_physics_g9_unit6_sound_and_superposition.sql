-- Seed: remaining canonical concepts for Physics Grade 9, Unit 6
-- "Mechanical Oscillation and Sound Wave".
-- Sources: "Sound Waves" (pp133-136), "Superposition of Waves"
-- (pp137-138), "Characteristics of Sound Waves" (pp138-139).
-- Concepts are verbatim/near-verbatim textbook definitions.
-- Idempotent script. Follows the pattern of seeds 024-026.
-- Safety: aborts (and rolls back) if any link fails to resolve.

BEGIN;

INSERT INTO subsections (unit_id, title, page_number, body_read)
SELECT
    (SELECT id FROM textbook_units
     WHERE subject_id = (SELECT id FROM subjects WHERE name = 'Physics')
       AND grade_id = (SELECT id FROM grades WHERE number = 9)
       AND unit_number = 6),
    v.title, v.page_number, false
FROM (VALUES
    ('Superposition of Waves', 137),
    ('Characteristics of Sound Waves', 138)
) AS v(title, page_number)
ON CONFLICT (unit_id, title) DO NOTHING;

INSERT INTO canonical_concepts (name, description)
VALUES
    ('Speed of sound in different media', 'The speed of sound waves in a medium depends on the compressibility and density of the medium, so sound has different speeds in different media. Sound travels slower in liquids than in solids and faster in liquids than in gases. The speed of sound in liquids and solids is not affected significantly by change in temperature, but is affected by their body structure.'),
    ('Reflection of sound', 'The bouncing back of sound from a surface such as a wall or a forest. Hard substances such as walls, rocks, hills, metals, wood and buildings are good reflectors of sound; soft surfaces such as wool and cloth absorb most of the sound energy.'),
    ('Echo', 'The reflection of sound from hard surfaces.'),
    ('SONAR', 'Sound Navigation and Ranging: uses echo to find the depth of seas or the distance of submarines. The time taken for the sound to reach the obstacle from the source is equal to the time taken for it to return.'),
    ('Refraction of sound', 'The bending or change in the direction of a sound wave due to a change in its speed. It occurs when parts of the wave fronts travel at different speeds, for example in uneven winds or in air of uneven temperature.'),
    ('Diffraction of sound', 'The change in the direction or spreading out of a sound wave as it passes through an opening or around a barrier in its path. Diffraction is more pronounced with waves of longer wavelength.'),
    ('Superposition principle', 'When two or more waves pass through a single point at the same time, the resultant instantaneous displacement at that point is the sum of the displacements that would be created separately by each wave, taking signs into account.'),
    ('Interference', 'Superposition is also known as interference. Interference can be either constructive or destructive depending on the phase between the interfering waves.'),
    ('In phase', 'Two waves are in phase when corresponding points of each wave reach maximum or minimum displacements at the same time.'),
    ('Constructive interference', 'When two periodic waves with the same frequency and wavelength travel in the same direction in phase, their resultant wave is more amplified; the two waves interfere constructively.'),
    ('Destructive interference', 'When two periodic waves with the same frequency and wavelength travel in the same direction but out of phase, the resulting wave is diminished (or may be zero) in amplitude; the two waves interfere destructively.'),
    ('Standing wave', 'The wave produced by the superposition of two identical waves travelling in opposite directions in the same medium. A standing (stationary) wave oscillates with time but remains fixed in its location.'),
    ('Antinode', 'A position in the medium at which maximum displacement occurs in a standing wave, denoted A. The distance between adjacent antinodes is equal to lambda/2.'),
    ('Node', 'A position in the medium with zero displacement in a standing wave, denoted N. The distance between adjacent nodes is equal to lambda/2, and the distance between a node and an adjacent antinode is lambda/4.'),
    ('Pitch', 'The highness or lowness of a sound. The pitch of a sound depends on the frequency of the sound wave: the higher the frequency, the higher the pitch.'),
    ('Loudness', 'Describes your perception of the energy of the sound. The loudness of a sound depends on the amplitude of the sound wave: the greater the amplitude, the louder the sound. It is measured in decibel (dB).'),
    ('Timbre', 'Also called quality: the property of a tone that distinguishes it from another tone of the same pitch and intensity but produced by different sources. Quality does not mean good or bad, it just refers to the difference in sound.'),
    ('Sound pollution', 'Exposure to elevated sound that may lead to adverse effects in humans or other living organisms, such as hypertension, hearing loss and sleep disturbances. A noise becomes harmful when it exceeds 75 dB and painful above 120 dB.')
ON CONFLICT (name) DO NOTHING;

CREATE TEMP TABLE _u6c_links (concept_name text, subsection_title text) ON COMMIT DROP;

INSERT INTO _u6c_links (concept_name, subsection_title) VALUES
    ('Speed of sound in different media', 'Sound Waves'),
    ('Reflection of sound', 'Sound Waves'),
    ('Echo', 'Sound Waves'),
    ('SONAR', 'Sound Waves'),
    ('Refraction of sound', 'Sound Waves'),
    ('Diffraction of sound', 'Sound Waves'),
    ('Superposition principle', 'Superposition of Waves'),
    ('Interference', 'Superposition of Waves'),
    ('In phase', 'Superposition of Waves'),
    ('Constructive interference', 'Superposition of Waves'),
    ('Destructive interference', 'Superposition of Waves'),
    ('Standing wave', 'Superposition of Waves'),
    ('Antinode', 'Superposition of Waves'),
    ('Node', 'Superposition of Waves'),
    ('Pitch', 'Characteristics of Sound Waves'),
    ('Loudness', 'Characteristics of Sound Waves'),
    ('Timbre', 'Characteristics of Sound Waves'),
    ('Sound pollution', 'Characteristics of Sound Waves');

INSERT INTO concept_occurrences (canonical_concept_id, subsection_id)
SELECT cc.id, s.id
FROM _u6c_links l
JOIN canonical_concepts cc ON cc.name = l.concept_name
JOIN subsections s ON s.title = l.subsection_title
JOIN textbook_units tu ON tu.id = s.unit_id
JOIN subjects subj ON subj.id = tu.subject_id
JOIN grades g ON g.id = tu.grade_id
WHERE subj.name = 'Physics' AND g.number = 9 AND tu.unit_number = 6
ON CONFLICT (canonical_concept_id, subsection_id) DO NOTHING;

DO $$
DECLARE expected int; actual int;
BEGIN
    SELECT count(*) INTO expected FROM _u6c_links;
    SELECT count(*) INTO actual
    FROM _u6c_links l
    JOIN canonical_concepts cc ON cc.name = l.concept_name
    JOIN subsections s ON s.title = l.subsection_title
    JOIN textbook_units tu ON tu.id = s.unit_id
    JOIN subjects subj ON subj.id = tu.subject_id
    JOIN grades g ON g.id = tu.grade_id
    JOIN concept_occurrences co ON co.canonical_concept_id = cc.id AND co.subsection_id = s.id
    WHERE subj.name = 'Physics' AND g.number = 9 AND tu.unit_number = 6;
    IF actual <> expected THEN
        RAISE EXCEPTION 'Seed 027: expected % links, found % (check subsection titles / seed 026 applied)', expected, actual;
    END IF;
END $$;

COMMIT;
