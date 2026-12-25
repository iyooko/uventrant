# Physics Grade 11 Knowledge Graph — Review

All seeds (`045`–`066`) have been written and verified via rolled-back dry runs (`node run-seed-temp.js`, **no `--commit`**). Zero existing Grade 9–10 seeds (`001`–`044`) were modified. Zero duplicate `(from, to, relationship_type)` edges (vs live DB or within G11), zero same-pair-different-type conflicts, and zero self-loops were found.

## Overall Totals
- **Seed files created:** 22 (`045`–`066`: 14 concept, 8 relationship)
- **Units:** 7 (verified no Unit 8+; textbook ends at Unit 7 End-of-Unit Questions, printed p. 329)
- **Subsections:** 37
- **Canonical concepts:** 192 new unique + 87 reused Grade 9/10 unique (279 distinct concepts linked in Grade 11)
- **Concept-to-subsection links (`concept_occurrences`):** 283
- **Relationship edges (`concept_relationships`):** 313
  - `SOURCE_EXPLICIT`: **219**
  - `SOURCE_SUPPORTED`: **89**
  - `PEDAGOGICAL_INFERENCE`: **5**
  - `UNRESOLVED`: **0**
  - By `relationship_type`: `prerequisite` **308**, `continuation` **3**, `deepening` **2**
- **Combined dry run (`045`–`066`):** `DRY RUN OK (rolled back)`
- **Database note:** `grades` row `11` did not exist yet; seed `045` inserts it idempotently with `ON CONFLICT (number) DO NOTHING`.

---

## Summary Table by Seed

| Seed File | Unit | Subsections | Concepts (Reused / New) | Links | Edges | Explicit / Supported / Pedagogical |
|---|---:|---:|---:|---:|---:|---|
| `045_physics_g11_unit1_society.sql` | U1 | 5 | 26 (5 / 21) | 26 | — | — |
| `046_physics_g11_unit1_relationships.sql` | U1 | — | — | — | 17 | 8 / 9 / 0 |
| `047_physics_g11_unit2_vectors.sql` | U2 | 4 | 21 (15 / 6) | 21 | — | — |
| `048_physics_g11_unit2_algebraic_and_product.sql` | U2 | — | 13 (6 / 7) | 13 | — | — |
| `049_physics_g11_unit2_relationships.sql` | U2 | — | — | — | 26 | 16 / 10 / 0 |
| `050_physics_g11_unit3_1d_motion.sql` | U3 | 5 | 19 (15 / 4) | 19 | — | — |
| `051_physics_g11_unit3_vertical_and_circular.sql` | U3 | — | 18 (3 / 15) | 18 | — | — |
| `052_physics_g11_unit3_relationships.sql` | U3 | — | — | — | 22 | 18 / 4 / 0 |
| `053_physics_g11_unit4_forces_and_friction.sql` | U4 | 6 | 24 (12 / 12) | 24 | — | — |
| `054_physics_g11_unit4_energy_and_momentum.sql` | U4 | — | 25 (7 / 18) | 26 | — | — |
| `055_physics_g11_unit4_relationships.sql` | U4 | — | — | — | 59 | 49 / 10 / 0 |
| `056_physics_g11_unit5_heat_and_expansion.sql` | U5 | 6 | 21 (0 / 21) | 21 | — | — |
| `057_physics_g11_unit5_phase_and_calorimetry.sql` | U5 | — | 15 (0 / 15) | 15 | — | — |
| `058_physics_g11_unit5_relationships.sql` | U5 | — | — | — | 41 | 38 / 3 / 0 |
| `059_physics_g11_unit6_electrostatics.sql` | U6 | 6 | 18 (11 / 7) | 18 | — | — |
| `060_physics_g11_unit6_circuits.sql` | U6 | — | 23 (12 / 11) | 23 | — | — |
| `061_physics_g11_unit6_capacitors_and_home.sql` | U6 | — | 12 (0 / 12) | 12 | — | — |
| `062_physics_g11_unit6_relationships.sql` | U6 | — | — | — | 45 | 39 / 6 / 0 |
| `063_physics_g11_unit7_nucleus_and_radioactivity.sql` | U7 | 5 | 29 (2 / 27) | 29 | — | — |
| `064_physics_g11_unit7_applications_and_safety.sql` | U7 | — | 18 (0 / 18) | 18 | — | — |
| `065_physics_g11_unit7_relationships.sql` | U7 | — | — | — | 58 | 51 / 7 / 0 |
| `066_physics_g11_cross_grade_relationships.sql` | G9/10→11 | — | — | — | 45 | 0 / 40 / 5 |

