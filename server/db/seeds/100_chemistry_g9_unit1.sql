-- Seed: Chemistry Grade 9, Unit 1 "Chemistry and Its Importance"
-- Sections 1.1-1.4 (pages 1-17).
-- Inserts Chemistry into subjects (idempotent). Reuses existing Grade 9 (number = 9)
-- and existing canonical_concepts: 'Energy'.
-- Excludes careers, history, people, institutions, and non-chemistry related fields.
-- Safety: aborts (and rolls back) if any link fails to resolve.

BEGIN;

-- 1. Chemistry subject and Grade 9 Unit 1 rows (Grade 9 already exists).
INSERT INTO subjects (name)
VALUES ('Chemistry')
ON CONFLICT (name) DO NOTHING;

INSERT INTO textbook_units (subject_id, grade_id, unit_number, title)
SELECT
    (SELECT id FROM subjects WHERE name = 'Chemistry'),
    (SELECT id FROM grades WHERE number = 9),
    1,
    'Chemistry and Its Importance'
ON CONFLICT (subject_id, grade_id, unit_number) DO NOTHING;

UPDATE textbook_units
SET title = 'Chemistry and Its Importance'
WHERE subject_id = (SELECT id FROM subjects WHERE name = 'Chemistry')
  AND grade_id = (SELECT id FROM grades WHERE number = 9)
  AND unit_number = 1;

-- 2. Subsections (exact TOC / section headings without numbers, first printed page).
INSERT INTO subsections (unit_id, title, page_number, body_read)
SELECT
    (SELECT id FROM textbook_units
     WHERE subject_id = (SELECT id FROM subjects WHERE name = 'Chemistry')
       AND grade_id = (SELECT id FROM grades WHERE number = 9)
       AND unit_number = 1),
    v.title, v.page_number, true
FROM (VALUES
    ('Definition and Scope of Chemistry', 2),
    ('Relationship between Chemistry and Other Natural Sciences', 6),
    ('The Role Chemistry Plays in Production and in the Society', 8),
    ('Some Common Chemical Industries in Ethiopia', 12)
) AS v(title, page_number)
ON CONFLICT (unit_id, title) DO NOTHING;

-- 3. Canonical concepts (reused names such as 'Energy' are skipped via ON CONFLICT DO NOTHING).
INSERT INTO canonical_concepts (name, description)
VALUES
    ('Chemistry (definition)', 'The science that deals with the properties, composition, and structure of substances (elements and compounds), the transformations they undergo, and the energy that is released or absorbed during these processes.'),
    ('Matter', 'A physical substance that occupies space and possesses rest mass.'),
    ('Substance', 'A particular kind of matter with uniform properties, such as gold, silver, water, soap, or table salt.'),
    ('Property of a substance', 'An attribute, quality, or characteristic of a substance by which it can be distinguished from other substances, determined by its unique composition and structure.'),
    ('Composition of a substance', 'The nature of a substance''s ingredients or constituents; how a whole or mixture is made up (for example, table salt is chemically composed of sodium and chlorine).'),
    ('Structure of a substance', 'The arrangement and relationships between the parts or elements of a complex substance or system.'),
    ('Transformation of a substance', 'A marked change in the form, nature, or appearance of a substance, accompanied by energy changes.'),
    ('Physical chemistry', 'The branch of chemistry that studies macroscopic properties, atomic properties, and phenomena in chemical systems, such as reaction rates, energy transfers, and molecular structure.'),
    ('Organic chemistry', 'The branch of chemistry that studies substances containing carbon.'),
    ('Inorganic chemistry', 'The branch of chemistry that studies substances that are not primarily based on carbon, commonly found in rocks and minerals.'),
    ('Analytical chemistry', 'The branch of chemistry that studies the composition of matter by separating, identifying, and quantifying chemicals in samples.'),
    ('Biochemistry', 'The branch of chemistry that studies chemical processes occurring in living organisms.'),
    ('Geochemistry', 'The study of the processes that control the abundance, composition, and distribution of chemical compounds and isotopes in geologic environments.'),
    ('Medicinal chemistry', 'The discipline at the intersection of chemistry and medicine that involves the design, development, and synthesis of pharmaceutical drugs.'),
    ('Chemical fertilizer', 'A chemical substance such as calcium superphosphate, urea, ammonium sulphate, or sodium nitrate used in agriculture to increase crop yield.'),
    ('Pesticide', 'A chemical substance used to lessen crop damage by controlling pests, including fungicides, herbicides, and insecticides.'),
    ('Food preservative', 'A chemical substance added to food products to preserve them for a longer period of time.'),
    ('Disinfectant', 'A chemical agent used to kill microbes present on non-living surfaces such as toilets, floors, and drains.'),
    ('Analgesic', 'A painkiller drug used to achieve analgesia (relief from pain).'),
    ('Anesthetic', 'A drug used to relieve pain and make medical operations more effective.'),
    ('Antibiotic', 'A drug used to control infection and cure bacterial diseases.'),
    ('Antiseptic', 'A chemical agent used on living tissue to prevent contamination of wounds by bacteria.'),
    ('Tranquilizer', 'A drug used to reduce tension and bring calm to patients suffering from mental disorders.'),
    ('Chemical industry', 'The industrial sector comprising companies that convert natural resources into industrial inorganic and organic chemicals, agrochemicals, polymers, pharmaceuticals, and other chemical products.'),
    ('Chemical product', 'A manufactured, processed, or distributed product that is a chemical substance or contains chemical substances, including basic chemicals, intermediate materials, and finished goods.')
