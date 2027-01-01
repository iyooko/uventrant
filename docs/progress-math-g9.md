# Mathematics Grade 9 Knowledge Graph — Progress

Updated after every seed. Read this file first to resume from the last completed step.

## Stage 1 — Extraction & Planning (DONE; no seeds written yet)

### Extraction Status
- PDF: `docs/math-g9-fetena.pdf` (375 PDF pages)
- Raw copy saved: `docs/math-g9-extracted.raw.txt`
- Normalized file: `docs/math-g9-extracted.txt` (pypdf layout mode, NFKC-normalized)
- Artifacts: **0 `/gidNNNNN` tokens and 0 PUA glyphs** in this PDF (cleaner than the
  Chemistry G9 extraction; no gid/ligature decoding was needed).
- Extraction limitation: pypdf reported `Rotated text discovered. Output will be
  incomplete.` on **PDF page 1 only** (cover spine text). No body content lost.
- Minor layout artifacts (cosmetic, do not affect content): split digits on the
  copyright page ("August 202  3" / "© 202 ... All 3" → both are **2023**), some
  extra inter-word spacing (e.g. "wil l be able" on the welcome page).

### Publication / Curriculum Verdict
- **VERDICT: This IS the 2023 GEQIP-E new curriculum.** Evidence:
  - Cover/front matter: "First Published ... August **2023** by the Federal
    Democratic Republic of Ethiopia, Ministry of Education, under the General
    Education Quality Improvement Program for Equity (**GEQIP-E**)".
  - Print contract `MOE/GEQIP-E/LICB/G-01/23`; ISBN 978-99990-0-024-6;
    printed by GRAVITY GROUP IND LLC, Sharjah, UAE.
  - Developed with Hawassa University (+ AAU, Bahir Dar, Jimma, JICA MUST).
  - Welcome page: "this textbook has **9 units**" — matches the new Maths G9
    (9 units, ~375 pages). PDF is exactly 375 pages.
- Publisher: FDRE Ministry of Education (GEQIP-E).
- Authors: Gurju Awgichew Zergaw (PhD), Adem Mohammed Ahmed (PhD).

### Page Mapping
- **printed page = PDF page − 11** (verified at every unit boundary via footers).
- Front matter: PDF pp. 1–11 (cover 1, book care 2, blank 3, authors/copyright
  4–5, welcome/intro 6–7, TOC 8–10, blank 11).
- Appendix: Trigonometric Table — printed p. 363 / PDF p. 374; PDF p. 375 blank
  (back cover).

### Unit List (9 units — all verified against actual unit-opener pages)
| Unit | Title (as printed) | Printed pages | PDF pages |
|---|---|---|---|
| 1 | Further on Sets | 1–26 | 12–37 |
| 2 | The Number System | 27–104 | 38–115 |
| 3 | Solving Equations | 105–150 | 116–161 |
| 4 | Solving Inequalities | 151–184 | 162–195 |
| 5 | Introduction to Trigonometry | 185–206 | 196–217 |
| 6 | Regular Polygons | 207–238 | 218–249 |
| 7 | Congruency and Similarity | 239–276 | 250–287 |
| 8 | Vectors in Two Dimensions | 277–310 | 288–321 |
| 9 | Statistics and Probability | 311–362 | 322–373 |

- TOC and actual openers agree everywhere (no chemistry-style off-by-one).

### Textbook Errors Found So Far (for docs/review-math-g9.md later)
- Unit 4 opener title is misspelled in the book: "SOLVING INQUALITIES"
  (PDF p. 162). TOC/header spelling "Solving Inequalities" is correct — use that.
- Unit 8 TOC line reads "VECTORS IN TWO **DIMENTIONS**" (PDF p. 10) — opener and
  running header spell it correctly ("Dimensions"). Cosmetic.

### Existing DB Check (read-only, via `server/run-query-temp.js`, BEGIN READ ONLY)
- `subjects`: `Physics` (`id = 1`, track `natural_science`), `Chemistry` (`id = 8`,
  track `universal`) — **`Mathematics` does NOT exist yet** (will be inserted in
  the first Maths seed `300` with `ON CONFLICT (name) DO NOTHING`).
- `grades`: `9` (`id = 1`), `10` (`id = 13`), `11` (`id = 26`), `12` (`id = 30`).
  Grade 9 exists — reuse `grades.number = 9`.
- No `textbook_units` rows reference Mathematics (count = 0).
- Current table counts:
  - `subsections`: `160`
  - `canonical_concepts`: `739`
  - `concept_occurrences`: `939`
  - `concept_relationships`: `944`

