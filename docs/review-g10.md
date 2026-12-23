# Physics Grade 10 Knowledge Graph — Review

All seeds (`029`–`044`) have been written and verified via rolled-back dry runs (`node run-seed-temp.js`, **no `--commit`**). Zero existing Grade 9 seeds (`001`–`028`) were modified. Zero duplicate concepts, zero duplicate edges, and zero self-loops were found.

## Overall Totals
- **Seed files created:** 16 (`029`–`044`)
- **Units:** 6 (verified no Unit 7+; textbook ends at Unit 6 Review Q22, printed p. 249)
- **Subsections:** 47
- **Canonical concepts:** 200 new unique + 23 reused Grade 9 unique (223 distinct concepts linked in Grade 10)
- **Concept-to-subsection links (`concept_occurrences`):** 225
- **Relationship edges (`concept_relationships`):** 339
  - `SOURCE_EXPLICIT`: **263**
  - `SOURCE_SUPPORTED`: **65**
  - `PEDAGOGICAL_INFERENCE`: **11**
  - `UNRESOLVED`: **0**
  - By `relationship_type`: `prerequisite` **332**, `continuation` **5**, `deepening` **2**
- **Combined dry run (`029`–`044`):** `DRY RUN OK (rolled back)`

---

## Summary Table by Seed

| Seed File | Unit | Subsections | Concepts (Reused G9 / New) | Links | Edges | Explicit / Supported / Pedagogical |
|---|---:|---:|---:|---:|---:|---|
| `029_physics_g10_unit1_vectors.sql` | U1 | 5 | 26 (3 / 23) | 26 | — | — |
| `030_physics_g10_unit1_relationships.sql` | U1 | — | — | — | 33 | 30 / 3 / 0 |
| `031_physics_g10_unit2_motion.sql` | U2 | 6 | 28 (13 / 15) | 28 | — | — |
| `032_physics_g10_unit2_relationships.sql` | U2 | — | — | — | 38 | 36 / 2 / 0 |
| `033_physics_g10_unit3_elasticity_equilibrium.sql` | U3 | 7 | 29 (1 / 28) | 29 | — | — |
| `034_physics_g10_unit3_relationships.sql` | U3 | — | — | — | 37 | 32 / 5 / 0 |
| `035_physics_g10_unit4_electrostatics.sql` | U4 | 6 | 22 (0 / 22) | 22 | — | — |
| `036_physics_g10_unit4_circuits.sql` | U4 | 6 | 26 (0 / 26) | 28 | — | — |
| `037_physics_g10_unit4_relationships.sql` | U4 | — | — | — | 67 | 60 / 7 / 0 |
| `038_physics_g10_unit5_magnetism.sql` | U5 | 8 | 23 (0 / 23) | 23 | — | — |
| `039_physics_g10_unit5_relationships.sql` | U5 | — | — | — | 31 | 28 / 3 / 0 |
| `040_physics_g10_unit6_em_and_optics_laws.sql` | U6 | 4 | 29 (6 / 23) | 29 | — | — |
| `041_physics_g10_unit6_mirrors_and_lenses.sql` | U6 | 1 | 21 (0 / 21) | 21 | — | — |
| `042_physics_g10_unit6_eye_and_color.sql` | U6 | 4 | 19 (0 / 19) | 19 | — | — |
| `043_physics_g10_unit6_relationships.sql` | U6 | — | — | — | 81 | 77 / 4 / 0 |
| `044_physics_g10_cross_grade_relationships.sql` | G9→G10 / G10 | — | — | — | 52 | 0 / 41 / 11 |

---

## Detailed Breakdown by Unit & Seed

### Unit 1 — Vector Quantities (pp. 1–20)
- **Seed:** `029_physics_g10_unit1_vectors.sql` (also inserts Grade `10` into `grades` with `ON CONFLICT DO NOTHING`)
- **Subsections (5):**
  - `Scalars and Vectors` (p. 2)
  - `Vector representations` (p. 3)
  - `Vector addition and subtraction` (p. 6)
  - `Graphical method of vector addition` (p. 8)
  - `Vector resolution` (p. 14)
