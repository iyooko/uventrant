-- Seed: prerequisite graph edges for Physics Grade 11, Unit 6 "Electrostatics and Electric Circuit".
-- Convention: from_concept = the prerequisite, to_concept = the dependent concept.
-- Tiers follow migration 002: SOURCE_EXPLICIT / SOURCE_SUPPORTED / PEDAGOGICAL_INFERENCE / UNRESOLVED.
-- Requires seeds 059, 060, and 061 applied. Idempotent.
-- Safety: aborts (and rolls back) if any edge fails to resolve.
-- NOTE: Omits edges already present in Grade 10 seed 037 to avoid duplicates.

BEGIN;

CREATE TEMP TABLE _g11_u6_rel (prereq text, dependent text, rtype text, tier text, notes text) ON COMMIT DROP;

INSERT INTO _g11_u6_rel (prereq, dependent, rtype, tier, notes) VALUES
    -- Section 6.1: Coulomb's Law (pp. 218-224)
    ('Quantization of charge', 'Elementary charge', 'prerequisite', 'SOURCE_EXPLICIT', 'p.219, smallest unit of charge e = 1.6e-19 C'),
    ('Coulomb''s law', 'Superposition principle (electrostatic force)', 'prerequisite', 'SOURCE_EXPLICIT', 'p.223, vector sum of Coulomb forces'),
    -- Section 6.2: Electric Fields (pp. 225-231)
    ('Electric field', 'Electric flux', 'prerequisite', 'SOURCE_EXPLICIT', 'p.229-230, phi = E . A'),
    ('Electric field lines', 'Electric flux', 'prerequisite', 'SOURCE_EXPLICIT', 'p.229-230, measure of field lines crossing area'),
    -- Section 6.3: Electric Potential (pp. 232-238)
    ('Coulomb''s law', 'Electric potential energy', 'prerequisite', 'SOURCE_SUPPORTED', 'p.232-233, U = kQq/r from work against Coulomb force'),
    ('Electric field', 'Electric potential energy', 'prerequisite', 'SOURCE_EXPLICIT', 'p.232, moving charge in electric field'),
    ('Electric potential energy', 'Electric potential', 'prerequisite', 'SOURCE_EXPLICIT', 'p.233, V = U / q = kQ / r'),
    ('Electric potential', 'Volt (unit)', 'prerequisite', 'SOURCE_EXPLICIT', 'p.234, SI unit of electric potential'),
    ('Electric potential', 'Electric potential difference', 'prerequisite', 'SOURCE_EXPLICIT', 'p.234, difference in electric potential between points'),
    ('Electric field strength', 'Electric potential difference', 'prerequisite', 'SOURCE_EXPLICIT', 'p.235-236, delta V = E d in uniform field'),
    ('Electric potential', 'Equipotential surface (line)', 'prerequisite', 'SOURCE_EXPLICIT', 'p.237, connects points of equal potential'),
    ('Electric field lines', 'Equipotential surface (line)', 'prerequisite', 'SOURCE_SUPPORTED', 'p.238, always perpendicular to electric field lines'),
    -- Section 6.4: Electric Current, Resistance and Ohm's law (pp. 240-267)
    ('Electric current', 'Current density', 'prerequisite', 'SOURCE_EXPLICIT', 'p.241, J = I / A'),
    ('Conductivity', 'Current density', 'prerequisite', 'SOURCE_EXPLICIT', 'p.241-242, J = sigma E'),
    ('Electric field strength', 'Current density', 'prerequisite', 'SOURCE_EXPLICIT', 'p.241-242, J = sigma E'),
    ('Electric field', 'Drift velocity', 'prerequisite', 'SOURCE_EXPLICIT', 'p.242-243, field drives average electron drift'),
    ('Drift velocity', 'Electric current', 'prerequisite', 'SOURCE_EXPLICIT', 'p.243, I = n A v_d e'),
    ('Drift velocity', 'Current density', 'prerequisite', 'SOURCE_EXPLICIT', 'p.243, J = n v_d e'),
    ('Electric current', 'Galvanometer', 'prerequisite', 'SOURCE_EXPLICIT', 'p.254, measures small electric currents'),
    ('Galvanometer', 'Shunt resistance', 'prerequisite', 'SOURCE_EXPLICIT', 'p.255, parallel low resistance converts galvanometer to ammeter'),
    ('Shunt resistance', 'Ammeter', 'prerequisite', 'SOURCE_SUPPORTED', 'p.255, galvanometer + shunt forms ammeter'),
    ('Galvanometer', 'Multiplier resistance', 'prerequisite', 'SOURCE_EXPLICIT', 'p.256, series high resistance converts galvanometer to voltmeter'),
    ('Multiplier resistance', 'Voltmeter', 'prerequisite', 'SOURCE_SUPPORTED', 'p.256, galvanometer + multiplier forms voltmeter'),
    ('Series circuit', 'Potential divider', 'prerequisite', 'SOURCE_EXPLICIT', 'p.257, series resistors divide source voltage'),
    ('Potential divider', 'Potentiometer', 'prerequisite', 'SOURCE_EXPLICIT', 'p.258, adjustable voltage divider using sliding contact'),
    ('Galvanometer', 'Potentiometer', 'prerequisite', 'SOURCE_SUPPORTED', 'p.259, null-deflection balance detection'),
    ('Resistance', 'Wheatstone bridge', 'prerequisite', 'SOURCE_EXPLICIT', 'p.261, four-resistor bridge measuring unknown resistance'),
    ('Galvanometer', 'Wheatstone bridge', 'prerequisite', 'SOURCE_EXPLICIT', 'p.261, detects balanced bridge (zero current)'),
    ('Electric current', 'Kirchhoff''s first rule (junction rule)', 'prerequisite', 'SOURCE_EXPLICIT', 'p.266, sum currents in = sum currents out'),
    ('Law of conservation of charge', 'Kirchhoff''s first rule (junction rule)', 'prerequisite', 'SOURCE_EXPLICIT', 'p.266, based on conservation of charge'),
    ('Electric potential difference', 'Kirchhoff''s second rule (loop rule)', 'prerequisite', 'SOURCE_EXPLICIT', 'p.266, sum of emfs = sum of IR drops around loop'),
    -- Section 6.6-6.7: Capacitors and Home Circuits (pp. 270-282)
    ('Electric charge', 'Capacitor', 'prerequisite', 'SOURCE_EXPLICIT', 'p.270-271, stores electric charge'),
    ('Electric potential difference', 'Capacitance', 'prerequisite', 'SOURCE_EXPLICIT', 'p.271, C = Q / V'),
    ('Capacitor', 'Capacitance', 'prerequisite', 'SOURCE_EXPLICIT', 'p.271, defining property of a capacitor'),
    ('Capacitance', 'Farad (unit)', 'prerequisite', 'SOURCE_EXPLICIT', 'p.271, p.284, SI unit of capacitance'),
    ('Capacitor', 'Parallel-plate capacitor', 'prerequisite', 'SOURCE_EXPLICIT', 'p.271-272, two parallel plates'),
    ('Permittivity of free space', 'Parallel-plate capacitor', 'prerequisite', 'SOURCE_EXPLICIT', 'p.272, C = epsilon_0 A / d'),
    ('Capacitor', 'Dielectric', 'prerequisite', 'SOURCE_EXPLICIT', 'p.272-273, insulator inserted between plates'),
    ('Dielectric', 'Polarization (dielectric)', 'prerequisite', 'SOURCE_EXPLICIT', 'p.273, charge separation inside dielectric'),
    ('Polarization (dielectric)', 'Dielectric constant', 'prerequisite', 'SOURCE_SUPPORTED', 'p.273, reduces field and increases C = k C0'),
    ('Dielectric', 'Dielectric constant', 'prerequisite', 'SOURCE_EXPLICIT', 'p.273, k = C / C0'),
    ('Dielectric', 'Dielectric strength', 'prerequisite', 'SOURCE_EXPLICIT', 'p.274, max field before breakdown'),
    ('Capacitance', 'Capacitors in parallel', 'prerequisite', 'SOURCE_EXPLICIT', 'p.275-276, C_eq = C1 + C2 + ...'),
    ('Capacitance', 'Capacitors in series', 'prerequisite', 'SOURCE_EXPLICIT', 'p.276-277, 1/C_eq = 1/C1 + 1/C2 + ...'),
    ('Resistance', 'Resistor color code', 'prerequisite', 'SOURCE_EXPLICIT', 'p.281, labels resistor resistance and tolerance');

INSERT INTO concept_relationships (from_concept_id, to_concept_id, relationship_type, evidence_tier, notes)
SELECT f.id, t.id, r.rtype::relationship_type, r.tier::evidence_tier, r.notes
FROM _g11_u6_rel r
JOIN canonical_concepts f ON f.name = r.prereq
JOIN canonical_concepts t ON t.name = r.dependent
ON CONFLICT (from_concept_id, to_concept_id, relationship_type) DO NOTHING;

DO $$
DECLARE expected int; actual int;
BEGIN
    SELECT count(*) INTO expected FROM _g11_u6_rel;
    SELECT count(*) INTO actual
    FROM _g11_u6_rel r
    JOIN canonical_concepts f ON f.name = r.prereq
    JOIN canonical_concepts t ON t.name = r.dependent
    JOIN concept_relationships cr ON cr.from_concept_id = f.id
        AND cr.to_concept_id = t.id
        AND cr.relationship_type = r.rtype::relationship_type;
    IF actual <> expected THEN
        RAISE EXCEPTION 'G11 Unit 6 seed 062: expected % edges, found % (apply seeds 059-061 first)', expected, actual;
    END IF;
END $$;

COMMIT;