*(Note: `Unit vector` is linked in both `047` and `048`; `Reaction time` and `Reaction distance` are linked in both `050` and `051`; `Mechanical energy` is linked twice inside `054`. Hence 283 links across 279 distinct concepts.)*

---

## Detailed Breakdown by Unit & Seed

### Unit 1 — Physics and Human Society (pp. 1–16)
- **Seed 045 (`045_physics_g11_unit1_society.sql`) — inserts Grade `11` + 5 subsections:**
  - `Importance of Physics to Society` (p. 1)
  - `Physics Communities and Their Roles` (p. 3)
  - `Making of Physics Knowledge` (p. 5)
  - `The Mission of Physics and Career Awareness` (p. 7)
  - `Current Status of Physics` (p. 10)
- **Concepts (26; 5 reused, 21 new):**
  - `Physics (definition)` (p. 1, reused), `Physics communities` (p. 3), `Ethiopian Physical Society (EPS)` (p. 3), `Ethiopian Physics Society in North America (EPSNA)` (p. 4), `African Association of Physics Students (aaps)` (p. 4), `A posteriori knowledge (experiential knowledge)` (p. 5), `A priori knowledge (non-experiential knowledge)` (p. 5), `Sensory perception` (p. 5), `Introspection` (p. 5), `Memory (knowledge source)` (p. 5), `Testimony (knowledge source)` (p. 5), `Scientific method` (p. 6), `Astrophysics` (p. 8, reused), `Medical Physics (related field)` (p. 8, reused), `Engineering (related field)` (p. 8, reused), `Geophysics (related field)` (p. 10, reused), `Mission of physics` (p. 10), `Exoplanet` (p. 11), `Black hole` (p. 11), `Quantum cryptography` (p. 12), `Higgs boson` (p. 12), `Gravitational wave` (p. 12), `Global warming` (p. 12), `Climate` (p. 12), `James Webb Space Telescope (JWST)` (p. 13), `Planetarium` (p. 15)
- **Seed 046:** 17 edges (`SOURCE_EXPLICIT`: 8, `SOURCE_SUPPORTED`: 9).

### Unit 2 — Vectors (pp. 17–46)
- **Subsections (4, created in seed 047):**
  - `Vectors and Types of Vectors` (p. 17)
  - `Graphical Method of Addition of Vectors in Two Dimensions (2-D)` (p. 21)
  - `Algebraic Method of addition of vectors in Two Dimensions (2-D)` (p. 26)
  - `Product of Vectors` (p. 39)
- **Seed 047 (21; 15 reused, 6 new):** `Scalar quantities` (p. 18, reused), `Vector quantities` (p. 18, reused), `Graphical representation of a vector` (p. 18, reused), `Scale (vector diagram)` (p. 18, reused), `Parallel vectors` (p. 19), `Antiparallel vectors` (p. 20), `Equal vectors` (p. 20, reused), `Collinear vectors` (p. 20), `Co-planar vectors` (p. 20), `Zero vector` (p. 20, reused), `Orthogonal vectors` (p. 20), `Unit vector` (p. 20, reused), `Negative of a vector` (p. 20, reused), `Graphical method of vector addition` (p. 21, reused), `Translating a vector` (p. 22), `Resultant vector` (p. 22, reused), `Vector addition` (p. 22, reused), `Triangle law of vector addition` (p. 22, reused), `Parallelogram law of vector addition` (p. 23, reused), `Polygon law of vector addition` (p. 23, reused), `Vector subtraction` (p. 24, reused)
- **Seed 048 (13; 6 reused, 7 new):** `Addition of parallel vectors` (p. 26, reused), `Addition of anti-parallel vectors` (p. 27, reused), `Addition of perpendicular vectors` (p. 29, reused), `Components of a vector` (p. 30, reused), `Vector resolution` (p. 30, reused), `Component method of vector addition` (p. 30–32), `Unit vector` (p. 35, reused), `Unit vector representation` (p. 35), `Scalar multiplication of a vector` (p. 40), `Vector (cross) product` (p. 39), `Scalar (dot) product` (p. 39, 41), `Angle between vectors` (p. 41), `Direction cosine` (p. 42)
- **Seed 049:** 26 edges (`SOURCE_EXPLICIT`: 16, `SOURCE_SUPPORTED`: 10).