- **Concepts (26; 3 reused G9, 23 new):**
  - `Physical quantity` (p. 1, reused G9 U2)
  - `Scalar quantities` (p. 2, reused G9 U2)
  - `Vector quantities` (p. 2, reused G9 U2)
  - `Algebraic representation of a vector` (p. 3)
  - `Graphical representation of a vector` (p. 4)
  - `Tail of a vector` (p. 4)
  - `Head of a vector` (p. 4)
  - `Scale (vector diagram)` (p. 4)
  - `Zero vector` (p. 5)
  - `Unit vector` (p. 5)
  - `Equal vectors` (p. 5)
  - `Negative of a vector` (p. 5)
  - `Resultant vector` (p. 6)
  - `Vector addition` (p. 6)
  - `Vector subtraction` (p. 7)
  - `Graphical method of vector addition` (p. 8)
  - `Triangle law of vector addition` (p. 9)
  - `Parallelogram law of vector addition` (p. 10)
  - `Polygon law of vector addition` (p. 11)
  - `Addition of parallel vectors` (p. 12)
  - `Addition of anti-parallel vectors` (p. 12)
  - `Addition of perpendicular vectors` (p. 12)
  - `Vector resolution` (p. 14)
  - `Components of a vector` (p. 14)
  - `Graphical method of vector resolution` (p. 15)
  - `Trigonometric method of vector resolution` (p. 15)
- **Relationships seed:** `030_physics_g10_unit1_relationships.sql` — 33 edges (`SOURCE_EXPLICIT`: 30, `SOURCE_SUPPORTED`: 3).

### Unit 2 — Uniformly Accelerated Motion (pp. 21–58)
- **Seed:** `031_physics_g10_unit2_motion.sql`
- **Subsections (6):**
  - `Position and Displacement` (p. 22)
  - `Average velocity and instantaneous velocity` (p. 25)
  - `Acceleration` (p. 30)
  - `Equations of motion with constant acceleration` (p. 36)
  - `Graphical representation of uniformly accelerated motion` (p. 42)
  - `Relative velocity in one dimension` (p. 50)
- **Concepts (28; 13 reused G9, 15 new):**
  - `Frame of reference` (p. 22, reused G9 U3)
  - `Position` (p. 22, reused G9 U3)
  - `Distance` (p. 23, reused G9 U3)
  - `Displacement` (p. 23, reused G9 U3)
  - `Average speed` (p. 26, reused G9 U3)
  - `Velocity` (p. 26, reused G9 U3)
  - `Average velocity` (p. 26, reused G9 U3)
  - `Instantaneous velocity` (p. 27, reused G9 U3)
  - `Instantaneous speed` (p. 29, reused G9 U3)
  - `Acceleration` (p. 30, reused G9 U3)
  - `Deceleration` (p. 31, reused G9 U3)
  - `Average acceleration` (p. 31)
  - `Instantaneous acceleration` (p. 32)
  - `Uniform acceleration` (p. 36)
  - `Equations of uniformly accelerated motion` (p. 36)
  - `Free fall` (p. 39)
  - `Acceleration due to gravity` (p. 39, reused G9 U4)
  - `Equations of free fall` (p. 40)
  - `Position-time graph (uniform acceleration)` (p. 42)
  - `Tangent line` (p. 43)
  - `Slope of a position-time graph` (p. 43, reused G9 U3)
  - `Velocity-time graph (uniform acceleration)` (p. 45)
  - `Area under a velocity-time graph` (p. 45)
  - `Slope of a velocity-time graph` (p. 46)
  - `Acceleration-time graph` (p. 48)
  - `Area under an acceleration-time graph` (p. 48)
  - `Relative motion` (p. 51)
  - `Relative velocity` (p. 51)
