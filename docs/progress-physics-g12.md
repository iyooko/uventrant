# Physics Grade 12 Knowledge Graph — Progress

Updated after every seed. Read this file first to resume from the last completed step.

## Extraction Status
- PDF: `docs/grade-12-physics-new-curriculum--student-textbook-kehulumcom1759910068aff6.pdf` (186 PDF pages; printed page = PDF page − 6; Index on pp. 177–180)
- Text extraction note: `docs/physics-g12-extracted.txt` only contained the copyright page, so all 5 units were read directly from the PDF page images.
- Verified units: 5 units total
  - Unit 1 — Application of physics in other fields (pp. 1–23, 5 subsections)
  - Unit 2 — Two-dimensional motion (pp. 24–68, 5 subsections)
  - Unit 3 — Fluid Mechanics (pp. 69–116, 5 subsections)
  - Unit 4 — Electromagnetism (pp. 117–141, 7 subsections)
  - Unit 5 — Basics of electronics (pp. 142–176, 7 subsections)

## Existing DB Check (read-only)
- `subjects`: `Physics` (id 1)
- `grades`: `9` (id 1), `10` (id 13), `11` (id 26) — Grade `12` missing; inserted idempotently in seed `067` with `ON CONFLICT (number) DO NOTHING`
- Existing `canonical_concepts`: 543 rows (34 unique reused across Grade 12)
- Existing `textbook_units`: 19 rows (0 for Grade 12)
- Existing `subsections`: 115 rows (0 for Grade 12)
- Existing `concept_relationships`: 700 rows

## Seeds Written (all dry-run only; NOTHING committed)
| File | Unit | Type | Status | Notes |
|---|---|---|---|---|
| `067_physics_g12_unit1_applications.sql` | U1 | concepts | DRY-RUN-OK | Inserts Grade 12; 5 subsections, 34 links (13 reused, 21 new) |
| `068_physics_g12_unit1_relationships.sql` | U1 | relationships | DRY-RUN-OK | 20 edges (16 explicit, 4 supported) |
| `069_physics_g12_unit2_projectile_and_rotational.sql` | U2 | concepts | DRY-RUN-OK | 5 subsections, 20 links (5 reused, 15 new) |
| `070_physics_g12_unit2_dynamics_and_gravitation.sql` | U2 | concepts | DRY-RUN-OK | 17 links (3 reused, 14 new) |
| `071_physics_g12_unit2_relationships.sql` | U2 | relationships | DRY-RUN-OK | 37 edges (33 explicit, 4 supported) |
| `072_physics_g12_unit3_statics_and_pressure.sql` | U3 | concepts | DRY-RUN-OK | 5 subsections, 19 links (3 reused, 16 new) |
| `073_physics_g12_unit3_buoyancy_flow_and_safety.sql` | U3 | concepts | DRY-RUN-OK | 14 links (14 new) |
| `074_physics_g12_unit3_relationships.sql` | U3 | relationships | DRY-RUN-OK | 35 edges (32 explicit, 3 supported) |
| `075_physics_g12_unit4_fields_and_current.sql` | U4 | concepts | DRY-RUN-OK | 7 subsections, 12 links (10 reused, 2 new) |
| `076_physics_g12_unit4_induction_and_transformers.sql` | U4 | concepts | DRY-RUN-OK | 16 links (16 new) |
| `077_physics_g12_unit4_relationships.sql` | U4 | relationships | DRY-RUN-OK | 28 edges (24 explicit, 4 supported) |
| `078_physics_g12_unit5_semiconductors_and_diodes.sql` | U5 | concepts | DRY-RUN-OK | 7 subsections, 21 links (21 new) |
| `079_physics_g12_unit5_transistors_and_logic.sql` | U5 | concepts | DRY-RUN-OK | 18 links (18 new) |
| `080_physics_g12_unit5_relationships.sql` | U5 | relationships | DRY-RUN-OK | 51 edges (48 explicit, 3 supported) |
| `081_physics_g12_cross_grade_relationships.sql` | G9–11→12 | relationships | DRY-RUN-OK | 40 edges (0 explicit, 40 supported) |

**Full combined dry run (`067`–`081` together):** `COMBINED DRY RUN OK (rolled back)`.

## Totals
- **15 seed files** (`067`–`081`: 9 concept, 6 relationship)
- **29 subsections** across 5 units
- **137 new unique canonical concepts** + **34 reused Grade 9–11 canonical concepts** = **171 `concept_occurrences` links**
- **211 `concept_relationships` edges**
  - `SOURCE_EXPLICIT`: 157
  - `SOURCE_SUPPORTED`: 54
  - `PEDAGOGICAL_INFERENCE`: 0
  - By type: `prerequisite` 200, `continuation` 11
  - Duplicates vs DB: **0** | Duplicates within G12: **0** | Same-pair-different-type: **0** | Self-loops: **0** | Person concepts/edges: **0**

## Next Step
- **Done (dry-run stage).** Review `docs/review-physics-g12.md`, then decide whether to commit seeds `067`–`081` in order.
