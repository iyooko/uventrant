-- Corrective seed (audit docs/audit-graph.md).
-- 1) Remove 11 edges that use a person as prerequisite/continuation.
-- 2) Fix reversed edge: Speed of light -> Wave speed equation becomes Wave speed equation -> Speed of light.
BEGIN;

CREATE TEMP TABLE junk (from_name text, to_name text, rel text) ON COMMIT DROP;
INSERT INTO junk VALUES
 ('Isaac Newton','Mechanics','continuation'),
 ('Isaac Newton','Newton''s first law of motion','prerequisite'),
 ('Michael Faraday','Electric field lines','prerequisite'),
 ('Michael Faraday','Electromagnetism','continuation'),
 ('James Prescott Joule','Thermodynamics','continuation'),
 ('Marie Curie','Nuclear Physics','continuation'),
 ('Marie Curie','Radioactivity','prerequisite'),
 ('Albert Einstein','Classical Physics vs Modern Physics','continuation'),
 ('Albert Einstein','Gravitational wave','prerequisite'),
 ('Albert Einstein','Nuclear binding energy','prerequisite'),
 ('Galileo Galilei','Free fall','prerequisite'),
 ('Speed of light','Wave speed equation','prerequisite');

DO $$
DECLARE n int;
BEGIN
  DELETE FROM concept_relationships r
   USING junk j, canonical_concepts f, canonical_concepts t
   WHERE f.name = j.from_name AND t.name = j.to_name
     AND r.from_concept_id = f.id AND r.to_concept_id = t.id
     AND r.relationship_type::text = j.rel;
  GET DIAGNOSTICS n = ROW_COUNT;
  IF n <> 12 THEN RAISE EXCEPTION 'expected 12 deleted edges, got %', n; END IF;
END $$;

INSERT INTO concept_relationships (from_concept_id, to_concept_id, relationship_type, evidence_tier, notes)
SELECT f.id, t.id, 'prerequisite', 'SOURCE_SUPPORTED',
       'p.187 eq 6.1: general v = lambda f (G9 U6) precedes c = lambda f; direction corrected by cleanup seed'
FROM canonical_concepts f, canonical_concepts t
WHERE f.name = 'Wave speed equation' AND t.name = 'Speed of light'
ON CONFLICT DO NOTHING;

DO $$
DECLARE n int;
BEGIN
  SELECT count(*) INTO n FROM concept_relationships r
    JOIN canonical_concepts f ON f.id = r.from_concept_id
    JOIN canonical_concepts t ON t.id = r.to_concept_id
   WHERE f.name = 'Wave speed equation' AND t.name = 'Speed of light' AND r.relationship_type = 'prerequisite';
  IF n <> 1 THEN RAISE EXCEPTION 'corrected edge missing'; END IF;
END $$;

COMMIT;
