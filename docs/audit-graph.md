# UVentrant Knowledge Graph — Read-Only Audit (Physics G9–G11)

Snapshot queried read-only via `server/run-query-temp.js` (no data modified). Live totals: **543** canonical concepts, **659** `concept_occurrences` links, **711** `concept_relationships` edges (`694` `prerequisite`, `13` `continuation`, `4` `deepening`).

---

## 1. Persons, Institutions, and Non-Physics Entities

| id | name | as_from | as_to | Outgoing edges (`from_concept → other`) | Incoming edges (`other → to_concept`) |
|---:|---|---:|---:|---|---|
| 2 | `Physicist` | 0 | 0 | — | — |
| 16 | `Isaac Newton` | 2 | 0 | `Mechanics` (`continuation`); `Newton's first law of motion` (`prerequisite`) | — |
| 17 | `Michael Faraday` | 2 | 0 | `Electric field lines` (`prerequisite`); `Electromagnetism` (`continuation`) | — |
| 18 | `James Prescott Joule` | 1 | 0 | `Thermodynamics` (`continuation`) | — |
| 19 | `Marie Curie` | 2 | 0 | `Nuclear Physics` (`continuation`); `Radioactivity` (`prerequisite`) | — |
| 20 | `Albert Einstein` | 3 | 0 | `Classical Physics vs Modern Physics` (`continuation`); `Gravitational wave` (`prerequisite`); `Nuclear binding energy` (`prerequisite`) | — |
| 2344 | `Physics communities` | 3 | 1 | `African Association of Physics Students (aaps)` (`prerequisite`); `Ethiopian Physical Society (EPS)` (`prerequisite`); `Ethiopian Physics Society in North America (EPSNA)` (`prerequisite`) | `Physics (definition)` (`prerequisite`) |
| 2345 | `Ethiopian Physical Society (EPS)` | 0 | 1 | — | `Physics communities` (`prerequisite`) |
| 2346 | `Ethiopian Physics Society in North America (EPSNA)` | 0 | 1 | — | `Physics communities` (`prerequisite`) |
| 2347 | `African Association of Physics Students (aaps)` | 0 | 1 | — | `Physics communities` (`prerequisite`) |
| 2359 | `Mission of physics` | 0 | 1 | — | `Physics (definition)` (`prerequisite`) |
| 2367 | `James Webb Space Telescope (JWST)` *(instrument)* | 0 | 2 | — | `Astrophysics` (`prerequisite`); `Exoplanet` (`prerequisite`) |
| 2368 | `Planetarium` *(facility)* | 0 | 0 | — | — |
| 2427 | `Galileo Galilei` | 1 | 0 | `Free fall` (`prerequisite`) | — |

*(Note: 6 scientists, 1 profession, 4 societies/community nodes, 1 mission statement, 1 facility, and 1 named spacecraft/observatory. Excluded from this table: G11 U1 epistemology terms — `A posteriori knowledge`, `A priori knowledge`, `Sensory perception`, `Introspection`, `Memory (knowledge source)`, `Testimony (knowledge source)` — and 5 `(related field)` career/discipline nodes in G9 U1.)*

---

## 2. Backwards Prerequisite Edges (Earliest `from` Occurrence Later Than Earliest `to`)

21 `prerequisite` edges have `from` earliest `(grade*100 + unit_number) > to` earliest `(grade*100 + unit_number)`. *(0 edges exist where `from`'s `min_grade > to`'s `max_grade`; all 21 arise because `concept_relationships` connects canonical concepts rather than grade-specific occurrences, or from G11 U4→U3 forward references.)*

