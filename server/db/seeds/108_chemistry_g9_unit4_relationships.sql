-- Seed: prerequisite graph edges for Chemistry Grade 9, Unit 4 "Periodic Classification of Elements".
-- Convention: from_concept = the prerequisite, to_concept = the dependent concept.
-- Tiers follow migration 002: SOURCE_EXPLICIT / SOURCE_SUPPORTED / PEDAGOGICAL_INFERENCE / UNRESOLVED.
-- Requires seeds 104, 105, 106, 107 applied. Idempotent.
-- Checked against live DB: no duplicate pairs, no same-pair-different-type, no self-loops.
-- Safety: aborts (and rolls back) if any edge fails to resolve.

BEGIN;

CREATE TEMP TABLE _chem_g9_u4_rel (prereq text, dependent text, rtype text, tier text, notes text) ON COMMIT DROP;

INSERT INTO _chem_g9_u4_rel (prereq, dependent, rtype, tier, notes) VALUES
    -- Historical Development
    ('Chemical element', 'Periodic classification', 'prerequisite', 'SOURCE_EXPLICIT', 'p.110, elements arranged by atomic masses for periodic classification'),
    ('Periodicity', 'Periodic classification', 'prerequisite', 'SOURCE_EXPLICIT', 'p.110, periodic classification based on periodicity of properties'),
    ('Periodic classification', 'Dobereiner''s triads', 'prerequisite', 'SOURCE_EXPLICIT', 'p.111, Dobereiner''s triads are an early form of periodic classification'),
    ('Chemical element', 'Dobereiner''s triads', 'prerequisite', 'SOURCE_EXPLICIT', 'p.111, triads group three elements with similar properties'),
    ('Periodicity', 'Newland''s law of octaves', 'prerequisite', 'SOURCE_EXPLICIT', 'p.112, Newland observed periodicity every eighth element'),
    ('Chemical element', 'Newland''s law of octaves', 'prerequisite', 'SOURCE_EXPLICIT', 'p.112, elements arranged by atomic weight'),
    ('Periodic classification', 'Mendeleev''s periodic law', 'prerequisite', 'SOURCE_EXPLICIT', 'p.114, Mendeleev''s law formalizes periodic classification'),
    ('Chemical element', 'Mendeleev''s periodic law', 'prerequisite', 'SOURCE_EXPLICIT', 'p.114, properties are periodic functions of atomic weights'),
    ('Periodicity', 'Mendeleev''s periodic law', 'prerequisite', 'SOURCE_EXPLICIT', 'p.114, periodicity is the basis of Mendeleev''s law'),
    ('Mendeleev''s periodic law', 'Mendeleev''s periodic table', 'prerequisite', 'SOURCE_EXPLICIT', 'p.114, periodic table is the tabular expression of the law'),
    ('Period', 'Mendeleev''s periodic table', 'prerequisite', 'SOURCE_EXPLICIT', 'p.114, horizontal rows called periods'),
    ('Group', 'Mendeleev''s periodic table', 'prerequisite', 'SOURCE_EXPLICIT', 'p.114, vertical columns called groups'),
    ('Periodic law', 'Periodicity', 'prerequisite', 'SOURCE_EXPLICIT', 'p.115, periodicity explained by periodic law'),
    ('Period', 'Periodicity', 'prerequisite', 'SOURCE_EXPLICIT', 'p.115, elements in same period have same number of shells'),
    ('Group', 'Periodicity', 'prerequisite', 'SOURCE_EXPLICIT', 'p.115, elements in same group have same valence electrons'),
    ('Chemical element', 'Periodicity', 'prerequisite', 'SOURCE_EXPLICIT', 'p.115, chemical properties repeat periodically'),
    -- Modern Periodic Law
    ('Atomic number (Z)', 'Periodic law', 'prerequisite', 'SOURCE_EXPLICIT', 'p.119, modern periodic law uses atomic number not atomic weight'),
    ('Periodic classification', 'Periodic law', 'prerequisite', 'SOURCE_EXPLICIT', 'p.119, modern periodic law is the foundation of modern classification'),
    ('Periodic law', 'Period', 'prerequisite', 'SOURCE_EXPLICIT', 'p.119, periods are horizontal rows in the periodic table'),
    ('Periodic law', 'Group', 'prerequisite', 'SOURCE_EXPLICIT', 'p.119, groups are vertical columns in the periodic table'),

    ('Periodic law', 'Main group', 'prerequisite', 'SOURCE_EXPLICIT', 'p.121, main groups are Groups 1, 2, 13–18'),
    ('Periodic law', 'Subgroup', 'prerequisite', 'SOURCE_EXPLICIT', 'p.121, subgroups are Groups 3–12'),
    ('Electronic configuration', 'Main group', 'prerequisite', 'SOURCE_EXPLICIT', 'p.121, main group valence electrons in s and p orbitals'),
    ('Electronic configuration', 'Subgroup', 'prerequisite', 'SOURCE_EXPLICIT', 'p.121, subgroup valence electrons include d or f orbitals'),
    ('Electronic configuration', 's-block', 'prerequisite', 'SOURCE_EXPLICIT', 'p.121, s-block: last electron enters s orbital (ns1–2)'),
    ('Electronic configuration', 'p-block', 'prerequisite', 'SOURCE_EXPLICIT', 'p.121, p-block: last electron enters p orbital (ns2np1–6)'),
    ('Electronic configuration', 'd-block', 'prerequisite', 'SOURCE_EXPLICIT', 'p.121, d-block: last electron enters d orbital ((n-1)d1–10 ns0–2)'),
    ('Electronic configuration', 'f-block', 'prerequisite', 'SOURCE_EXPLICIT', 'p.122, f-block: last electron enters f orbital ((n-2)f1–14)'),
    ('Electronic configuration', 'Block', 'prerequisite', 'SOURCE_EXPLICIT', 'p.121, block defined by subshell receiving last electron'),
    ('Main group', 'Representative elements', 'prerequisite', 'SOURCE_EXPLICIT', 'p.123, representative elements are the main group elements'),
    ('Valence electron', 'Representative elements', 'prerequisite', 'SOURCE_EXPLICIT', 'p.123, representative elements have incompletely filled s or p subshells'),
    ('Electronic configuration', 'Representative elements', 'prerequisite', 'SOURCE_EXPLICIT', 'p.123, chemical properties predictable from valence configuration'),
    ('Valence electron', 'Alkali metals', 'prerequisite', 'SOURCE_EXPLICIT', 'p.123, alkali metals have one valence electron (ns1)'),
    ('Main group', 'Alkali metals', 'prerequisite', 'SOURCE_EXPLICIT', 'p.123, alkali metals are Group 1 main group elements'),
    ('Valence electron', 'Alkaline earth metals', 'prerequisite', 'SOURCE_EXPLICIT', 'p.123, alkaline earth metals have two valence electrons (ns2)'),
    ('Main group', 'Alkaline earth metals', 'prerequisite', 'SOURCE_EXPLICIT', 'p.123, alkaline earth metals are Group 2 main group elements'),
    ('Valence electron', 'Halogens', 'prerequisite', 'SOURCE_EXPLICIT', 'p.123, halogens have seven valence electrons (ns2np5)'),
    ('Main group', 'Halogens', 'prerequisite', 'SOURCE_EXPLICIT', 'p.123, halogens are Group 17 main group elements'),
    ('Valence electron', 'Noble gases', 'prerequisite', 'SOURCE_EXPLICIT', 'p.123, noble gases have filled valence shells (ns2np6, He 1s2)'),
    ('Main group', 'Noble gases', 'prerequisite', 'SOURCE_EXPLICIT', 'p.123, noble gases are Group 18 main group elements'),
    ('Chemical element', 'Representative elements', 'prerequisite', 'SOURCE_EXPLICIT', 'p.123, representative elements are specific chemical elements'),
    -- Periodic Trends
    ('Effective nuclear charge', 'Atomic radius', 'prerequisite', 'SOURCE_EXPLICIT', 'p.125, atomic radius determined by effective nuclear charge'),
    ('Shielding effect', 'Atomic radius', 'prerequisite', 'SOURCE_EXPLICIT', 'p.125, shielding reduces nuclear attraction increasing radius down group'),
    ('Period', 'Atomic radius', 'prerequisite', 'SOURCE_EXPLICIT', 'p.125, atomic radius decreases across a period'),
    ('Group', 'Atomic radius', 'prerequisite', 'SOURCE_EXPLICIT', 'p.125, atomic radius increases down a group'),
    ('Electronic configuration', 'Atomic radius', 'prerequisite', 'SOURCE_EXPLICIT', 'p.125, electron shells determine atomic size'),
    ('Atomic radius', 'Ionization energy', 'prerequisite', 'SOURCE_EXPLICIT', 'p.128, ionization energy is a function of atomic radius'),
    ('Effective nuclear charge', 'Ionization energy', 'prerequisite', 'SOURCE_EXPLICIT', 'p.128, higher effective nuclear charge increases ionization energy'),
    ('Shielding effect', 'Ionization energy', 'prerequisite', 'SOURCE_EXPLICIT', 'p.129, shielding lowers ionization energy down a group'),
    ('Period', 'Ionization energy', 'prerequisite', 'SOURCE_EXPLICIT', 'p.128, ionization energy increases across a period'),
    ('Group', 'Ionization energy', 'prerequisite', 'SOURCE_EXPLICIT', 'p.129, ionization energy decreases down a group'),
    ('Electronegativity', 'Electron affinity', 'prerequisite', 'SOURCE_EXPLICIT', 'p.131, electron affinity relates to electronegativity'),
    ('Atomic radius', 'Electron affinity', 'prerequisite', 'SOURCE_EXPLICIT', 'p.131, smaller radius favors electron gain'),
    ('Period', 'Electron affinity', 'prerequisite', 'SOURCE_EXPLICIT', 'p.133, electron affinity becomes more negative across a period'),
    ('Group', 'Electron affinity', 'prerequisite', 'SOURCE_EXPLICIT', 'p.133, electron affinity becomes less negative down a group'),
    ('Effective nuclear charge', 'Electronegativity', 'prerequisite', 'SOURCE_EXPLICIT', 'p.136, electronegativity increases with effective nuclear charge'),
    ('Atomic radius', 'Electronegativity', 'prerequisite', 'SOURCE_EXPLICIT', 'p.136, smaller atoms have higher electronegativity'),
    ('Ionization energy', 'Electronegativity', 'prerequisite', 'SOURCE_EXPLICIT', 'p.136, high ionization energy correlates with high electronegativity'),
    ('Electron affinity', 'Electronegativity', 'prerequisite', 'SOURCE_EXPLICIT', 'p.136, electron affinity and electronegativity both measure electron attraction'),
    ('Period', 'Electronegativity', 'prerequisite', 'SOURCE_EXPLICIT', 'p.136, electronegativity increases across a period'),
    ('Group', 'Electronegativity', 'prerequisite', 'SOURCE_EXPLICIT', 'p.136, electronegativity decreases down a group'),
    ('Electronegativity', 'Metallic character', 'prerequisite', 'SOURCE_EXPLICIT', 'p.136, metals have low electronegativity (electropositive)'),
    ('Electronegativity', 'Nonmetallic character', 'prerequisite', 'SOURCE_EXPLICIT', 'p.136, nonmetals have high electronegativity (electronegative)'),
    ('Period', 'Metallic character', 'prerequisite', 'SOURCE_EXPLICIT', 'p.136, metallic character decreases across a period'),
    ('Group', 'Metallic character', 'prerequisite', 'SOURCE_EXPLICIT', 'p.136, metallic character increases down a group'),
    ('Period', 'Nonmetallic character', 'prerequisite', 'SOURCE_EXPLICIT', 'p.136, nonmetallic character increases across a period'),
    ('Group', 'Nonmetallic character', 'prerequisite', 'SOURCE_EXPLICIT', 'p.136, nonmetallic character decreases down a group'),
    ('Atomic radius', 'Diagonal relationship', 'prerequisite', 'SOURCE_EXPLICIT', 'p.136, diagonal similarity due to opposing trends in charge density'),
    ('Ionization energy', 'Diagonal relationship', 'prerequisite', 'SOURCE_EXPLICIT', 'p.136, charge density affects ionization energy diagonally');

INSERT INTO concept_relationships (from_concept_id, to_concept_id, relationship_type, evidence_tier, notes)
SELECT f.id, t.id, r.rtype::relationship_type, r.tier::evidence_tier, r.notes
FROM _chem_g9_u4_rel r
JOIN canonical_concepts f ON f.name = r.prereq
JOIN canonical_concepts t ON t.name = r.dependent
ON CONFLICT (from_concept_id, to_concept_id, relationship_type) DO NOTHING;

DO $$
DECLARE expected int; actual int;
BEGIN
    SELECT count(*) INTO expected FROM _chem_g9_u4_rel;
    SELECT count(*) INTO actual
    FROM _chem_g9_u4_rel r
    JOIN canonical_concepts f ON f.name = r.prereq
    JOIN canonical_concepts t ON t.name = r.dependent
    JOIN concept_relationships cr ON cr.from_concept_id = f.id
        AND cr.to_concept_id = t.id
        AND cr.relationship_type = r.rtype::relationship_type;
    IF actual <> expected THEN
        RAISE EXCEPTION 'Chemistry G9 Unit 4 seed 108: expected % edges, found % (apply seeds 104-107 first)', expected, actual;
    END IF;
END $$;

COMMIT;