### Unit 3 — Motion in One and Two Dimensions (pp. 47–94)
- **Subsections (5, created in seed 050):**
  - `Uniformly Accelerated Motion in 1D` (p. 48)
  - `Equations of Uniformly Accelerated Motion in 1D` (p. 54)
  - `Graphical Representation of Uniformly accelerated Motion in 1 D` (p. 60)
  - `Vertical Motion` (p. 70)
  - `Uniform Circular Motion` (p. 79)
- **Seed 050 (19; 15 reused, 4 new):** `Acceleration` (p. 48, reused), `Deceleration` (p. 48, reused), `Average acceleration` (p. 49, reused), `Instantaneous acceleration` (p. 49, reused), `Uniform acceleration` (p. 50, reused), `Average velocity` (p. 50, reused), `Instantaneous velocity` (p. 55, reused), `Equations of uniformly accelerated motion` (p. 54, reused), `Stopping distance` (p. 57), `Braking distance` (p. 57), `Reaction time` (p. 58), `Reaction distance` (p. 58), `Uniform motion` (p. 61, reused), `Position-time graph (uniform acceleration)` (p. 60, reused), `Slope of a position-time graph` (p. 60, reused), `Velocity-time graph (uniform acceleration)` (p. 64, reused), `Slope of a velocity-time graph` (p. 64, reused), `Area under a velocity-time graph` (p. 64, reused), `Acceleration-time graph` (p. 66, reused)
- **Seed 051 (18; 3 reused, 2 G11-repeat links, 13 new):** `Free fall` (p. 70, reused), `Acceleration due to gravity` (p. 70, reused), `Equations of free fall` (p. 71, reused), `Fluid friction (drag force)` (p. 76), `Terminal velocity` (p. 76), `Galileo Galilei` (p. 77), `Reaction time` (p. 78, also in 050), `Reaction distance` (p. 78, also in 050), `Uniform circular motion` (p. 79), `Angular displacement` (p. 80), `Tangential displacement` (p. 80), `Angular velocity` (p. 81), `Right-hand rule (angular velocity)` (p. 81), `Tangential velocity` (p. 81), `Centripetal acceleration` (p. 83), `Centripetal force` (p. 85), `Conical pendulum` (p. 89), `Banked road` (p. 89)
- **Seed 052:** 22 edges (`SOURCE_EXPLICIT`: 18, `SOURCE_SUPPORTED`: 4).

### Unit 4 — Dynamics (pp. 95–174)
- **Subsections (6, created in seed 053):**
  - `The Concept of Force and Newton's Laws of motion` (p. 96)
  - `Frictional Force` (p. 112)
  - `The First Condition of Equilibrium` (p. 126)
  - `Work, Energy and Power` (p. 128)
  - `Conservation of mechanical energy` (p. 144)
  - `Impulse and Linear Momentum` (p. 148)
- **Seed 053 (24; 12 reused, 12 new):** `Dynamics` (p. 97), `Force` (p. 96, reused), `Contact forces` (p. 97, reused), `Non-contact forces` (p. 97, reused — also called field forces), `Four fundamental forces` (p. 97), `Isaac Newton` (p. 98, reused), `Newton's first law of motion` (p. 99, reused), `Inertia` (p. 99, reused), `Inertial frame of reference` (p. 102), `Non-inertial frame of reference` (p. 102), `Newton's second law of motion` (p. 104, reused), `Newton's third law of motion` (p. 106, reused), `Weight` (p. 108, reused), `Normal force` (p. 109), `Friction` (p. 112), `Static friction` (p. 113), `Kinetic friction` (p. 113), `Coefficient of friction` (p. 114), `Limiting friction` (p. 114), `Free-body diagram` (p. 119, reused), `Atwood's machine` (p. 121), `Tension force` (p. 123), `First condition of equilibrium` (p. 126, reused), `Dynamic equilibrium` (p. 126, reused)
- **Seed 054 (26 links / 25 concepts; 7 reused, 18 new):** `Work` (p. 129, reused), `Work done by a variable force` (p. 134), `Energy` (p. 129, reused), `Kinetic energy` (p. 136, reused), `Work-energy theorem` (p. 137), `Potential energy` (p. 138, reused), `Gravitational potential energy` (p. 138, reused), `Elastic potential energy` (p. 138), `Mechanical energy` (p. 138 & p. 144, reused), `Conservative force` (p. 139), `Non-conservative force` (p. 139), `Power` (p. 140, reused), `Instantaneous power` (p. 141), `Law of conservation of mechanical energy` (p. 144), `Linear momentum` (p. 148), `Impulse` (p. 150), `Impulse-momentum theorem` (p. 151), `Law of conservation of linear momentum` (p. 154), `Collision` (p. 155), `Elastic collision` (p. 156), `Inelastic collision` (p. 156), `Perfectly inelastic collision` (p. 156), `Ballistic pendulum` (p. 161), `Center of mass` (p. 164), `Velocity of the center of mass` (p. 165)
- **Seed 055:** 59 edges (`SOURCE_EXPLICIT`: 49, `SOURCE_SUPPORTED`: 10; 1 duplicate vs G10 seed `034` removed: `First condition of equilibrium -> Dynamic equilibrium`).