| id | from_concept | from earliest | to_concept | to earliest | evidence_tier | notes | Judgment | Reasoning |
|---:|---|---:|---|---:|---|---|---|---|
| 2206 | `Electric potential` | G11 U6 | `Electric potential difference` | G10 U4 | `SOURCE_EXPLICIT` | p.234, difference in electric potential between points | `LEGIT_CROSS_GRADE` | G10 U4 introduces voltage operationally; G11 U6 formally defines `ΔV` from scalar electric potential `V`. |
| 2214 | `Drift velocity` | G11 U6 | `Electric current` | G10 U4 | `SOURCE_EXPLICIT` | p.243, I = n A v_d e | `LEGIT_CROSS_GRADE` | G11 U6 deepens the canonical `Electric current` concept via the microscopic drift-velocity equation `I = nAv_de`. |
| 2218 | `Shunt resistance` | G11 U6 | `Ammeter` | G10 U4 | `SOURCE_SUPPORTED` | p.255, galvanometer + shunt forms ammeter | `LEGIT_CROSS_GRADE` | G11 U6 explains internal ammeter construction using a shunt resistor, building beyond G10 U4's meter-usage introduction. |
| 2220 | `Multiplier resistance` | G11 U6 | `Voltmeter` | G10 U4 | `SOURCE_SUPPORTED` | p.256, galvanometer + multiplier forms voltmeter | `LEGIT_CROSS_GRADE` | G11 U6 explains internal voltmeter construction using a multiplier resistor, building beyond G10 U4's meter-usage introduction. |
| 2057 | `Translating a vector` | G11 U2 | `Graphical method of vector addition` | G10 U1 | `SOURCE_EXPLICIT` | p.22, vector unaltered when displaced parallel to itself | `LEGIT_CROSS_GRADE` | Parallel translation is genuinely required for head-to-tail graphical addition, even though G11 U2 names it explicitly for the first time. |
| 2058 | `Collinear vectors` | G11 U2 | `Addition of parallel vectors` | G10 U1 | `SOURCE_SUPPORTED` | p.26, adding two collinear vectors in same direction | `LEGIT_CROSS_GRADE` | G11 U2 formalizes the term "collinear vectors" to classify parallel addition first introduced in G10 U1. |
| 2059 | `Collinear vectors` | G11 U2 | `Addition of anti-parallel vectors` | G10 U1 | `SOURCE_SUPPORTED` | p.26-27, adding two collinear vectors in opposite directions | `LEGIT_CROSS_GRADE` | Same vocabulary deepening: anti-parallel vector addition is a special case of adding collinear vectors. |
| 2060 | `Orthogonal vectors` | G11 U2 | `Addition of perpendicular vectors` | G10 U1 | `SOURCE_SUPPORTED` | p.29, adding two perpendicular vectors | `LEGIT_CROSS_GRADE` | G11 U2 introduces the term "orthogonal" while deepening the G10 U1 perpendicular-vector addition topic. |
| 2083 | `Galileo Galilei` | G11 U3 | `Free fall` | G10 U2 | `SOURCE_SUPPORTED` | p.77, Galileo formulated vacuum free-fall acceleration | `UNSURE` | Neither direction is a valid physics prerequisite; this is a historical-person attribution edge that should not be typed `prerequisite`. |
| 2264 | `Radioactivity` | G11 U7 | `Gamma rays` | G10 U6 | `SOURCE_EXPLICIT` | p.300, p.302, type of nuclear radiation | `LEGIT_CROSS_GRADE` | Gamma rays are first placed in the EM spectrum (G10 U6) and later explained as a product of nuclear radioactivity (G11 U7). |
| 1017 | `Speed of light` | G10 U6 | `Wave speed equation` | G9 U6 | `SOURCE_EXPLICIT` | p.187, eq 6.1, c = lambda f | `DIRECTION_WRONG` | The general wave speed equation `v = λf` (G9 U6) precedes and specializes to `c = λf` (G10 U6), so the arrow is reversed. |
| 856 | `Tangent line` | G10 U2 | `Slope of a position-time graph` | G9 U3 | `SOURCE_EXPLICIT` | p.43-44, eq 2.16 | `LEGIT_CROSS_GRADE` | G9 U3 covers linear graphs only; finding instantaneous slope on curved G10 U2 graphs genuinely requires tangent lines. |
| 1134 | `Magnetic field` | G10 U5 | `Electromagnetic wave` | G9 U6 | `SOURCE_SUPPORTED` | G10 U5 -> G10 U6 p.178, EM wave made of oscillating E and B fields | `LEGIT_CROSS_GRADE` | G10 U6 deepens the G9 U6 qualitative EM-wave concept by defining it via oscillating `E` and `B` fields from G10 U4–U5. |
| 1133 | `Electric field` | G10 U4 | `Electromagnetic wave` | G9 U6 | `SOURCE_SUPPORTED` | G10 U4 -> G10 U6 p.178, EM wave made of oscillating E and B fields | `LEGIT_CROSS_GRADE` | G10 U6 defines EM waves using electric fields introduced in G10 U4, deepening G9 U6's qualitative overview. |
| 888 | `Stress` | G10 U3 | `Hooke's law` | G9 U6 | `SOURCE_EXPLICIT` | p.69, eq 3.7 | `LEGIT_CROSS_GRADE` | G10 U3 generalizes G9 U6's spring `F = kx` law to continuum `stress = modulus × strain`. |
| 889 | `Strain` | G10 U3 | `Hooke's law` | G9 U6 | `SOURCE_EXPLICIT` | p.69, eq 3.7 | `LEGIT_CROSS_GRADE` | G10 U3 generalizes G9 U6's spring law to continuum deformation via `strain`. |
| 890 | `Elastic limit` | G10 U3 | `Hooke's law` | G9 U6 | `SOURCE_EXPLICIT` | p.69, holds within elastic limit | `LEGIT_CROSS_GRADE` | G10 U3 explicitly adds the validity boundary (elastic limit) to Hooke's law introduced in G9 U6. |
| 2306 | `Coefficient of friction` | G11 U4 | `Braking distance` | G11 U3 | `SOURCE_SUPPORTED` | G11 U4 p.114 -> G11 U3 p.57, s = v^2 / (2 mu g) | `LEGIT_CROSS_GRADE` | Conceptually right direction (`μ` is needed for `s = v²/2μg`); it is a forward reference because G11 U3 uses `μ` before U4 defines it. |
| 2311 | `Friction` | G11 U4 | `Centripetal force` | G11 U3 | `SOURCE_SUPPORTED` | G11 U4 -> G11 U3 p.88, friction provides centripetal force on roundabout | `LEGIT_CROSS_GRADE` | Physically valid prerequisite direction for the roundabout example; textbook order puts circular motion (U3) before friction (U4). |
| 2312 | `Tension force` | G11 U4 | `Conical pendulum` | G11 U3 | `SOURCE_SUPPORTED` | G11 U4 -> G11 U3 p.89, horizontal tension provides centripetal force | `LEGIT_CROSS_GRADE` | Physically valid prerequisite direction; textbook order puts conical pendulum (U3) before tension force (U4). |
| 2313 | `Normal force` | G11 U4 | `Banked road` | G11 U3 | `SOURCE_SUPPORTED` | G11 U4 -> G11 U3 p.89-90, normal force provides centripetal force | `LEGIT_CROSS_GRADE` | Physically valid prerequisite direction; textbook order puts banked roads (U3) before normal force (U4). |

