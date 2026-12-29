-- Seed: prerequisite graph edges for Physics Grade 12, Unit 5
-- "Basics of electronics".
-- Convention: from_concept = prerequisite, to_concept = dependent concept.
-- Requires seeds 078 and 079 applied. No people as concepts or prerequisites.

BEGIN;

CREATE TEMP TABLE _g12_u5_rel (prereq text, dependent text, rtype text, tier text, notes text) ON COMMIT DROP;

INSERT INTO _g12_u5_rel (prereq, dependent, rtype, tier, notes) VALUES
    -- Section 5.1: Semiconductors
    ('Semiconductor', 'Electron hole', 'prerequisite', 'SOURCE_EXPLICIT', 'p.144, hole is absence of electron in semiconductor lattice'),
    ('Semiconductor', 'Intrinsic semiconductor', 'prerequisite', 'SOURCE_EXPLICIT', 'p.144, pure undoped semiconductor'),
    ('Semiconductor', 'Doping', 'prerequisite', 'SOURCE_EXPLICIT', 'p.143-145, adding impurities to pure semiconductor'),
    ('Intrinsic semiconductor', 'Extrinsic semiconductor', 'prerequisite', 'SOURCE_EXPLICIT', 'p.144, adding impurities converts intrinsic to extrinsic'),
    ('Doping', 'Extrinsic semiconductor', 'prerequisite', 'SOURCE_EXPLICIT', 'p.144-145, extrinsic semiconductor formed by doping'),
    ('Doping', 'N-type semiconductor', 'prerequisite', 'SOURCE_EXPLICIT', 'p.145, doping with Group V donor impurities'),
    ('Doping', 'P-type semiconductor', 'prerequisite', 'SOURCE_EXPLICIT', 'p.145, doping with Group III acceptor impurities'),
    ('Electron hole', 'P-type semiconductor', 'prerequisite', 'SOURCE_EXPLICIT', 'p.145-146, holes are majority carriers in P-type'),
    ('Extrinsic semiconductor', 'N-type semiconductor', 'prerequisite', 'SOURCE_EXPLICIT', 'p.145, type of extrinsic semiconductor'),
    ('Extrinsic semiconductor', 'P-type semiconductor', 'prerequisite', 'SOURCE_EXPLICIT', 'p.145, type of extrinsic semiconductor'),
    -- Section 5.2: Diodes and their Functions
    ('N-type semiconductor', 'P-N junction diode', 'prerequisite', 'SOURCE_EXPLICIT', 'p.147, P-N junction joins P-type and N-type'),
    ('P-type semiconductor', 'P-N junction diode', 'prerequisite', 'SOURCE_EXPLICIT', 'p.147, P-N junction joins P-type and N-type'),
    ('Diode', 'P-N junction diode', 'prerequisite', 'SOURCE_EXPLICIT', 'p.147, most common type of diode'),
    ('P-N junction diode', 'Depletion region', 'prerequisite', 'SOURCE_EXPLICIT', 'p.147, region depleted of mobile carriers near junction'),
    ('Depletion region', 'Barrier potential', 'prerequisite', 'SOURCE_EXPLICIT', 'p.148, fixed-ion electric field creates barrier potential'),
    ('Depletion region', 'Forward bias', 'prerequisite', 'SOURCE_EXPLICIT', 'p.148, forward bias narrows depletion region'),
    ('Depletion region', 'Reverse bias', 'prerequisite', 'SOURCE_EXPLICIT', 'p.149, reverse bias widens depletion region'),
    ('Forward bias', 'Cut-in voltage (diode)', 'prerequisite', 'SOURCE_EXPLICIT', 'p.149-150, forward voltage above which current rises sharply'),
    ('Reverse bias', 'Breakdown voltage (diode)', 'prerequisite', 'SOURCE_EXPLICIT', 'p.150, reverse voltage at which current rises sharply'),
    -- Section 5.3: Rectification
    ('Forward bias', 'Rectification', 'prerequisite', 'SOURCE_EXPLICIT', 'p.150-151, diode conducts during forward-biased half-cycle'),
    ('Reverse bias', 'Rectification', 'prerequisite', 'SOURCE_EXPLICIT', 'p.150-151, diode blocks during reverse-biased half-cycle'),
    ('Rectification', 'Rectifier', 'prerequisite', 'SOURCE_EXPLICIT', 'p.151, circuit performing rectification'),
    ('Rectifier', 'Half-wave rectifier', 'prerequisite', 'SOURCE_EXPLICIT', 'p.151, basic single-diode rectifier'),
    ('Rectifier', 'Full-wave bridge rectifier', 'prerequisite', 'SOURCE_EXPLICIT', 'p.152, four-diode bridge rectifier'),
    ('P-N junction diode', 'Light-emitting diode (LED)', 'prerequisite', 'SOURCE_EXPLICIT', 'p.153, forward-biased P-N junction emitting photons'),
    ('P-N junction diode', 'Photodiode', 'prerequisite', 'SOURCE_EXPLICIT', 'p.153, P-N junction converting absorbed photons to current'),
    -- Section 5.4: Transistors
    ('N-type semiconductor', 'Bipolar junction transistor (BJT)', 'prerequisite', 'SOURCE_EXPLICIT', 'p.155, three alternately doped semiconductor layers'),
    ('P-type semiconductor', 'Bipolar junction transistor (BJT)', 'prerequisite', 'SOURCE_EXPLICIT', 'p.155, three alternately doped semiconductor layers'),
    ('P-N junction diode', 'Bipolar junction transistor (BJT)', 'prerequisite', 'SOURCE_SUPPORTED', 'p.155, adding a third layer produces a two-junction BJT'),
    ('Bipolar junction transistor (BJT)', 'NPN transistor', 'prerequisite', 'SOURCE_EXPLICIT', 'p.155-156, P-layer between two N-layers'),
    ('Bipolar junction transistor (BJT)', 'PNP transistor', 'prerequisite', 'SOURCE_EXPLICIT', 'p.155, p.157, N-layer between two P-layers'),
    ('Forward bias', 'NPN transistor', 'prerequisite', 'SOURCE_EXPLICIT', 'p.156, emitter-base junction must be forward biased'),
    ('Reverse bias', 'NPN transistor', 'prerequisite', 'SOURCE_EXPLICIT', 'p.156, base-collector junction must be reverse biased'),
    ('Bipolar junction transistor (BJT)', 'Common-collector configuration', 'prerequisite', 'SOURCE_EXPLICIT', 'p.158, one of three BJT configurations'),
    ('Bipolar junction transistor (BJT)', 'Common-base configuration', 'prerequisite', 'SOURCE_EXPLICIT', 'p.158, one of three BJT configurations'),
    ('Bipolar junction transistor (BJT)', 'Common-emitter configuration', 'prerequisite', 'SOURCE_EXPLICIT', 'p.158-159, most widely used BJT configuration'),
    ('Common-emitter configuration', 'Current gain (beta)', 'prerequisite', 'SOURCE_EXPLICIT', 'p.159, eq 5.1/beta = I_C / I_B'),
    -- Section 5.5: Integrated Circuits
    ('Diode', 'Integrated circuit (IC)', 'prerequisite', 'SOURCE_EXPLICIT', 'p.162, IC contains diodes, transistors, resistors, capacitors'),
    ('Bipolar junction transistor (BJT)', 'Integrated circuit (IC)', 'prerequisite', 'SOURCE_EXPLICIT', 'p.160-162, transistors are basic building blocks of ICs'),
    -- Section 5.6: Logic gates
    ('Analog signal', 'Digital signal', 'continuation', 'SOURCE_SUPPORTED', 'p.163, continuous signal contrasted with discrete binary signal'),
    ('Digital signal', 'Positive and negative logic', 'prerequisite', 'SOURCE_EXPLICIT', 'p.164, maps binary 0/1 to low/high voltage levels'),
    ('Digital signal', 'Logic gate', 'prerequisite', 'SOURCE_EXPLICIT', 'p.164, simplest digital circuit operating on logic levels'),
    ('Bipolar junction transistor (BJT)', 'Logic gate', 'prerequisite', 'SOURCE_EXPLICIT', 'p.160, p.164, logic gates formed from interconnected transistors'),
    ('Logic gate', 'Boolean expression', 'prerequisite', 'SOURCE_EXPLICIT', 'p.164-165, algebraic statements describing gate behavior'),
    ('Boolean expression', 'OR gate', 'prerequisite', 'SOURCE_EXPLICIT', 'p.164-165, y = A + B'),
    ('Boolean expression', 'AND gate', 'prerequisite', 'SOURCE_EXPLICIT', 'p.165-166, y = A * B'),
    ('Boolean expression', 'NOT gate', 'prerequisite', 'SOURCE_EXPLICIT', 'p.165, p.167, y = bar A'),
    ('OR gate', 'NOR gate', 'prerequisite', 'SOURCE_EXPLICIT', 'p.168, eq 5.7, OR gate followed by NOT gate'),
    ('NOT gate', 'NOR gate', 'prerequisite', 'SOURCE_EXPLICIT', 'p.168, OR gate followed by NOT gate'),
    ('AND gate', 'NAND gate', 'prerequisite', 'SOURCE_EXPLICIT', 'p.169, eq 5.8, AND gate followed by NOT gate'),
    ('NOT gate', 'NAND gate', 'prerequisite', 'SOURCE_EXPLICIT', 'p.169, AND gate followed by NOT gate');

INSERT INTO concept_relationships (from_concept_id, to_concept_id, relationship_type, evidence_tier, notes)
SELECT f.id, t.id, r.rtype::relationship_type, r.tier::evidence_tier, r.notes
FROM _g12_u5_rel r
JOIN canonical_concepts f ON f.name = r.prereq
JOIN canonical_concepts t ON t.name = r.dependent
ON CONFLICT (from_concept_id, to_concept_id, relationship_type) DO NOTHING;

DO $$
DECLARE expected int; actual int;
BEGIN
    SELECT count(*) INTO expected FROM _g12_u5_rel;
    SELECT count(*) INTO actual
    FROM _g12_u5_rel r
    JOIN canonical_concepts f ON f.name = r.prereq
    JOIN canonical_concepts t ON t.name = r.dependent
    JOIN concept_relationships cr ON cr.from_concept_id = f.id
        AND cr.to_concept_id = t.id
        AND cr.relationship_type = r.rtype::relationship_type;
    IF actual <> expected THEN
        RAISE EXCEPTION 'G12 Unit 5 seed 080: expected % edges, found % (apply seeds 078-079 first)', expected, actual;
    END IF;
END $$;

COMMIT;