- **Relationships seed:** `032_physics_g10_unit2_relationships.sql` — 38 edges (`SOURCE_EXPLICIT`: 36, `SOURCE_SUPPORTED`: 2).

### Unit 3 — Elasticity and Static Equilibrium of Rigid Body (pp. 59–90)
- **Seed:** `033_physics_g10_unit3_elasticity_equilibrium.sql`
- **Subsections (7):**
  - `Elasticity and plasticity` (p. 60)
  - `Density and specific gravity` (p. 63)
  - `Stress and Strain` (p. 67)
  - `The Young Modulus` (p. 72)
  - `Static equilibrium` (p. 77)
  - `First condition of equilibrium` (p. 78)
  - `Second condition of equilibrium` (p. 79)
- **Concepts (29; 1 reused G9, 28 new):**
  - `Rigid body` (p. 60)
  - `Deforming force` (p. 60)
  - `Elasticity` (p. 60)
  - `Elastic deformation` (p. 60)
  - `Plasticity` (p. 61)
  - `Plastic deformation` (p. 61)
  - `Elastic limit` (p. 61)
  - `Density` (p. 63)
  - `Specific gravity` (p. 64)
  - `Stress` (p. 67)
  - `Tensile stress` (p. 68)
  - `Compressive stress` (p. 68)
  - `Bulk stress` (p. 68)
  - `Shear stress` (p. 68)
  - `Strain` (p. 68)
  - `Tensile strain` (p. 69)
  - `Volumetric strain` (p. 69)
  - `Shearing strain` (p. 69)
  - `Hooke's law` (p. 69, reused G9 U6 — extended from `F_res = -kx` to `Stress = k × Strain`)
  - `Modulus of elasticity` (p. 69)
  - `Young modulus` (p. 72)
  - `Bulk modulus` (p. 70, 72)
  - `Shear modulus` (p. 70, 72)
  - `Static equilibrium` (p. 77)
  - `Free-body diagram` (p. 80)
  - `First condition of equilibrium` (p. 78)
  - `Dynamic equilibrium` (p. 79)
  - `Second condition of equilibrium` (p. 79)
  - `Torque` (p. 79)
- **Relationships seed:** `034_physics_g10_unit3_relationships.sql` — 37 edges (`SOURCE_EXPLICIT`: 32, `SOURCE_SUPPORTED`: 5).

### Unit 4 — Static and Current Electricity (pp. 91–150)
- **Seed 035 (`035_physics_g10_unit4_electrostatics.sql`) — Subsections (6):**
  - `Charges in Nature` (p. 92)
  - `Methods of Charging a Body` (p. 94)
  - `The electroscope` (p. 97)
  - `Electrical Discharge` (p. 99)
  - `Coulomb's law of electrostatics` (p. 102)
  - `The electric field` (p. 104)
- **Concepts in 035 (22 new):**
  - `Electricity` (p. 91), `Electric charge` (p. 92), `Law of conservation of charge` (p. 92), `Quantization of charge` (p. 93)
  - `Charging` (p. 94), `Charging by rubbing` (p. 94), `Charging by conduction` (p. 95), `Charging by induction` (p. 96)
  - `Electroscope` (p. 97)
  - `Discharging` (p. 99), `Electrical discharge` (p. 99), `Lightning` (p. 99), `Grounding` (p. 100), `Lightning rod` (p. 100)
  - `Coulomb's law` (p. 102), `Electrostatic constant (k)` (p. 102), `Permittivity of free space` (p. 102)
  - `Electric field` (p. 104), `Test charge` (p. 104), `Electric field lines` (p. 104), `Electric field strength` (p. 105), `Electric field due to a point charge` (p. 106)
- **Seed 036 (`036_physics_g10_unit4_circuits.sql`) — Subsections (6):**
  - `Electric circuits` (p. 107)
  - `Current, Voltage, and Ohm's Law` (p. 110)
  - `Combination of resistors in a circuit` (p. 120)
  - `Voltmeter and ammeter connection in a circuit` (p. 128)
  - `Electrical safety in general and local context` (p. 132)
  - `Electric projects` (p. 136)