**Counts:** `LEGIT_CROSS_GRADE`: **19** | `DIRECTION_WRONG`: **1** (`Speed of light → Wave speed equation`) | `UNSURE`: **1** (`Galileo Galilei → Free fall`, non-concept entity).

---

## 3. Prerequisite Edges Tagged `PEDAGOGICAL_INFERENCE`

Live DB contains **25** `PEDAGOGICAL_INFERENCE` edges total: **23 `prerequisite`** (listed below) + **2 `continuation`** (`id 1125: Reflection of sound → Reflection of light`, `id 1126: Refraction of sound → Refraction of light`).

| id | from_concept | to_concept | notes | Judgment |
|---:|---|---|---|---|
| 85 | `Hooke's law` | `Period of a spring-mass system` | ordering is ours; text does not cite it | `KEEP` |
| 122 | `Simple machine` | `First-class lever` | classification text on p93 not yet checked | `KEEP` |
| 123 | `Simple machine` | `Second-class lever` | classification text on p93 not yet checked | `KEEP` |
| 124 | `Simple machine` | `Third-class lever` | classification text on p93 not yet checked | `KEEP` |
| 125 | `Simple machine` | `Inclined plane` | classification text on p93 not yet checked | `KEEP` |
| 126 | `Simple machine` | `Wedge` | classification text on p93 not yet checked | `KEEP` |
| 127 | `Simple machine` | `Screw` | classification text on p93 not yet checked | `KEEP` |
| 128 | `Simple machine` | `Wheel and axle` | classification text on p93 not yet checked | `KEEP` |
| 129 | `Simple machine` | `Pulley` | classification text on p93 not yet checked | `KEEP` |
| 1089 | `Distance` | `Position` | G9 U3 -> G10 U2 p.22-23 | `WEAK` |
| 1098 | `Length` | `Density` | G9 U2 -> G10 U3 p.63, volume derives from length | `KEEP` |
| 1100 | `Restoring force` | `Elasticity` | G9 U6 -> G10 U3 p.60, spring elasticity connection | `KEEP` |
| 1101 | `Spring constant` | `Modulus of elasticity` | G9 U6 -> G10 U3 p.69, conceptual parallel to k in Hooke's law | `WEAK` |
| 1106 | `Electromagnetism` | `Electricity` | G9 U1 -> G10 U4 p.91, branch context | `WEAK` |
| 1108 | `Non-contact forces` | `Coulomb's law` | G9 U4 -> G10 U4 p.102, action-at-a-distance force | `KEEP` |
| 1114 | `Electromagnetism` | `Magnetism` | G9 U1 -> G10 U5 p.151, branch context | `WEAK` |
| 1129 | `Vector subtraction` | `Relative velocity` | G10 U1 -> G10 U2 p.51, v_AB = v_A - v_B | `KEEP` |
| 1136 | `Speed of light` | `Dispersion of light` | G10 U6 p.192, p.200 | `KEEP` |
| 2323 | `Thermodynamics` | `Heat` | G9 U1 -> G11 U5 p.176, branch context | `WEAK` |
| 2324 | `Thermodynamics` | `Internal energy` | G9 U1 -> G11 U5 p.177, branch context | `WEAK` |
| 2333 | `Magnetic force on a current-carrying wire` | `Galvanometer` | G10 U5 -> G11 U6 p.254, torque on current-carrying coil | `KEEP` |
| 2337 | `Electric potential difference` | `Heating element` | G10 U4 -> G11 U6 p.281, mains 220-240V heating appliances | `WEAK` |
| 2338 | `Nuclear Physics` | `Atomic nucleus` | G9 U1 -> G11 U7 p.287, branch context | `WEAK` |

**Counts:** `KEEP`: **15** | `WEAK`: **8** (`Distance → Position` reversed/weak; `Spring constant → Modulus of elasticity` analogy; 5 broad G9 U1 branch-context edges; `Electric potential difference → Heating element` incidental voltage context).
