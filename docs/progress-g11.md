# Physics Grade 11 Knowledge Graph — Progress

Updated after every seed. Read this file first to resume from the last completed step.

## Extraction Status
- PDF: `docs/grade-11-physics-new-curriculum--student-textbook-kehulumcom17551049158ab7.pdf` (338 PDF pages, all non-empty)
- Raw copy saved: `docs/physics-g11-extracted.raw.txt`
- Normalized file: `docs/physics-g11-extracted.txt` (decoded 102 custom `/gidNNNNN` glyph IDs — 190,007 occurrences, 0 unmapped — plus NFKC normalization and pypdf `/f_`/`/T_` ligature fixes)
- Verified units: 7 units total (printed page = PDF page − 6; PDF ends after Unit 7 End-of-Unit Questions on p. 329 + 3 blank/watermark pages)
  - `docs/g11-unit1-body.txt`: Unit 1 — Physics and Human Society (pp. 1–16)
  - `docs/g11-unit2-body.txt`: Unit 2 — Vectors (pp. 17–46)
  - `docs/g11-unit3-body.txt`: Unit 3 — Motion in One and Two Dimensions (pp. 47–94)
  - `docs/g11-unit4-body.txt`: Unit 4 — Dynamics (pp. 95–174)
  - `docs/g11-unit5-body.txt`: Unit 5 — Heat Conduction and Calorimetry (pp. 175–216)
  - `docs/g11-unit6-body.txt`: Unit 6 — Electrostatics and Electric Circuit (pp. 217–286; note textbook skips numbering `6.5`)
  - `docs/g11-unit7-body.txt`: Unit 7 — Nuclear Physics (pp. 287–329)

## Existing DB Check (read-only)
- `subjects`: `Physics` (id 1)
- `grades`: `9` (id 1), `10` (id 13) — Grade `11` missing; inserted idempotently in seed `045` with `ON CONFLICT DO NOTHING`
- Existing `canonical_concepts`: 351 rows (87 unique reused across Grade 11)
- Existing `textbook_units`: 12 rows (0 for Grade 11)
- Existing `subsections`: 78 rows (0 for Grade 11)
- Existing `concept_relationships`: 398 rows

## Seeds Written (all dry-run only; NOTHING committed)
| File | Unit | Type | Status | Notes |
|---|---|---|---|---|
| `045_physics_g11_unit1_society.sql` | U1 | concepts | DRY-RUN-OK | Inserts Grade 11; 5 subsections, 26 links (5 reused, 21 new) |
| `046_physics_g11_unit1_relationships.sql` | U1 | relationships | DRY-RUN-OK | 17 edges (8 explicit, 9 supported) |
| `047_physics_g11_unit2_vectors.sql` | U2 | concepts | DRY-RUN-OK | 4 subsections, 21 links (15 reused, 6 new) |
| `048_physics_g11_unit2_algebraic_and_product.sql` | U2 | concepts | DRY-RUN-OK | 13 links (6 reused, 7 new) |
| `049_physics_g11_unit2_relationships.sql` | U2 | relationships | DRY-RUN-OK | 26 edges (16 explicit, 10 supported) |
| `050_physics_g11_unit3_1d_motion.sql` | U3 | concepts | DRY-RUN-OK | 5 subsections, 19 links (15 reused, 4 new) |
| `051_physics_g11_unit3_vertical_and_circular.sql` | U3 | concepts | DRY-RUN-OK | 18 links (3 reused, 15 new) |
| `052_physics_g11_unit3_relationships.sql` | U3 | relationships | DRY-RUN-OK | 22 edges (18 explicit, 4 supported) |
| `053_physics_g11_unit4_forces_and_friction.sql` | U4 | concepts | DRY-RUN-OK | 6 subsections, 24 links (12 reused, 12 new) |
| `054_physics_g11_unit4_energy_and_momentum.sql` | U4 | concepts | DRY-RUN-OK | 26 links (7 reused, 18 new, 1 cross-sec) |
| `055_physics_g11_unit4_relationships.sql` | U4 | relationships | DRY-RUN-OK | 59 edges (49 explicit, 10 supported; removed 1 dup vs G10 seed 034) |
| `056_physics_g11_unit5_heat_and_expansion.sql` | U5 | concepts | DRY-RUN-OK | 6 subsections, 21 links (21 new) |
| `057_physics_g11_unit5_phase_and_calorimetry.sql` | U5 | concepts | DRY-RUN-OK | 15 links (15 new) |
| `058_physics_g11_unit5_relationships.sql` | U5 | relationships | DRY-RUN-OK | 41 edges (38 explicit, 3 supported) |
| `059_physics_g11_unit6_electrostatics.sql` | U6 | concepts | DRY-RUN-OK | 6 subsections, 18 links (11 reused, 7 new) |
| `060_physics_g11_unit6_circuits.sql` | U6 | concepts | DRY-RUN-OK | 23 links (12 reused, 11 new) |
| `061_physics_g11_unit6_capacitors_and_home.sql` | U6 | concepts | DRY-RUN-OK | 12 links (12 new) |
| `062_physics_g11_unit6_relationships.sql` | U6 | relationships | DRY-RUN-OK | 45 edges (39 explicit, 6 supported) |
| `063_physics_g11_unit7_nucleus_and_radioactivity.sql` | U7 | concepts | DRY-RUN-OK | 5 subsections, 29 links (2 reused, 27 new) |
| `064_physics_g11_unit7_applications_and_safety.sql` | U7 | concepts | DRY-RUN-OK | 18 links (18 new) |
| `065_physics_g11_unit7_relationships.sql` | U7 | relationships | DRY-RUN-OK | 58 edges (51 explicit, 7 supported) |
| `066_physics_g11_cross_grade_relationships.sql` | G9/10→11 | relationships | DRY-RUN-OK | 45 edges (40 supported, 5 pedagogical; removed 1 dup vs 049) |

**Full combined dry run (`045`–`066` together):** `DRY RUN OK (rolled back)`.

## Totals
- **22 seed files** (`045`–`066`: 14 concept, 8 relationship)
- **37 subsections** across 7 units
- **192 new unique canonical concepts** + **87 reused Grade 9/10 canonical concepts** = **279 distinct concepts appearing in Grade 11**
- **283 `concept_occurrences` links**
- **313 `concept_relationships` edges**
  - `SOURCE_EXPLICIT`: 219
  - `SOURCE_SUPPORTED`: 89
  - `PEDAGOGICAL_INFERENCE`: 5
  - `UNRESOLVED`: 0
  - By type: `prerequisite` 308, `continuation` 3, `deepening` 2
  - Duplicates vs DB: **0** | Duplicates within G11: **0** | Same-pair-different-type: **0** | Self-loops: **0**

## Next Step
- **Done (dry-run stage).** Review `docs/review-g11.md`, then decide whether to commit seeds `045`–`066` in order.

## Open Doubts
- Full list of textbook typos, numbering gaps, and arithmetic errors is in `docs/review-g11.md`.