### Unit 5 — Heat Conduction and Calorimetry (pp. 175–216)
- **Subsections (6, created in seed 056):**
  - `The Concept of Heat` (p. 176)
  - `Heat transfer mechanisms` (p. 179)
  - `Heat Capacity and Specific Heat Capacity` (p. 183)
  - `Thermal expansion` (p. 186)
  - `Change of phase` (p. 196)
  - `Calorimetry` (p. 203)
- **Seed 056 (21 new):** `Temperature` (p. 176), `Heat` (p. 176), `Thermal equilibrium` (p. 177), `Internal energy` (p. 177), `Thermodynamic work` (p. 177), `Conduction (heat transfer)` (p. 179), `Thermal conductor` (p. 180), `Thermal insulator` (p. 180), `Convection` (p. 181), `Radiation (heat transfer)` (p. 181), `Heat capacity` (p. 183), `Specific heat capacity` (p. 184), `Thermal expansion` (p. 186), `Linear expansion` (p. 187), `Coefficient of linear expansion` (p. 187), `Area expansion` (p. 189), `Volume expansion` (p. 190), `Anomalous expansion of water` (p. 190), `Real and apparent expansion coefficients` (p. 192), `Bimetallic strip` (p. 194), `Thermostat` (p. 194)
- **Seed 057 (15 new):** `Phase (state of matter)` (p. 196), `Phase change` (p. 197), `Latent heat` (p. 197), `Latent heat of fusion` (p. 197), `Melting point` (p. 197), `Latent heat of vaporization` (p. 198), `Boiling point` (p. 198), `Phase diagram` (p. 199), `Triple point` (p. 200), `Sublimation` (p. 200), `Critical point` (p. 201), `Supercritical fluid` (p. 201), `Calorimetry` (p. 203), `Calorimeter` (p. 203), `Law of calorimetry (heat exchange)` (p. 203)
- **Seed 058:** 41 edges (`SOURCE_EXPLICIT`: 38, `SOURCE_SUPPORTED`: 3).

### Unit 6 — Electrostatics and Electric Circuit (pp. 217–286)
- **Subsections (6, created in seed 059; textbook skips numbering `6.5`):**
  - `Coulomb's Law` (p. 218)
  - `Electric Fields` (p. 225)
  - `Electric Potential` (p. 232)
  - `Electric Current, Resistance and ohm's law` (p. 240)
  - `Capacitors and Capacitance` (p. 270)
  - `Electric Circuits in Our Surroundings` (p. 280)