## Stage 2 — Seeds (all DRY-RUN only; NOTHING committed)

Unit body files split (Stage 2 setup, from `docs/math-g9-extracted.txt`, PDF page
ranges as above): `docs/math-g9-unit1-body.txt` ... `math-g9-unit9-body.txt`
(U1 39K chars ... U2 127K, U9 82K — biggest units).

| Seed | Unit | Type | Status | Counts | Notes |
|---|---|---|---|---|---|
| `300_mathematics_g9_unit1.sql` | U1 | concepts | DRY-RUN-OK | 19 subsections, 34 concepts, 34 links | Inserts `Mathematics` into `subjects` + `textbook_units` row (U1, 'Further on Sets'); reuses `grades.number = 9`; no concept collisions with existing 743 |
| `301_mathematics_g9_unit1_relationships.sql` | U1 | relationships | DRY-RUN-OK (combined 300+301) | 42 `prerequisite` edges (37 EXPLICIT / 5 SUPPORTED) | Alone it fails as expected in dry-run (needs 300's rows); combined dry-run `300`+`301` OK |
| `302_mathematics_g9_unit2a.sql` | U2 part 1 (§2.1–2.3) | concepts | DRY-RUN-OK (combined 300+301+302) | unit row U2 + 14 subsections, 27 concepts, 27 links | Standalone fails by design (subject row lives in 300); concatenated run OK |
| `303_mathematics_g9_unit2a_relationships.sql` | U2 part 1 | relationships | DRY-RUN-OK (combined 300–303) | 25 `prerequisite` edges (21 EXPLICIT / 4 SUPPORTED) | Number-theory → rationals → irrationals chain |
| `304_mathematics_g9_unit2b.sql` | U2 part 2 (§2.4–2.5) | concepts | DRY-RUN-OK (combined 300–304) | 16 subsections, 29 concepts, 32 links | REUSES `Significant figures`, `Scientific notation`, `Accuracy` (Physics); 29 new |
| `305_mathematics_g9_unit2b_relationships.sql` | U2 part 2 | relationships | DRY-RUN-OK (combined 300–305) | 34 `prerequisite` edges (29 EXPLICIT / 5 SUPPORTED) | Incl. cross-part edges (Rational/Irrational → Real number) |
| `306_mathematics_g9_unit3.sql` | U3 | concepts | DRY-RUN-OK (combined 300–306) | unit row U3 + 12 subsections, 24 concepts, 25 links | Reuses `Absolute value`, `Laws of exponents`, `Radical expression` (U2); 24 new |
| `307_mathematics_g9_unit3_relationships.sql` | U3 | relationships | DRY-RUN-OK (combined 300–307) | 31 `prerequisite` edges (25 EXPLICIT / 6 SUPPORTED) | Incl. cross-unit edges (Absolute value → Absolute value equation, Laws of exponents → Exponential equation, Perfect square → Completing the square) |
| `308_mathematics_g9_unit4.sql` | U4 | concepts | DRY-RUN-OK (combined 300–308) | unit row U4 + 5 subsections, 32 concepts, 32 links | **No Physics reuse** — all 32 concepts from Unit 4 body text (Unit-opener vocab "discriminant", "quadratic equation", "complete listing", "linear equation" excluded — not in body) |
| `309_mathematics_g9_unit4_relationships.sql` | U4 | relationships | DRY-RUN-OK (combined 300–309) | 40 `prerequisite` edges (35 EXPLICIT / 5 SUPPORTED) | Linear → 2-var → absolute value → quadratic → applications chain (no edges to removed Physics concepts) |
| `310_mathematics_g9_unit5.sql` | U5 | concepts | DRY-RUN-OK (combined 300–310) | unit row U5 + 2 subsections, 17 concepts, 17 links | All 17 concepts from Unit 5 body text (right-angled triangle properties, Pythagoras theorem, trigonometric ratios, special angles, trigonometric tables) |
| `311_mathematics_g9_unit5_relationships.sql` | U5 | relationships | DRY-RUN-OK (combined 300–311) | 22 `prerequisite` edges (21 EXPLICIT / 1 SUPPORTED) | Right-angled triangle → hypotenuse/base → Pythagoras → converse; right-angled triangle → trig ratios (sin/cos/tan) → special angles → trig table → reading table / finding angles; complementary angle relationship |
| `312_mathematics_g9_unit6.sql` | U6 | concepts | DRY-RUN-OK (combined 300–312) | unit row U6 + 4 subsections, 27 concepts, 27 links | All 27 concepts from Unit 6 body text (polygon definitions, convex/concave, interior/exterior angle sums, regular polygon angles, symmetry, circumcircle/incircle/apothem, regular polygon formulas) |
| `313_mathematics_g9_unit6_relationships.sql` | U6 | relationships | DRY-RUN-OK (combined 300–313) | 26 `prerequisite` edges (24 EXPLICIT / 2 SUPPORTED) | Polygon → sides/vertices/interior angles → convex/concave → diagonal → interior angle sum; interior angle → exterior angle → exterior angle sum (360°); sum formulas → regular polygon interior/exterior/central angles; regular polygon → symmetry → center → circumcircle/incircle/apothem → formulas |
| `314_mathematics_g9_unit7.sql` | U7 | concepts | DRY-RUN-OK (combined 300–314) | unit row U7 + 7 subsections, 34 concepts, 34 links | All 34 concepts from Unit 7 body text (congruency postulates SSS/SAS/ASA/RHS, similarity definition/scale factor, AA/SSS/SAS similarity theorems, perimeter/area ratios, construction, applications) |
| `315_mathematics_g9_unit7_relationships.sql` | U7 | relationships | DRY-RUN-OK (combined 300–315) | 32 `prerequisite` edges (28 EXPLICIT / 4 SUPPORTED) | Congruent triangles → SSS/SAS/ASA/RHS; congruency vs similarity → similar figures/scale factor → similar triangles; similar triangles → AA/SSS/SAS similarity theorems → proportionality of sides; similarity → perimeter ratio (k) → area ratio (k²); similarity → construction → applications (indirect measurement, shadow method, Pythagoras via similarity) |
| `316_mathematics_g9_unit8.sql` | U8 | concepts | DRY-RUN-OK (combined 300–316) | unit row U8 + 5 subsections, 26 concepts, 26 links | 13 reused from Physics (Scalar/Vector quantities, Displacement, Algebraic representation, Equal/Negative/Parallel vectors, Triangle/Parallelogram laws, Vector addition/subtraction, Scalar multiplication, Resultant vector, Components); 13 new from Unit 8 body (Directed line segment, Initial/Terminal point, Column vector, Magnitude, Direction (bearing), Position vector, i/j notation, Unit vectors i/j, Magnitude/Direction/From-points of position vector); removed 3 application concepts; removed Graphical representation/Zero vector/Unit vector (not in body) |
| `317_mathematics_g9_unit8_relationships.sql` | U8 | relationships | DRY-RUN-OK (combined 300–317) | 36 `prerequisite` edges (35 EXPLICIT / 1 SUPPORTED) | Scalar→Vector→Displacement; Vector→Directed line segment→Initial/Terminal point; Vector→Equal→Negative; Vector→Parallel; Algebraic→Column vector→Magnitude→Direction (bearing); Vector→Triangle/Parallelogram law→Vector addition→Vector subtraction (uses Negative); Parallel/Vector/Magnitude/Column→Scalar multiplication; Vector addition/Parallelogram→Resultant vector; Vector/Column→Position vector→i,j notation→Unit vectors i,j; Position vector→Magnitude/Direction/From points; Components→i,j notation/Magnitude/Vector addition |
| `318_mathematics_g9_unit9.sql` | U9 | concepts | DRY-RUN-OK (combined 300–318) | unit row U9 + 2 subsections, 49 concepts, 49 links | All 49 concepts from Unit 9 body text (Statistics, data types, collection methods, tabulation, graphical representations, variables, frequency distributions, population/sample, central tendency measures, dispersion measures, mean properties, variance/std dev properties, probability experiment, sample space, event, tree diagram, theoretical probability) |
| `319_mathematics_g9_unit9_relationships.sql` | U9 | relationships | DRY-RUN-OK (combined 300–319) | 49 `prerequisite` edges (all EXPLICIT) | Statistics→Data collection/Tabulation/Graphical/Central tendency/Dispersion; Data collection→Primary/Secondary/Interview/Observation/Survey; Qualitative→Quantitative; Quantitative→Continuous/Discrete; Variable→Frequency distribution→Class interval/Grouped/Histogram; Population→Sample/Census/Sampling frame; Central tendency→Arithmetic mean/Median/Mode; Mean→Sum of deviations/Add constant/Multiply constant; Dispersion→Range/Variance/Standard deviation; Variance→Standard deviation/Properties; Experiment→Experimental/Theoretical probability; Equally likely→Experimental/Theoretical; Experiment→Sample space→Event→Certain/Impossible; Sample space/Event→Theoretical probability; Experiment→Tree diagram; Sample space/Event→Probability of event |

## Next Step
- All 9 units complete. Create `docs/review-math-g9.md` with textbook errors and review notes.
