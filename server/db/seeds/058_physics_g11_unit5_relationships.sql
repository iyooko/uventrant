-- Seed: prerequisite graph edges for Physics Grade 11, Unit 5 "Heat Conduction and Calorimetry".
-- Convention: from_concept = the prerequisite, to_concept = the dependent concept.
-- Tiers follow migration 002: SOURCE_EXPLICIT / SOURCE_SUPPORTED / PEDAGOGICAL_INFERENCE / UNRESOLVED.
-- Requires seeds 056 and 057 applied. Idempotent.
-- Safety: aborts (and rolls back) if any edge fails to resolve.

BEGIN;

CREATE TEMP TABLE _g11_u5_rel (prereq text, dependent text, rtype text, tier text, notes text) ON COMMIT DROP;

INSERT INTO _g11_u5_rel (prereq, dependent, rtype, tier, notes) VALUES
    -- Section 5.1: Concept of heat (pp. 176-177)
    ('Temperature', 'Heat', 'prerequisite', 'SOURCE_EXPLICIT', 'p.176-177, heat flows due to temperature difference'),
    ('Heat', 'Thermal equilibrium', 'prerequisite', 'SOURCE_EXPLICIT', 'p.177, no net heat transfer at equal temperatures'),
    ('Temperature', 'Internal energy', 'prerequisite', 'SOURCE_SUPPORTED', 'p.177, heating raises T and internal energy'),
    ('Internal energy', 'Heat', 'prerequisite', 'SOURCE_SUPPORTED', 'p.177, cooling releases internal energy as heat'),
    ('Heat', 'Thermodynamic work', 'prerequisite', 'SOURCE_SUPPORTED', 'p.177, heat supplied converts to internal energy and work'),
    -- Section 5.2: Heat transfer mechanisms (pp. 179-182)
    ('Heat', 'Conduction (heat transfer)', 'prerequisite', 'SOURCE_EXPLICIT', 'p.179, heat transfer mechanism'),
    ('Conduction (heat transfer)', 'Thermal conductor', 'prerequisite', 'SOURCE_EXPLICIT', 'p.180, materials that conduct heat well'),
    ('Conduction (heat transfer)', 'Thermal insulator', 'prerequisite', 'SOURCE_EXPLICIT', 'p.180, poor heat conductors'),
    ('Heat', 'Convection', 'prerequisite', 'SOURCE_EXPLICIT', 'p.179, p.181, heat transfer mechanism in fluids'),
    ('Heat', 'Radiation (heat transfer)', 'prerequisite', 'SOURCE_EXPLICIT', 'p.179, p.181-182, heat transfer via EM waves'),
    -- Section 5.3: Heat capacity (pp. 183-184)
    ('Heat', 'Heat capacity', 'prerequisite', 'SOURCE_EXPLICIT', 'p.183, C = Q / delta T'),
    ('Temperature', 'Heat capacity', 'prerequisite', 'SOURCE_EXPLICIT', 'p.183, C = Q / delta T'),
    ('Heat capacity', 'Specific heat capacity', 'prerequisite', 'SOURCE_EXPLICIT', 'p.184, c = C / m'),
    -- Section 5.4: Thermal expansion (pp. 186-194)
    ('Temperature', 'Thermal expansion', 'prerequisite', 'SOURCE_EXPLICIT', 'p.186, size change in response to temperature change'),
    ('Thermal expansion', 'Linear expansion', 'prerequisite', 'SOURCE_EXPLICIT', 'p.187, one-dimensional expansion'),
    ('Linear expansion', 'Coefficient of linear expansion', 'prerequisite', 'SOURCE_EXPLICIT', 'p.187, delta L = alpha L0 delta T'),
    ('Thermal expansion', 'Area expansion', 'prerequisite', 'SOURCE_EXPLICIT', 'p.189, surface expansion'),
    ('Coefficient of linear expansion', 'Area expansion', 'prerequisite', 'SOURCE_EXPLICIT', 'p.189, beta = 2 alpha'),
    ('Thermal expansion', 'Volume expansion', 'prerequisite', 'SOURCE_EXPLICIT', 'p.190, three-dimensional expansion'),
    ('Coefficient of linear expansion', 'Volume expansion', 'prerequisite', 'SOURCE_EXPLICIT', 'p.191, gamma = 3 alpha'),
    ('Volume expansion', 'Anomalous expansion of water', 'prerequisite', 'SOURCE_EXPLICIT', 'p.190, water contracts between 0 and 4 deg C'),
    ('Volume expansion', 'Real and apparent expansion coefficients', 'prerequisite', 'SOURCE_EXPLICIT', 'p.192, gamma_r = gamma_a + gamma_c'),
    ('Coefficient of linear expansion', 'Bimetallic strip', 'prerequisite', 'SOURCE_EXPLICIT', 'p.194, two bonded metals with different alpha'),
    ('Bimetallic strip', 'Thermostat', 'prerequisite', 'SOURCE_EXPLICIT', 'p.194, temperature switch using bimetallic strip'),
    -- Section 5.5: Change of phase (pp. 196-201)
    ('Phase (state of matter)', 'Phase change', 'prerequisite', 'SOURCE_EXPLICIT', 'p.197, transition from one phase to another'),
    ('Heat', 'Phase change', 'prerequisite', 'SOURCE_EXPLICIT', 'p.196-197, adding/removing heat drives phase change'),
    ('Phase change', 'Latent heat', 'prerequisite', 'SOURCE_EXPLICIT', 'p.197, Q = mL at constant temperature'),
    ('Latent heat', 'Latent heat of fusion', 'prerequisite', 'SOURCE_EXPLICIT', 'p.197, solid to liquid latent heat'),
    ('Latent heat of fusion', 'Melting point', 'prerequisite', 'SOURCE_EXPLICIT', 'p.197, temperature where fusion occurs'),
    ('Latent heat', 'Latent heat of vaporization', 'prerequisite', 'SOURCE_EXPLICIT', 'p.197-198, liquid to gas latent heat'),
    ('Latent heat of vaporization', 'Boiling point', 'prerequisite', 'SOURCE_EXPLICIT', 'p.198, temperature where liquid turns to vapor'),
    ('Phase change', 'Phase diagram', 'prerequisite', 'SOURCE_EXPLICIT', 'p.199, P-T graph of states and phase curves'),
    ('Phase diagram', 'Triple point', 'prerequisite', 'SOURCE_EXPLICIT', 'p.200, point where three curves meet'),
    ('Phase change', 'Sublimation', 'prerequisite', 'SOURCE_EXPLICIT', 'p.200, solid directly to vapor'),
    ('Phase diagram', 'Critical point', 'prerequisite', 'SOURCE_EXPLICIT', 'p.200-201, liquid-gas boundary terminates'),
    ('Critical point', 'Supercritical fluid', 'prerequisite', 'SOURCE_EXPLICIT', 'p.201, single phase above critical temperature'),
    -- Section 5.6: Calorimetry (pp. 203-211)
    ('Heat', 'Calorimetry', 'prerequisite', 'SOURCE_EXPLICIT', 'p.203, measurement of heat exchanged'),
    ('Specific heat capacity', 'Calorimetry', 'prerequisite', 'SOURCE_EXPLICIT', 'p.203, measures specific heat capacity'),
    ('Latent heat', 'Calorimetry', 'prerequisite', 'SOURCE_EXPLICIT', 'p.203, p.209, measures specific latent heat'),
    ('Calorimetry', 'Calorimeter', 'prerequisite', 'SOURCE_EXPLICIT', 'p.203, device used in calorimetry'),
    ('Calorimetry', 'Law of calorimetry (heat exchange)', 'prerequisite', 'SOURCE_EXPLICIT', 'p.203, p.215, Q_gained = Q_lost');

INSERT INTO concept_relationships (from_concept_id, to_concept_id, relationship_type, evidence_tier, notes)
SELECT f.id, t.id, r.rtype::relationship_type, r.tier::evidence_tier, r.notes
FROM _g11_u5_rel r
JOIN canonical_concepts f ON f.name = r.prereq
JOIN canonical_concepts t ON t.name = r.dependent
ON CONFLICT (from_concept_id, to_concept_id, relationship_type) DO NOTHING;

DO $$
DECLARE expected int; actual int;
BEGIN
    SELECT count(*) INTO expected FROM _g11_u5_rel;
    SELECT count(*) INTO actual
    FROM _g11_u5_rel r
    JOIN canonical_concepts f ON f.name = r.prereq
    JOIN canonical_concepts t ON t.name = r.dependent
    JOIN concept_relationships cr ON cr.from_concept_id = f.id
        AND cr.to_concept_id = t.id
        AND cr.relationship_type = r.rtype::relationship_type;
    IF actual <> expected THEN
        RAISE EXCEPTION 'G11 Unit 5 seed 058: expected % edges, found % (apply seeds 056-057 first)', expected, actual;
    END IF;
END $$;

COMMIT;