- **Seed 059 (18; 11 reused, 7 new):** `Electric charge` (p. 218, reused), `Law of conservation of charge` (p. 219, reused), `Quantization of charge` (p. 219, reused), `Elementary charge` (p. 219), `Coulomb's law` (p. 220, reused), `Electrostatic constant (k)` (p. 221, reused), `Permittivity of free space` (p. 221, reused), `Superposition principle (electrostatic force)` (p. 223), `Electric field` (p. 226, reused), `Electric field lines` (p. 226, reused), `Electric field strength` (p. 227, reused), `Electric field due to a point charge` (p. 227, reused), `Electric flux` (p. 230), `Electric potential energy` (p. 232), `Electric potential` (p. 233), `Volt (unit)` (p. 234), `Electric potential difference` (p. 234, reused), `Equipotential surface (line)` (p. 237)
- **Seed 060 (23; 12 reused, 11 new):** `Electric current` (p. 240, reused), `Current density` (p. 241), `Drift velocity` (p. 243), `Resistance` (p. 244, reused), `Ohm's law` (p. 245, reused), `Ohmic materials` (p. 245, reused), `Non-ohmic materials` (p. 245, reused), `Resistivity` (p. 241, reused), `Conductivity` (p. 241, reused), `Series circuit` (p. 247, reused), `Parallel circuit` (p. 247, reused), `Equivalent resistance` (p. 248, reused), `Ammeter` (p. 253, reused), `Voltmeter` (p. 253, reused), `Galvanometer` (p. 254), `Shunt resistance` (p. 255), `Multiplier resistance` (p. 256), `Potential divider` (p. 257), `Potentiometer` (p. 258), `Wheatstone bridge` (p. 261), `Lumen (luminous brightness)` (p. 263), `Kirchhoff's first rule (junction rule)` (p. 266), `Kirchhoff's second rule (loop rule)` (p. 266)
- **Seed 061 (12 new):** `Capacitor` (p. 270), `Capacitance` (p. 271), `Farad (unit)` (p. 271), `Parallel-plate capacitor` (p. 271), `Dielectric` (p. 272), `Polarization (dielectric)` (p. 273), `Dielectric constant` (p. 273), `Dielectric strength` (p. 274), `Capacitors in parallel` (p. 275), `Capacitors in series` (p. 276), `Heating element` (p. 281), `Resistor color code` (p. 281)
- **Seed 062:** 45 edges (`SOURCE_EXPLICIT`: 39, `SOURCE_SUPPORTED`: 6).

### Unit 7 — Nuclear Physics (pp. 287–329)
- **Subsections (5, created in seed 063):**
  - `The nucleus` (p. 288)
  - `Radioactivity` (p. 299)
  - `Use of nuclear radiation` (p. 312)
  - `Nuclear Reaction and Energy Production` (p. 316)
  - `Safety Rules Against Hazards of Nuclear Radiation` (p. 323)
- **Seed 063 (29; 2 reused, 27 new):** `Atomic nucleus` (p. 289), `Nucleon` (p. 289), `Mass number (A)` (p. 290), `Atomic number (Z)` (p. 290), `Nuclear radius` (p. 290), `Isotope` (p. 290), `Rutherford's scattering experiment` (p. 292), `Rutherford atomic model` (p. 293), `Proton` (p. 293), `Neutron` (p. 293), `Strong nuclear force` (p. 294), `Weak nuclear force` (p. 294), `Mass defect` (p. 295), `Nuclear binding energy` (p. 295), `Binding energy per nucleon` (p. 296), `Nuclear stability` (p. 297), `Radioactivity` (p. 300), `Marie Curie` (p. 300, reused), `Alpha radiation` (p. 300), `Beta radiation` (p. 301), `Gamma rays` (p. 302, reused), `Ionizing radiation` (p. 302), `Absorbed dose` (p. 304), `Radiation detector` (p. 305), `Scintillator` (p. 305), `Geiger counter` (p. 306), `Activity (radioactive decay rate)` (p. 308), `Decay constant` (p. 308), `Half-life` (p. 308)
- **Seed 064 (18 new):** `Nuclear medicine` (p. 312), `Radioactive tracer` (p. 312), `Positron Emission Tomography (PET)` (p. 312), `Radiation therapy` (p. 313), `Radioactive dating` (p. 314), `Nuclear reaction` (p. 316), `Nuclear fission` (p. 316), `Chain nuclear reaction` (p. 318), `Critical mass` (p. 318), `Nuclear reactor` (p. 318), `Power reactor` (p. 318), `Research reactor` (p. 319), `Nuclear waste` (p. 320), `Nuclear fusion` (p. 320), `Thermonuclear bomb (hydrogen bomb)` (p. 321), `Nuclear safety` (p. 323), `Nuclear security` (p. 323), `Radiation protection (time, distance, shielding)` (p. 324)
- **Seed 065:** 58 edges (`SOURCE_EXPLICIT`: 51, `SOURCE_SUPPORTED`: 7).

### Cross-Grade & Cross-Unit Relationships
- **Seed 066 (`066_physics_g11_cross_grade_relationships.sql`):** **45 edges** (`SOURCE_SUPPORTED`: 40, `PEDAGOGICAL_INFERENCE`: 5; `prerequisite`: 40, `continuation`: 3, `deepening`: 2). Verified zero overlap with live DB (`398` rows) and G11 unit relationship seeds (`046`–`065`).

---