ON CONFLICT (name) DO NOTHING;

-- 4. Links.
CREATE TEMP TABLE _chem_g9_u1_links (concept_name text, subsection_title text) ON COMMIT DROP;

INSERT INTO _chem_g9_u1_links (concept_name, subsection_title) VALUES
    ('Chemistry (definition)', 'Definition and Scope of Chemistry'),
    ('Matter', 'Definition and Scope of Chemistry'),
    ('Substance', 'Definition and Scope of Chemistry'),
    ('Property of a substance', 'Definition and Scope of Chemistry'),
    ('Composition of a substance', 'Definition and Scope of Chemistry'),
    ('Structure of a substance', 'Definition and Scope of Chemistry'),
    ('Transformation of a substance', 'Definition and Scope of Chemistry'),
    ('Energy', 'Definition and Scope of Chemistry'),
    ('Physical chemistry', 'Definition and Scope of Chemistry'),
    ('Organic chemistry', 'Definition and Scope of Chemistry'),
    ('Inorganic chemistry', 'Definition and Scope of Chemistry'),
    ('Analytical chemistry', 'Definition and Scope of Chemistry'),
    ('Biochemistry', 'Definition and Scope of Chemistry'),
    ('Biochemistry', 'Relationship between Chemistry and Other Natural Sciences'),
    ('Physical chemistry', 'Relationship between Chemistry and Other Natural Sciences'),
    ('Geochemistry', 'Relationship between Chemistry and Other Natural Sciences'),
    ('Medicinal chemistry', 'Relationship between Chemistry and Other Natural Sciences'),
    ('Chemical fertilizer', 'The Role Chemistry Plays in Production and in the Society'),
    ('Pesticide', 'The Role Chemistry Plays in Production and in the Society'),
    ('Food preservative', 'The Role Chemistry Plays in Production and in the Society'),
    ('Disinfectant', 'The Role Chemistry Plays in Production and in the Society'),
    ('Analgesic', 'The Role Chemistry Plays in Production and in the Society'),
    ('Anesthetic', 'The Role Chemistry Plays in Production and in the Society'),
    ('Antibiotic', 'The Role Chemistry Plays in Production and in the Society'),
    ('Antiseptic', 'The Role Chemistry Plays in Production and in the Society'),
    ('Tranquilizer', 'The Role Chemistry Plays in Production and in the Society'),
    ('Chemical industry', 'Some Common Chemical Industries in Ethiopia'),
    ('Chemical product', 'Some Common Chemical Industries in Ethiopia');

INSERT INTO concept_occurrences (canonical_concept_id, subsection_id)
SELECT cc.id, s.id
FROM _chem_g9_u1_links l
JOIN canonical_concepts cc ON cc.name = l.concept_name
JOIN subsections s ON s.title = l.subsection_title
JOIN textbook_units tu ON tu.id = s.unit_id
JOIN subjects subj ON subj.id = tu.subject_id
JOIN grades g ON g.id = tu.grade_id
WHERE subj.name = 'Chemistry' AND g.number = 9 AND tu.unit_number = 1
ON CONFLICT (canonical_concept_id, subsection_id) DO NOTHING;

DO $$
DECLARE expected int; actual int;
BEGIN
    SELECT count(*) INTO expected FROM _chem_g9_u1_links;
    SELECT count(*) INTO actual
    FROM _chem_g9_u1_links l
    JOIN canonical_concepts cc ON cc.name = l.concept_name
    JOIN subsections s ON s.title = l.subsection_title
    JOIN textbook_units tu ON tu.id = s.unit_id
    JOIN subjects subj ON subj.id = tu.subject_id
    JOIN grades g ON g.id = tu.grade_id
    JOIN concept_occurrences co ON co.canonical_concept_id = cc.id AND co.subsection_id = s.id
    WHERE subj.name = 'Chemistry' AND g.number = 9 AND tu.unit_number = 1;
    IF actual <> expected THEN
        RAISE EXCEPTION 'Chemistry G9 Unit 1 seed 100: expected % links, found % (check subsection titles / concept names)', expected, actual;
    END IF;
END $$;

COMMIT;
