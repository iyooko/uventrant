# Physics Grade 12 Knowledge Graph — Review

All seeds (`067`–`081`) have been written and verified via a combined rolled-back dry run (`BEGIN; ... ROLLBACK;`, **no `--commit`**) against the live database. Zero existing Grade 9–11 seeds (`001`–`066a`) were modified. Zero duplicate `(from, to, relationship_type)` edges (vs live DB or within G12), zero same-pair-different-type conflicts, zero self-loops, zero reversed edges, and zero person concepts or person edges exist.

## Overall Totals
- **Seed files created:** 15 (`067`–`081`: 9 concept, 6 relationship)
- **Units:** 5 (verified textbook ends at Unit 5 End-of-Unit Questions p. 176, followed by Index pp. 177–180)
- **Subsections:** 29
- **Canonical concepts:** 137 new unique + 34 reused Grade 9–11 unique
- **Concept-to-subsection links (`concept_occurrences`):** 171
- **Relationship edges (`concept_relationships`):** 211
  - `SOURCE_EXPLICIT`: **157**
  - `SOURCE_SUPPORTED`: **54**
  - `PEDAGOGICAL_INFERENCE`: **0**
  - By `relationship_type`: `prerequisite` **200**, `continuation` **11**
- **Combined dry run (`067`–`081`):** `COMBINED DRY RUN OK (rolled back)`
- **Database note:** `grades` row `12` did not exist yet; seed `067` inserts it idempotently with `ON CONFLICT (number) DO NOTHING`.

---

## Summary Table by Seed

| Seed File | Unit | Subsections | Concepts (Reused / New) | Links | Edges | Explicit / Supported |
|---|---:|---:|---:|---:|---:|---|
| `067_physics_g12_unit1_applications.sql` | U1 | 5 | 34 (13 / 21) | 34 | — | — |
| `068_physics_g12_unit1_relationships.sql` | U1 | — | — | — | 20 | 16 / 4 |
| `069_physics_g12_unit2_projectile_and_rotational.sql` | U2 | 5 | 20 (5 / 15) | 20 | — | — |
| `070_physics_g12_unit2_dynamics_and_gravitation.sql` | U2 | — | 17 (3 / 14) | 17 | — | — |
| `071_physics_g12_unit2_relationships.sql` | U2 | — | — | — | 37 | 33 / 4 |
| `072_physics_g12_unit3_statics_and_pressure.sql` | U3 | 5 | 19 (3 / 16) | 19 | — | — |
| `073_physics_g12_unit3_buoyancy_flow_and_safety.sql` | U3 | — | 14 (0 / 14) | 14 | — | — |
| `074_physics_g12_unit3_relationships.sql` | U3 | — | — | — | 35 | 32 / 3 |
| `075_physics_g12_unit4_fields_and_current.sql` | U4 | 7 | 12 (10 / 2) | 12 | — | — |
| `076_physics_g12_unit4_induction_and_transformers.sql` | U4 | — | 16 (0 / 16) | 16 | — | — |
| `077_physics_g12_unit4_relationships.sql` | U4 | — | — | — | 28 | 24 / 4 |
| `078_physics_g12_unit5_semiconductors_and_diodes.sql` | U5 | 7 | 21 (0 / 21) | 21 | — | — |
| `079_physics_g12_unit5_transistors_and_logic.sql` | U5 | — | 18 (0 / 18) | 18 | — | — |
| `080_physics_g12_unit5_relationships.sql` | U5 | — | — | — | 51 | 48 / 3 |
| `081_physics_g12_cross_grade_relationships.sql` | G9–11→12 | — | — | — | 40 | 0 / 40 |

---

## Textbook Errors & Typos Caught (Not Propagated Into Definitions)

