# Mathematics Grade 9 — Textbook Review Notes

Source: FDRE Ministry of Education (GEQIP-E), 2023 curriculum, 375 PDF pages.
Authors: Gurju Awgichew Zergaw (PhD), Adem Mohammed Ahmed (PhD).

## Textbook Errors

| Unit | Page (printed) | PDF Page | Error | Correction |
|------|----------------|----------|-------|------------|
| 4 | — | 162 | Unit opener title misspelled: "SOLVING INQUALITIES" | Use TOC/header spelling: "Solving Inequalities" |
| 8 | — | 10 (TOC) | TOC line reads "VECTORS IN TWO **DIMENTIONS**" | Opener and running header spell it correctly ("Dimensions") — cosmetic |
| 9 | 311 | 322 | Unit opener: "Unit Outcomes" lists "Collect and represent simple statistical data using different methods such as histograms." — but the unit has only 2 subsections (9.1, 9.2); the TOC lists 9.1 Statistical Data, 9.2 Probability, then Summary, Review Exercise. | No action needed — body text matches |
| 9 | 346 | 358 | Definition 9.10 and 9.11 numbering restarts from 9.10 (after 9.9 in 9.1.4) — inconsistent with 9.1–9.9 used in 9.1.3–9.1.4 | Numbering collision: 9.1–9.9 in statistics, then 9.10–9.15 in probability. Use context (unit section) to disambiguate. |

## Extraction Notes

- **Page mapping**: printed page = PDF page − 11 (verified at every unit boundary via footers).
- **Clean extraction**: 0 `/gidNNNNN` tokens and 0 PUA glyphs (cleaner than Chemistry G9).
- **Minor layout artifacts**: split digits on copyright page ("August 202 3" / "© 202 ... All 3" → both 2023), some extra inter-word spacing (e.g., "wil l be able" on welcome page).
- **pypdf warning**: "Rotated text discovered. Output will be incomplete." on PDF page 1 only (cover spine text). No body content lost.

## Seed Coverage Summary

| Unit | Title | Seeds | Concepts | Edges | Subsections |
|------|-------|-------|----------|-------|-------------|
| 1 | Further on Sets | 300, 301 | 34 | 42 | 19 |
| 2a | The Number System (§2.1–2.3) | 302, 303 | 27 | 25 | 14 |
| 2b | The Number System (§2.4–2.5) | 304, 305 | 29 | 34 | 16 |
| 3 | Solving Equations | 306, 307 | 24 | 31 | 12 |
| 4 | Solving Inequalities | 308, 309 | 32 | 40 | 5 |
| 5 | Introduction to Trigonometry | 310, 311 | 17 | 22 | 2 |
| 6 | Regular Polygons | 312, 313 | 27 | 26 | 4 |
| 7 | Congruency and Similarity | 314, 315 | 25 | 32 | 7 |
| 8 | Vectors in Two Dimensions | 316, 317 | 26 | 36 | 5 |
| 9 | Statistics and Probability | 318, 319 | 49 | 49 | 2 |
| **Total** | | **20 seeds** | **260** | **337** | **76** |

## Concept Reuse from Physics (Seeds 316, 318)

The following Physics concepts were reused where mathematical definition is identical and Unit 8/9 body text covers them:

**Unit 8 (Vectors):**
- Scalar quantities, Vector quantities, Displacement, Algebraic representation of a vector
- Equal vectors, Negative of a vector, Parallel vectors
- Triangle law of vector addition, Parallelogram law of vector addition
- Vector addition, Vector subtraction, Scalar multiplication of a vector
- Resultant vector, Components of a vector

**Unit 9 (Statistics & Probability):**
- No concept reuse from Physics (different domain).

**Physics concepts NOT reused (Unit 8 text does not cover them):**
- Graphical representation of a vector, Zero vector, Unit vector
- Edges to these were removed from seed 317.

## Seed 314/315 Fixes Applied

- **Removed application concept**: "Indirect measurement using similar triangles" (subsection 7.7 only applies prior concepts, no new definition).
- **Renamed sentence-style concepts** to noun form:
  - "Circles are similar" → "Similar circles"
  - "Squares are similar" → "Similar squares"
  - "Regular polygons are similar" → "Similar regular polygons"
- **Added missing** `INSERT INTO subjects (name) VALUES ('Mathematics') ON CONFLICT (name) DO NOTHING;` to seed 314 (same pattern as seeds 300, 316).
- **Removed edges** to removed concept in seed 315.
- **Renamed concepts** in seed 315 edges to match new names.

## Seed 316/317 Fixes Applied (Unit 8)

- **Added missing** `INSERT INTO subjects` to seed 316.
- **Split slash-joined name**: "Relative velocity / river crossing (application)" → removed (application concept).
- **Reused existing "Displacement"** (Physics) instead of creating "Displacement (vector)" — same idea.
- **Dropped 3 application/worked-example concepts**: "Displacement vector (application)", "Resultant force (application)", "Relative velocity / river crossing (application)" — body text only has examples/exercises, not definitions.
- **Linked 3 of 6 Physics concepts** that appear in body text (Resultant vector, Vector addition, Components of a vector); removed edges for 3 that don't (Graphical representation of a vector, Zero vector, Unit vector).

## Concept Naming Conventions Followed

- Singular, capitalized names (e.g., "Similar circles", not "Circles are similar").
- Qualifiers for disambiguation where needed (e.g., "Scale factor (similarity)", "Included angle (SAS similarity)").
- No concepts for people, institutions, or history.
- No worked-example or application-only concepts unless the body text explicitly defines them.

## Prerequisite Edge Direction

FROM = prerequisite, TO = dependent concept. Verified on every edge.

## Evidence Tiers

- `SOURCE_EXPLICIT`: Direct textbook statement (definition, theorem, formula).
- `SOURCE_SUPPORTED`: Strong textbook implication but not verbatim definition.
- `PEDAGOGICAL_INFERENCE`: Used sparingly (only 1 in Unit 9, 4 in Unit 7, etc.).

## Remaining Work

- No further seeds needed for Mathematics Grade 9 (all 9 units complete).
- Review file created for reference.