- **Concepts in 036 (26 new, 28 links — `Series circuit` and `Parallel circuit` also linked to `Electric projects`):**
  - `Electric circuit` (p. 108), `Circuit diagram` (p. 108), `Load (electric circuit)` (p. 108), `Closed circuit` (p. 108), `Open circuit` (p. 108)
  - `Electric current` (p. 110), `Conventional current` (p. 111), `Electron current` (p. 111), `Electric potential difference` (p. 112), `Resistance` (p. 115), `Ohm's law` (p. 115), `Rheostat` (p. 116), `Ohmic materials` (p. 116), `Non-ohmic materials` (p. 116), `Resistivity` (p. 117), `Conductivity` (p. 117)
  - `Series circuit` (p. 121; also linked to p. 136), `Equivalent resistance` (p. 122), `Parallel circuit` (p. 122; also linked to p. 136)
  - `Voltmeter` (p. 129), `Ammeter` (p. 129), `Multimeter` (p. 130)
  - `Electric shock` (p. 132), `Fuse` (p. 133), `Case ground` (p. 133), `Ground-fault interrupter (GFI)` (p. 135)
- **Relationships seed:** `037_physics_g10_unit4_relationships.sql` — 67 edges (`SOURCE_EXPLICIT`: 60, `SOURCE_SUPPORTED`: 7).

### Unit 5 — Magnetism (pp. 151–176)
- **Seed:** `038_physics_g10_unit5_magnetism.sql`
- **Subsections (8):**
  - `Magnet` (p. 152)
  - `Magnetic Field` (p. 155)
  - `The Earth's magnetic field and the compass` (p. 159)
  - `Magnetic field of a current-carrying conductor` (p. 162)
  - `Magnetic force on a moving charge placed in a uniform magnetic field` (p. 165)
  - `Magnetic force on a current-carrying wire` (p. 167)
  - `Magnetic force between two parallel current-carrying wires` (p. 170)
  - `Applications of magnetism` (p. 171)
- **Concepts (23 new):**
  - `Magnetism` (p. 151), `Magnet` (p. 152), `Lodestone` (p. 152), `Permanent magnet` (p. 152), `Temporary magnet` (p. 153), `Electromagnet` (p. 153), `Magnetic poles` (p. 153)
  - `Magnetic monopole` (p. 158), `Magnetic field` (p. 155), `Magnetic field lines` (p. 155)
  - `Earth's magnetic field` (p. 159), `Compass` (p. 161)
  - `Magnetic field of a straight current-carrying wire` (p. 162), `Permeability of free space` (p. 162), `Right-hand rule (magnetic field)` (p. 163)
  - `Uniform magnetic field` (p. 165), `Magnetic force on a moving charge` (p. 165), `Right-hand rule (magnetic force)` (p. 166)
  - `Magnetic force on a current-carrying wire` (p. 167)
  - `Magnetic force between parallel current-carrying wires` (p. 170)
  - `Magnetic Resonance Imaging (MRI)` (p. 172), `Magnetic data storage` (p. 173), `Electric motor and generator (magnetic principle)` (p. 173)
- **Relationships seed:** `039_physics_g10_unit5_relationships.sql` — 31 edges (`SOURCE_EXPLICIT`: 28, `SOURCE_SUPPORTED`: 3).

### Unit 6 — Electromagnetic Waves and Geometrical Optics (pp. 177–249)
- **Seed 040 (`040_physics_g10_unit6_em_and_optics_laws.sql`) — Subsections (4):**
  - `Electromagnetic (EM) waves` (p. 178)
  - `EM Spectrum` (p. 180)
  - `Light as a wave` (p. 186)
  - `Laws of reflection & refraction` (p. 190)
