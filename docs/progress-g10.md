# Physics Grade 10 Knowledge Graph — Progress

Updated after every seed. Read this file first to resume from the last completed step.

## Extraction Status
- Raw copy saved: `docs/physics-g10-extracted.raw.txt`
- Normalized file: `docs/physics-g10-extracted.txt` (NFKC: `ﬁ`→`fi` 716, `ﬂ`→`fl` 239, `Ω`→`Ω` 69, `µ`→`μ` 13, `ϵ`→`ε` 2; 258 `\f` form-feeds preserved)
- Verified units: 6 units only (no Unit 7+; PDF ends after Unit 6 p.249 Q22 + 3 blank pages)
  - `docs/g10-unit1-body.txt`: Unit 1 — Vector Quantities (pp. 1–20)
  - `docs/g10-unit2-body.txt`: Unit 2 — Uniformly Accelerated Motion (pp. 21–58)
  - `docs/g10-unit3-body.txt`: Unit 3 — Elasticity and Static Equilibrium of Rigid Body (pp. 59–90)
  - `docs/g10-unit4-body.txt`: Unit 4 — Static and Current Electricity (pp. 91–150)
  - `docs/g10-unit5-body.txt`: Unit 5 — Magnetism (pp. 151–176)
  - `docs/g10-unit6-body.txt`: Unit 6 — Electromagnetic Waves and Geometrical Optics (pp. 177–249)

## Existing DB Check (read-only)
- `subjects`: Physics
- `grades`: 9 only (Grade 10 inserted idempotently in seed `029`)
- Existing `canonical_concepts`: 151 rows (23 reused verbatim across Grade 10)
- Existing Grade 9 `subsections`: 31 rows

## Seeds Written (all dry-run only; NOTHING committed)
| File | Unit | Type | Status | Notes |
|---|---|---|---|---|
| `029_physics_g10_unit1_vectors.sql` | U1 | concepts | DRY-RUN-OK | 5 subsections, 26 links (3 reused G9, 23 new) |
| `030_physics_g10_unit1_relationships.sql` | U1 | relationships | DRY-RUN-OK | 33 edges (30 explicit, 3 supported) |
| `031_physics_g10_unit2_motion.sql` | U2 | concepts | DRY-RUN-OK | 6 subsections, 28 links (13 reused G9, 15 new) |
| `032_physics_g10_unit2_relationships.sql` | U2 | relationships | DRY-RUN-OK | 38 edges (36 explicit, 2 supported) |
| `033_physics_g10_unit3_elasticity_equilibrium.sql` | U3 | concepts | DRY-RUN-OK | 7 subsections, 29 links (1 reused G9, 28 new) |
| `034_physics_g10_unit3_relationships.sql` | U3 | relationships | DRY-RUN-OK | 37 edges (32 explicit, 5 supported) |
| `035_physics_g10_unit4_electrostatics.sql` | U4 | concepts | DRY-RUN-OK | 6 subsections, 22 links (22 new) |
| `036_physics_g10_unit4_circuits.sql` | U4 | concepts | DRY-RUN-OK | 6 subsections, 28 links (26 new; 2 reused in 4.12) |
| `037_physics_g10_unit4_relationships.sql` | U4 | relationships | DRY-RUN-OK | 67 edges (60 explicit, 7 supported) |
| `038_physics_g10_unit5_magnetism.sql` | U5 | concepts | DRY-RUN-OK | 8 subsections, 23 links (23 new) |
| `039_physics_g10_unit5_relationships.sql` | U5 | relationships | DRY-RUN-OK | 31 edges (28 explicit, 3 supported) |
| `040_physics_g10_unit6_em_and_optics_laws.sql` | U6 | concepts | DRY-RUN-OK | 4 subsections, 29 links (6 reused G9, 23 new) |
| `041_physics_g10_unit6_mirrors_and_lenses.sql` | U6 | concepts | DRY-RUN-OK | 1 subsection, 21 links (21 new) |
| `042_physics_g10_unit6_eye_and_color.sql` | U6 | concepts | DRY-RUN-OK | 4 subsections, 19 links (19 new) |
| `043_physics_g10_unit6_relationships.sql` | U6 | relationships | DRY-RUN-OK | 81 edges (77 explicit, 4 supported) |
| `044_physics_g10_cross_grade_relationships.sql` | G9→G10 / G10 | relationships | DRY-RUN-OK | 52 edges (41 supported, 11 pedagogical) |

**Full combined dry run (`029`–`044` together):** `DRY RUN OK (rolled back)`.

## Totals
- **16 seed files** (`029`–`044`)
- **47 subsections** across 6 units
- **200 new unique canonical concepts** + **23 reused Grade 9 canonical concepts** = **223 concepts appearing in Grade 10**
- **225 `concept_occurrences` links**
- **339 `concept_relationships` edges**
  - `SOURCE_EXPLICIT`: 263
  - `SOURCE_SUPPORTED`: 65
  - `PEDAGOGICAL_INFERENCE`: 11
  - `UNRESOLVED`: 0
  - By type: `prerequisite` 332, `continuation` 5, `deepening` 2

## Next Unit / Chunk To Do
- **Done (dry-run stage).** Review `docs/review-g10.md`, then decide whether to commit seeds `029`–`044` in order (nothing has been committed).

## Open Doubts
- Full list of textbook typos, rounding errors, and typography notes is in `docs/review-g10.md`.
