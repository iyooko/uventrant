-- Seed: prerequisite graph edges for Physics Grade 11, Unit 3 "Motion in One and Two Dimensions".
-- Convention: from_concept = the prerequisite, to_concept = the dependent concept.
-- Tiers follow migration 002: SOURCE_EXPLICIT / SOURCE_SUPPORTED / PEDAGOGICAL_INFERENCE / UNRESOLVED.
-- Requires seeds 050 and 051 applied. Idempotent.
-- Safety: aborts (and rolls back) if any edge fails to resolve.
-- NOTE: Omits edges already present in Grade 10 seed 032 to avoid duplicate edges.

BEGIN;

CREATE TEMP TABLE _g11_u3_rel (prereq text, dependent text, rtype text, tier text, notes text) ON COMMIT DROP;

INSERT INTO _g11_u3_rel (prereq, dependent, rtype, tier, notes) VALUES
    -- Section 3.2: Stopping distance (pp. 57-58)
    ('Equations of uniformly accelerated motion', 'Braking distance', 'prerequisite', 'SOURCE_SUPPORTED', 'p.57, s_brake = v^2 / (2 a_brake) from vf^2 = vi^2 + 2as'),
    ('Reaction time', 'Reaction distance', 'prerequisite', 'SOURCE_EXPLICIT', 'p.58, reaction distance = speed x reaction time'),
    ('Reaction distance', 'Stopping distance', 'prerequisite', 'SOURCE_EXPLICIT', 'p.58, stopping distance = reaction distance + braking distance'),
    ('Braking distance', 'Stopping distance', 'prerequisite', 'SOURCE_EXPLICIT', 'p.58, stopping distance = reaction distance + braking distance'),
    -- Section 3.4: Vertical motion (pp. 70-78)
    ('Fluid friction (drag force)', 'Terminal velocity', 'prerequisite', 'SOURCE_EXPLICIT', 'p.76, terminal velocity when drag force equals weight'),
    ('Free fall', 'Terminal velocity', 'prerequisite', 'SOURCE_SUPPORTED', 'p.76-77, body falling through air under gravity and drag'),
    ('Free fall', 'Reaction time', 'prerequisite', 'SOURCE_SUPPORTED', 'p.78, ruler-drop experiment t = sqrt(2d/g)'),
    ('Galileo Galilei', 'Free fall', 'prerequisite', 'SOURCE_SUPPORTED', 'p.77, Galileo formulated vacuum free-fall acceleration'),
    -- Section 3.5: Uniform circular motion (pp. 79-90)
    ('Uniform circular motion', 'Angular displacement', 'prerequisite', 'SOURCE_EXPLICIT', 'p.80, angle swept during circular motion'),
    ('Uniform circular motion', 'Tangential displacement', 'prerequisite', 'SOURCE_EXPLICIT', 'p.80, arc length covered on circular path'),
    ('Tangential displacement', 'Angular displacement', 'prerequisite', 'SOURCE_EXPLICIT', 'p.80, theta = s / r'),
    ('Angular displacement', 'Angular velocity', 'prerequisite', 'SOURCE_EXPLICIT', 'p.81, omega = delta theta / delta t'),
    ('Angular velocity', 'Right-hand rule (angular velocity)', 'prerequisite', 'SOURCE_EXPLICIT', 'p.81, determines direction of angular velocity'),
    ('Tangential displacement', 'Tangential velocity', 'prerequisite', 'SOURCE_EXPLICIT', 'p.81, v_t = s / t'),
    ('Angular velocity', 'Tangential velocity', 'prerequisite', 'SOURCE_EXPLICIT', 'p.82, v_t = r * omega'),
    ('Acceleration', 'Centripetal acceleration', 'prerequisite', 'SOURCE_EXPLICIT', 'p.83, caused by change in direction of velocity'),
    ('Uniform circular motion', 'Centripetal acceleration', 'prerequisite', 'SOURCE_EXPLICIT', 'p.83, acceleration of an object in UCM'),
    ('Tangential velocity', 'Centripetal acceleration', 'prerequisite', 'SOURCE_EXPLICIT', 'p.84, a_c = v^2 / r'),
    ('Angular velocity', 'Centripetal acceleration', 'prerequisite', 'SOURCE_EXPLICIT', 'p.84, a_c = r * omega^2'),
    ('Centripetal acceleration', 'Centripetal force', 'prerequisite', 'SOURCE_EXPLICIT', 'p.85, F_c = m a_c'),
    ('Centripetal force', 'Conical pendulum', 'prerequisite', 'SOURCE_EXPLICIT', 'p.89, horizontal tension component provides centripetal force'),
    ('Centripetal force', 'Banked road', 'prerequisite', 'SOURCE_EXPLICIT', 'p.89-90, horizontal normal force component provides centripetal force');

INSERT INTO concept_relationships (from_concept_id, to_concept_id, relationship_type, evidence_tier, notes)
SELECT f.id, t.id, r.rtype::relationship_type, r.tier::evidence_tier, r.notes
FROM _g11_u3_rel r
JOIN canonical_concepts f ON f.name = r.prereq
JOIN canonical_concepts t ON t.name = r.dependent
ON CONFLICT (from_concept_id, to_concept_id, relationship_type) DO NOTHING;

DO $$
DECLARE expected int; actual int;
BEGIN
    SELECT count(*) INTO expected FROM _g11_u3_rel;
    SELECT count(*) INTO actual
    FROM _g11_u3_rel r
    JOIN canonical_concepts f ON f.name = r.prereq
    JOIN canonical_concepts t ON t.name = r.dependent
    JOIN concept_relationships cr ON cr.from_concept_id = f.id
        AND cr.to_concept_id = t.id
        AND cr.relationship_type = r.rtype::relationship_type;
    IF actual <> expected THEN
        RAISE EXCEPTION 'G11 Unit 3 seed 052: expected % edges, found % (apply seeds 050-051 first)', expected, actual;
    END IF;
END $$;

COMMIT;