- **Concepts in 040 (29; 6 reused G9, 23 new):**
  - `Optics` (p. 177, reused G9 U1), `Geometrical optics` (p. 177), `Mechanical wave` (p. 178, reused G9 U6), `Electromagnetic wave` (p. 178, reused G9 U6), `Transverse wave` (p. 178, reused G9 U6), `Longitudinal wave` (p. 178, reused G9 U6), `Radiant energy` (p. 179)
  - `Electromagnetic spectrum` (p. 180), `Radio waves` (p. 181), `Microwaves` (p. 181), `Infrared waves` (p. 182), `Visible light` (p. 182), `Ultraviolet rays` (p. 183), `X-rays` (p. 184), `Gamma rays` (p. 184)
  - `Speed of light` (p. 186), `Wave speed equation` (p. 187, reused G9 U6), `Light ray` (p. 188), `Ray diagram` (p. 188)
  - `Reflection of light` (p. 190), `Law of reflection` (p. 191), `Specular reflection` (p. 191), `Diffuse reflection` (p. 191), `Refraction of light` (p. 192), `Snell's law` (p. 193), `Refractive index` (p. 194), `Total internal reflection` (p. 196), `Optical fibre` (p. 198), `Dispersion of light` (p. 199)
- **Seed 041 (`041_physics_g10_unit6_mirrors_and_lenses.sql`) — Subsection (1):**
  - `Mirrors and lenses` (p. 203)
- **Concepts in 041 (21 new):**
  - `Mirror` (p. 203), `Plane mirror` (p. 204), `Virtual image` (p. 205), `Real image` (p. 209), `Inclined plane mirrors` (p. 205), `Spherical mirror` (p. 206), `Concave mirror` (p. 206), `Convex mirror` (p. 206), `Center of curvature (C)` (p. 207), `Pole (mirror)` (p. 207), `Principal axis` (p. 207), `Aperture` (p. 207), `Principal focus (F)` (p. 207), `Focal length (f)` (p. 207), `Mirror formula` (p. 212), `Magnification` (p. 213), `Lens` (p. 215), `Convex lens` (p. 216), `Concave lens` (p. 216), `Optical center (O)` (p. 216), `Lens formula` (p. 222)
- **Seed 042 (`042_physics_g10_unit6_eye_and_color.sql`) — Subsections (4):**
  - `Human eye and optical instruments` (p. 228)
  - `Primary colors of light and human vision` (p. 238)
  - `Color addition of light` (p. 240)
  - `Color subtraction of light using filters` (p. 241)
- **Concepts in 042 (19 new):**
  - `Human eye` (p. 228), `Power of accommodation` (p. 229), `Near point and far point` (p. 229), `Myopia (near-sightedness)` (p. 230), `Hypermetropia (far-sightedness)` (p. 231), `Presbyopia` (p. 231), `Simple microscope` (p. 232), `Compound microscope` (p. 233), `Refracting telescope` (p. 234), `Reflecting telescope` (p. 235)
  - `Photoreceptors (rods and cones)` (p. 238), `Primary colors of light` (p. 239)
  - `Color addition of light` (p. 240), `Secondary colors of light` (p. 240)
  - `Color subtraction of light` (p. 241), `Subtractive primary colors` (p. 242), `Complementary colors` (p. 242), `Pigment` (p. 242), `Color filter` (p. 242)
- **Relationships seed:** `043_physics_g10_unit6_relationships.sql` — 81 edges (`SOURCE_EXPLICIT`: 77, `SOURCE_SUPPORTED`: 4).

### Cross-Grade & Cross-Unit Relationships
- **Seed:** `044_physics_g10_cross_grade_relationships.sql` — **52 edges** (`SOURCE_SUPPORTED`: 41, `PEDAGOGICAL_INFERENCE`: 11; 45 `prerequisite`, 5 `continuation`, 2 `deepening`).
- Covers Grade 9 → Grade 10 prerequisites across all 6 units, plus key Grade 10 cross-unit links (U1→U2 vectors/displacement/velocity/relative velocity, U1→U3 force components, U4→U5 electric/magnetic fields, U4+U5→U6 EM waves, U2→U5 moving charge velocity).