- **Unit 1 (Application of physics in other fields):**
  - `p. 6`: States *"centripetal force and centrifugal force"* keep objects in orbit (centrifugal force is a fictitious rotating-frame force; gravity alone provides the centripetal force).
  - `p. 12`: Prints *"revere is also true"* (typo for *reverse*).
  - `p. 13`: Calls a proton a *"free hydrogen atom (proton without electrons)"* (a proton is a hydrogen ion `H+`, not a neutral hydrogen atom).
  - `p. 14`: CT scan text references *"Figure 1.18"* (actually an ultrasound image) and says *"opposite direction"* instead of *opposite side*.
  - `p. 15`: Prints *"20 KHz"* (should be `kHz`).
  - `p. 18`: Explains cruise missile thrust as accelerating exhaust gas *"to conserve momentum"* (thrust accelerates the missile by Newton's 3rd law / momentum conservation of missile + exhaust).

- **Unit 2 (Two-dimensional motion):**
  - `p. 25, p. 29`: Broken figure references (`Figure ??`).
  - `p. 33–34`: Discussion 2.4 Q2 options (b)–(d) spill onto p. 34.
  - `p. 41`: Figure 2.10 labels the hand *"Clockwise Rotation"* while the fingers curl counterclockwise looking from above (thumb points up).
  - `p. 42–43 Ex 2.5`: Asks for *average angular velocity*, then computes *average angular acceleration* (`10 rad/s^2`) instead of `(30 + 50) / 2 = 40 rad/s`.
  - `p. 44 Ex 2.7`: Writes `(3 rad/s^2)^2` in `ω_f^2 = ω_0^2 + 2αΔθ` (extraneous square, though the numerical answer `61.68 rad/s` uses `3`).
  - `p. 46 Ex 2.10`: Prints `Δt = 5 min = 5 × 60 = 3000 s` (should be `300 s`, though the division `2000 / 300` was evaluated correctly).
  - `p. 51 Ex 2.14`: Prints `τ_2 = 107.4 Nm` instead of `τ_3 = 107.4 Nm`.
  - `p. 52 Ex 2.15`: Prints `I = 164 kg·m^2` for `4(9) + 2(4) + 3(16)` (actual sum is `92 kg·m^2`).
  - `p. 57 Table 2.2`: Unit column prints `T^2/R^3(^2/m^3)` (missing `s`).
  - `p. 57–58 Ex 2.18`: Computes Pluto's orbital period as `T_P = 9.0 × 10^14 days` (actual `≈ 9.04 × 10^4 days ≈ 248 years`).
  - `p. 58 Ex 2.19`: Asks *"what is this distance in Earth years?"* (means *orbital period*).
  - `p. 59 Fig 2.22`: Labels both action–reaction gravitational force arrows `F_21` instead of `F_12` and `F_21`.
  - `p. 62`: Prints *"speed of the plane about the sun"* (typo for *planet*) and omits units `s^2/m^3` on `K ≈ 2.97 × 10^-19`.

- **Unit 3 (Fluid Mechanics):**
  - `p. 74 Ex 3.1`: Prints `are` (area), `wait` (weight), `KPa` (`kPa`).
  - `p. 75 Ex 3.3`: Compares numerical values of pressure (`Pa`) and force (`N`), claiming pressure *"is far greater than the force"* (incommensurable dimensions).
  - `p. 76–77`: Spells `P_guage` / `guage` (gauge).
  - `p. 81 Ex 3.7`: Prints `P = ??(R/M)T` (broken symbol).
  - `p. 86`: Skips `Exercise 3.3` (jumps from `3.2` to `3.4`).
  - `p. 90 Ex 3.9`: Prints `P_amt` (`P_atm`) and `1.03 K kg/m^3` (`1.03 × 10^3 kg/m^3`).
  - `p. 94 Ex 3.10`: States mercury density `13,595 kg/m^3` then substitutes `13,570 kg/m^3`, and cites *"Eq. 3.11"* instead of `Eq. 3.10`.
  - `p. 95`: Calls `g` *"gravitational constant"* instead of *acceleration due to gravity*.
  - `p. 96 Ex 3.11`: Cites nonexistent *"Eq. 3.12"* for manometer.
  - `p. 99 Ex 3.12`: Prints `Figure ??` and `sea waster` (seawater).
  - `p. 106 Ex 3.16`: Prints `(m^-3/L)` instead of `(10^-3 m^3/L)`.
  - `p. 115 Q21b`: Asks for gauge pressure after a constriction even though the quantitative Bernoulli equation was never presented in Section 3.4.
  - `p. 115 Q22`: Prints `(170.0 kg)(9.80 N/kg^2) = 686 N` (typos for `70.0 kg` and `N/kg`).

- **Unit 4 (Electromagnetism):**
  - `p. 122`: States Ampere's law as magnetic field proportional to current with constant `μ_0`, omitting the closed-loop path integral `∮ B · dl = μ_0 I_enc` (or `1/(2πr)` geometry).
  - `p. 123`: Calls the right-hand grip rule *"Fleming's Right Hand Rule"* (cleaned up in seed `075` description).
  - `p. 128 Exercise 4.4 Q2`: Refers to a *"circular loop"* as a *"square loop"*.
  - `p. 129, 139`: Typos *"Lenze's law"*, *"magnetic flusx"*, `1.01 mv` (`mV` on p. 130).
  - `p. 134 Exercise 4.6 Q1`: Asks for secondary coil current even though `I_p / I_s = N_s / N_p` was not taught in Section 4.6.
  - `p. 141 Q9`: Prints *"step-upmor"* (*step-up or*).

- **Unit 5 (Basics of electronics):**
  - `p. 144, p. 148`: Broken figure references (`Figure ??b`, `Figure ??).5.6`).
  - `p. 154`: References *"section 5.5"* for logic gates (logic gates are in **Section 5.6**).
  - `p. 157 Fig 5.18`: Text says arrows show electron current opposite hole current, while Fig 5.18b schematic keeps the conventional-current emitter arrow.
  - `p. 158`: Typo *"common-emmiter"* and oversimplifies CB/CC gains as *"no current gain"* / *"no voltage gain"* (rather than `α < 1` and `A_v ≈ 1`).
  - `p. 170 Exercise 5.3`: Figure 5.33 (a) and (b) print identical NAND truth tables.
  - `p. 176 Q11–Q12`: Asks for CE amplifier phase relationship and common-base current gain `α = I_C / I_E`, neither of which was defined in Section 5.4.