## Skipped / UNRESOLVED Items
- **0 seeds skipped**; **0 edges marked `UNRESOLVED`**.
- **PDF extraction note:** The Grade 11 PDF uses a custom glyph-ID encoding (`/gidNNNNN`, 102 unique tokens, 190,007 occurrences) plus pypdf `/f_`/`/T_` ligature artifacts in later units; all 102 glyphs were decoded deterministically (0 unmapped) into `docs/physics-g11-extracted.txt` while keeping `.raw.txt` untouched.

---

## Doubts & Textbook Typos Caught (Not Propagated Into Definitions)
- **Unit 1:** `p. 12` says Higgs boson discovered *"July 4, 2012 EC"* (should be GC); `p. 11` spells *"Reinhard Genze."* (missing `l`); `p. 4` splits EPSNA text across bottom of page.
- **Unit 2:** `p. 29–30 Ex 2.4` mixes `30/40` for `40/50`; `p. 31 Ex 2.5` sign mismatch for `40° above -x axis`; `p. 34 Table 2.2` prints `Rx` for `Ry`; `p. 42 Ex 2.13` omits inverse on `cos^-1(0.196)`; `p. 45` duplicates Q3–Q4 as Q5–Q6; `p. 46 Q20` calls dot product *"vector product"*.
- **Unit 3:** `p. 49 Ex 3.1` prints `20/6 = 3.67 m/s^2` (should be `3.33`); `p. 53` says average *"middle three"* of 4 remaining trials; `p. 63 Ex 3.5` pastes velocity-time text into a displacement-time example; `p. 68 Ex 3.7` calls rectangles *"triangle"*; `p. 73 Ex 3.8` Level C uses wrong quadratic term (`-5` instead of `20`, giving `1.73 s` instead of `4.24 s`); `p. 86 Ex 3.12` omits `ω^2` in part (a); `p. 89–90` banked road prints `tan θ = rg` (missing `v^2 /`).
- **Unit 4:** `p. 107` writes `F_BG = -F_BG`; `p. 116 Ex 4.3` uses `μk = 0.3` instead of given `0.35`; `p. 119` duplicates Ex 4.4 as Ex 4.5 without solution; `p. 121 Ex 4.7` prints `m/s^2` instead of `N` for friction; `p. 134 Ex 4.13b` writes `-mgd cos θ` instead of `-mgd sin θ`; `p. 152 Ex 4.24` uses `120 N × 0.01 s` instead of `1200 N × 0.02 s`; `p. 160 Ex 4.27` mixes `300` and `350 m/s`.
- **Unit 5:** `p. 191` misnumbers Table 5.3 as `4.3` and uses `β` for `γ`; `p. 198 Ex 5.6` prints `Lv = 32.25 × 10^5` (should be `2.25 × 10^6`); `p. 201` drops `"different"` to bottom line; `p. 208 Ex 5.10` uses bolt's `75°C` drop instead of water's `5°C` rise (`7028 J/kg.°C`); `p. 214` summary writes `γ = 2β = 3α` (should be `γ = (3/2)β = 3α`).
- **Unit 6:** TOC and body skip section number `6.5` (jumps from `6.4` p. 240 to `6.6` p. 270; p. 279 Review Questions are numbered `6.5`); `p. 221 Ex 6.2` omits charge value and uses `0.1 m` for `1.0 cm`; `p. 240` says conventional current is *"flow of protons"*; `p. 242` writes `1 Ω.m = 1 V/A`; `p. 244 Ex 6.9` gives electron density `8.5 × 10^-6 m^2` (should be `8.5 × 10^28 m^-3`); `p. 256–257` duplicates Example number `6.14` and uses `5 mA` instead of `3 mA`; `p. 262 Ex 6.15` switches `R1` from `4 Ω` to `10 Ω`.
- **Unit 7:** `p. 290` lists uranium isotopes with `Z = 90` instead of `92`; `p. 291 Ex 7.1` confuses nucleus vs atom radius; `p. 295` gives `1 aeu = 931.1 MeV` (standard `931.5`); `p. 296` defines `A` as *"atomic number"*; `p. 308` gives U-235 half-life as `4.5 billion years` (that is U-238); `p. 310 Ex 7.3` prints two conflicting activities (`3.6793e10` vs `1.23e10 Bq`); `p. 314` omits minus sign in `e^(lambda t)`; `p. 316` says *"two additional neutrons"* while equation shows `3`; `p. 329` Q1 asks about Bohr model (not in Unit 7), Q3 says *"reduced mass"* (means *mass defect*), Q7 asks about nonexistent `K-242`.