---

## Skipped / UNRESOLVED Items
- **0 concept seeds skipped**; **0 edges marked `UNRESOLVED`**.
- **Excluded textbook project/exercise-only headings:** Practical instructions in `4.12 Electric projects` (pp. 136–143: wiring a model house, cutting wires, etc.) were not duplicated as separate canonical concepts; instead, the section links to `Series circuit` and `Parallel circuit`.
- **Minor extraction limitation:** `pypdf` reported `Rotated text discovered. Output will be incomplete.` for rotated diagram labels/axes; no body definition text was lost.

---

## Doubts & Textbook Typos Caught (Not Propagated Into Definitions)
- **U1 p. 7:** States *"The order of subtraction does not affect the results"* (incorrect — vector subtraction is non-commutative; excluded from definition).
- **U1 p. 17 Example 1.3:** Rounds displacement magnitude as `3.6 km` then `3.61 km`.
- **U2 p. 26:** Reuses `v_av` symbol for average speed; **p. 33:** prose says *"average velocity"* when referring to average acceleration; **p. 36:** calls `t_f` *"starting time"*; **p. 47 Example 2.12:** prints `(8 sm/s)`; **p. 49 Activity 2.6:** prints `Time (sss))`.
- **U3 p. 65 Example 3.1:** States `m = 54 g` then `m = 60 g`, writes `2.9 × 10^3 kg/m^3` then `2.7 × 10^3 kg/m^3` for SG; **p. 71 Example 3.4:** omits minus sign in `2.4 × 10^2 m`; **p. 74:** prints `2000 I` instead of `2000 N` and calls steel the highest Young modulus despite Tungsten being higher in Table 3.2 (`35 × 10^10` > `20 × 10^10`).
- **U4 p. 103 Q2:** duplicates `q1`; **p. 109 Table 4.1:** *"Bulb or lump"*; **p. 124 Ex 4.8:** writes `4.0 Ω + 4.0 Ω` instead of `4.0 Ω + 5.0 Ω`; **p. 126 Ex 4.10:** writes *"connected in parallel"* when adding in series (`4.0 + 3.21 = 7.21 Ω`) and says *"current across"*; **p. 127 Table 4.2:** writes `Req = 1/R1 + ...` in the formula cell rather than `1/Req`; **p. 136:** *"earthling system"*. Straight ASCII apostrophes (`'`) are used in SQL strings matching the Grade 9 seed convention.
- **U5 p. 164 Ex 5.1:** omits `=` in `I 3 A`; **p. 166 Ex 5.2:** stray quote `3‘m/s`; **p. 168:** omits `sin θ` before eq 5.3; **p. 170:** duplicated extracted glyphs `ddd`/`III22`; **p. 174:** *"uncommon earth magnets"* (rare-earth magnets) and *"handiest obviously-occurring magnet"*.
- **U6 p. 184:** says astronomers detect X-rays with *"radio telescopes"* (should be X-ray telescopes); **p. 186:** *"300,000 kilometers"* (omits *"per second"*); **p. 197:** writes `θc = 90°` instead of `θ2 = 90°`; **p. 202 summary #8:** calls critical angle *"where the angle of reflection is 90°"* (should be refraction); **p. 207:** duplicated glyph extraction `length (length (length (ffff)...`; **p. 215 Ex 6.6:** writes `v = 37.5 m` (should be cm) and `h' = -6.0 cm` (arithmetic should be `-9.0 cm`); **p. 220 Table 6.5:** writes `At 2F2` instead of `At 2F1`; **p. 223 Ex 6.7:** solves for `u` then writes `v = 30 cm`; **p. 225 Ex 6.8:** writes `-(2)(30)/(15) = -6.0 cm` then states `4 cm tall` (`-4.0 cm` is right); **p. 235:** *"instead of a concave objective lens"* (should be convex); **pp. 242–244:** spells magenta *"Magneta"* and complementary *"complimentary"*.
