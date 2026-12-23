-- Seed: prerequisite graph edges for Physics Grade 10, Unit 4
-- "Static and Current Electricity".
-- Convention: from_concept = the prerequisite, to_concept = the dependent concept.
-- Requires seeds 035 and 036 applied. Idempotent.
-- Safety: aborts (and rolls back) if any edge fails to resolve.

BEGIN;

CREATE TEMP TABLE _g10_u4_rel (prereq text, dependent text, rtype text, tier text, notes text) ON COMMIT DROP;

INSERT INTO _g10_u4_rel (prereq, dependent, rtype, tier, notes) VALUES
    -- Section 4.1-4.4: electrostatics (pp. 91-101)
    ('Electric charge', 'Electricity', 'prerequisite', 'SOURCE_EXPLICIT', 'p.91, presence and flow of electric charge'),
    ('Electric charge', 'Law of conservation of charge', 'prerequisite', 'SOURCE_EXPLICIT', 'p.92'),
    ('Electric charge', 'Quantization of charge', 'prerequisite', 'SOURCE_EXPLICIT', 'p.93, eq 4.1'),
    ('Electric charge', 'Charging', 'prerequisite', 'SOURCE_EXPLICIT', 'p.94'),
    ('Law of conservation of charge', 'Charging', 'prerequisite', 'SOURCE_SUPPORTED', 'p.92, p.94, transfer of charge'),
    ('Charging', 'Charging by rubbing', 'prerequisite', 'SOURCE_EXPLICIT', 'p.94'),
    ('Charging', 'Charging by conduction', 'prerequisite', 'SOURCE_EXPLICIT', 'p.94-95'),
    ('Charging', 'Charging by induction', 'prerequisite', 'SOURCE_EXPLICIT', 'p.94, p.96'),
    ('Grounding', 'Charging by induction', 'prerequisite', 'SOURCE_SUPPORTED', 'p.96, sphere connected to ground'),
    ('Electric charge', 'Electroscope', 'prerequisite', 'SOURCE_EXPLICIT', 'p.97'),
    ('Charging by induction', 'Electroscope', 'prerequisite', 'SOURCE_SUPPORTED', 'p.98, inducing a charge on the plate'),
    ('Electric charge', 'Discharging', 'prerequisite', 'SOURCE_EXPLICIT', 'p.99'),
    ('Discharging', 'Electrical discharge', 'prerequisite', 'SOURCE_EXPLICIT', 'p.99'),
    ('Electrical discharge', 'Lightning', 'prerequisite', 'SOURCE_EXPLICIT', 'p.99-100'),
    ('Charging by induction', 'Lightning', 'prerequisite', 'SOURCE_EXPLICIT', 'p.99, large discharge caused by induction'),
    ('Electrical discharge', 'Grounding', 'prerequisite', 'SOURCE_EXPLICIT', 'p.100'),
    ('Grounding', 'Lightning rod', 'prerequisite', 'SOURCE_EXPLICIT', 'p.100-101'),
    ('Lightning', 'Lightning rod', 'prerequisite', 'SOURCE_EXPLICIT', 'p.100-101'),
    -- Section 4.5-4.6: Coulomb's law & electric field (pp. 102-107)
    ('Electric charge', 'Coulomb''s law', 'prerequisite', 'SOURCE_EXPLICIT', 'p.102, eq 4.2-4.3'),
    ('Electrostatic constant (k)', 'Coulomb''s law', 'prerequisite', 'SOURCE_EXPLICIT', 'p.102, eq 4.3'),
    ('Permittivity of free space', 'Electrostatic constant (k)', 'prerequisite', 'SOURCE_EXPLICIT', 'p.102, k = 1/(4 pi epsilon_0)'),
    ('Electric charge', 'Electric field', 'prerequisite', 'SOURCE_EXPLICIT', 'p.104'),
    ('Electric field', 'Test charge', 'prerequisite', 'SOURCE_EXPLICIT', 'p.104'),
    ('Electric field', 'Electric field lines', 'prerequisite', 'SOURCE_EXPLICIT', 'p.104-105'),
    ('Electric field', 'Electric field strength', 'prerequisite', 'SOURCE_EXPLICIT', 'p.105, eq 4.4'),
    ('Test charge', 'Electric field strength', 'prerequisite', 'SOURCE_EXPLICIT', 'p.105'),
    ('Electric field strength', 'Electric field due to a point charge', 'prerequisite', 'SOURCE_EXPLICIT', 'p.106, eq 4.5'),
    ('Coulomb''s law', 'Electric field due to a point charge', 'prerequisite', 'SOURCE_EXPLICIT', 'p.106, F = k q0 q / r^2'),
    -- Section 4.7: Electric circuits (pp. 107-109)
    ('Electric charge', 'Electric circuit', 'prerequisite', 'SOURCE_EXPLICIT', 'p.108'),
    ('Electric circuit', 'Circuit diagram', 'prerequisite', 'SOURCE_EXPLICIT', 'p.108-109'),
    ('Electric circuit', 'Load (electric circuit)', 'prerequisite', 'SOURCE_EXPLICIT', 'p.108'),
    ('Electric circuit', 'Closed circuit', 'prerequisite', 'SOURCE_EXPLICIT', 'p.108'),
    ('Electric circuit', 'Open circuit', 'prerequisite', 'SOURCE_EXPLICIT', 'p.108'),
    -- Section 4.8: Current, voltage, Ohm's law (pp. 110-119)
    ('Electric charge', 'Electric current', 'prerequisite', 'SOURCE_EXPLICIT', 'p.110-111, eq 4.6'),
    ('Closed circuit', 'Electric current', 'prerequisite', 'SOURCE_SUPPORTED', 'p.108, p.110'),
    ('Electric current', 'Conventional current', 'prerequisite', 'SOURCE_EXPLICIT', 'p.111'),
    ('Electric current', 'Electron current', 'prerequisite', 'SOURCE_EXPLICIT', 'p.111'),
    ('Electric charge', 'Electric potential difference', 'prerequisite', 'SOURCE_EXPLICIT', 'p.112-113, V = W/Q'),
    ('Electric potential difference', 'Electric current', 'prerequisite', 'SOURCE_EXPLICIT', 'p.112-113, potential difference drives current'),
    ('Electric current', 'Resistance', 'prerequisite', 'SOURCE_EXPLICIT', 'p.115-116'),
    ('Electric potential difference', 'Ohm''s law', 'prerequisite', 'SOURCE_EXPLICIT', 'p.115, eq 4.7'),
    ('Electric current', 'Ohm''s law', 'prerequisite', 'SOURCE_EXPLICIT', 'p.115, eq 4.7'),
    ('Resistance', 'Ohm''s law', 'prerequisite', 'SOURCE_EXPLICIT', 'p.115-116, eq 4.7'),
    ('Resistance', 'Rheostat', 'prerequisite', 'SOURCE_EXPLICIT', 'p.116'),
    ('Ohm''s law', 'Ohmic materials', 'prerequisite', 'SOURCE_EXPLICIT', 'p.116'),
    ('Ohm''s law', 'Non-ohmic materials', 'prerequisite', 'SOURCE_EXPLICIT', 'p.116'),
    ('Resistance', 'Resistivity', 'prerequisite', 'SOURCE_EXPLICIT', 'p.117, eq 4.8'),
    ('Resistivity', 'Conductivity', 'prerequisite', 'SOURCE_EXPLICIT', 'p.117, reciprocal of resistivity'),
    -- Section 4.9: Combination of resistors (pp. 120-127)
    ('Electric circuit', 'Series circuit', 'prerequisite', 'SOURCE_EXPLICIT', 'p.121'),
    ('Electric current', 'Series circuit', 'prerequisite', 'SOURCE_EXPLICIT', 'p.121, same current in each resistor'),
    ('Ohm''s law', 'Equivalent resistance', 'prerequisite', 'SOURCE_EXPLICIT', 'p.122, p.123, eq 4.10 and 4.12'),
    ('Series circuit', 'Equivalent resistance', 'prerequisite', 'SOURCE_EXPLICIT', 'p.122, eq 4.10'),
    ('Electric circuit', 'Parallel circuit', 'prerequisite', 'SOURCE_EXPLICIT', 'p.122-123'),
    ('Electric potential difference', 'Parallel circuit', 'prerequisite', 'SOURCE_EXPLICIT', 'p.123, same voltage across branches'),
    ('Parallel circuit', 'Equivalent resistance', 'prerequisite', 'SOURCE_EXPLICIT', 'p.123-124, eq 4.12'),
    -- Section 4.10: Meters (pp. 128-131)
    ('Electric potential difference', 'Voltmeter', 'prerequisite', 'SOURCE_EXPLICIT', 'p.129'),
    ('Parallel circuit', 'Voltmeter', 'prerequisite', 'SOURCE_EXPLICIT', 'p.129, connected in parallel'),
    ('Electric current', 'Ammeter', 'prerequisite', 'SOURCE_EXPLICIT', 'p.129'),
    ('Series circuit', 'Ammeter', 'prerequisite', 'SOURCE_EXPLICIT', 'p.129-130, connected in series'),
    ('Voltmeter', 'Multimeter', 'prerequisite', 'SOURCE_SUPPORTED', 'p.130, measures voltage/current/resistance'),
    ('Ammeter', 'Multimeter', 'prerequisite', 'SOURCE_SUPPORTED', 'p.130, measures voltage/current/resistance'),
    -- Section 4.11: Safety (pp. 132-135)
    ('Electric current', 'Electric shock', 'prerequisite', 'SOURCE_EXPLICIT', 'p.132-133'),
    ('Electric current', 'Fuse', 'prerequisite', 'SOURCE_EXPLICIT', 'p.133, breaks circuit on excessive current'),
    ('Grounding', 'Case ground', 'prerequisite', 'SOURCE_EXPLICIT', 'p.133-135'),
    ('Electric shock', 'Case ground', 'prerequisite', 'SOURCE_EXPLICIT', 'p.134'),
    ('Electric shock', 'Ground-fault interrupter (GFI)', 'prerequisite', 'SOURCE_EXPLICIT', 'p.135'),
    ('Grounding', 'Ground-fault interrupter (GFI)', 'prerequisite', 'SOURCE_SUPPORTED', 'p.135, senses leakage current to ground');

INSERT INTO concept_relationships (from_concept_id, to_concept_id, relationship_type, evidence_tier, notes)
SELECT f.id, t.id, r.rtype::relationship_type, r.tier::evidence_tier, r.notes
FROM _g10_u4_rel r
JOIN canonical_concepts f ON f.name = r.prereq
JOIN canonical_concepts t ON t.name = r.dependent
ON CONFLICT (from_concept_id, to_concept_id, relationship_type) DO NOTHING;

DO $$
DECLARE expected int; actual int;
BEGIN
    SELECT count(*) INTO expected FROM _g10_u4_rel;
    SELECT count(*) INTO actual
    FROM _g10_u4_rel r
    JOIN canonical_concepts f ON f.name = r.prereq
    JOIN canonical_concepts t ON t.name = r.dependent
    JOIN concept_relationships cr ON cr.from_concept_id = f.id
        AND cr.to_concept_id = t.id
        AND cr.relationship_type = r.rtype::relationship_type;
    IF actual <> expected THEN
        RAISE EXCEPTION 'G10 Unit 4 seed 037: expected % edges, found % (apply seeds 035 and 036 first)', expected, actual;
    END IF;
END $$;

COMMIT;
