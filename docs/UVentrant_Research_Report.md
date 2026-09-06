# UVentrant — Research & Development Report

**Project:** UVentrant (University Entrant) — Ethiopian university entrance-exam prep platform
**Document purpose:** Record what this project is doing, what's been completed, and the repeatable methodology ("flow template") used for every subject/grade so it can be applied consistently going forward.

---

## 1. What UVentrant Is

UVentrant is not a digitized copy of Ethiopian Grade 9–12 textbooks. It is a **knowledge continuum system** that reorganizes the curriculum into a connected graph of concepts, prerequisites, and skills, so a student can be told exactly what to study next and why — instead of working through chapters in textbook order.

Core philosophy:

```
Curriculum → Knowledge → Dependencies → Mastery → Practice → Entrance Exam Readiness
```

### Subjects covered by the Ethiopian entrance exam (Natural Science track)

The platform targets **6 subjects**, not 5 — a correction made partway through this project after verifying the actual EUEE structure:

1. Physics
2. Chemistry
3. Biology
4. Mathematics
5. English
6. **Aptitude** (verbal/quantitative/logical reasoning — not tied to a Grade 9–12 textbook, requires a different sourcing strategy since there's no curriculum PDF to extract from)

### The four-layer architecture

```
CURRICULUM        → what the textbooks actually say (source of truth)
    ↓
KNOWLEDGE GRAPH   → concepts, prerequisites, relationships (our reasoning, evidence-labeled)
    ↓
EXAMINATION       → past entrance-exam questions mapped to concepts (validation layer)
    ↓
MASTERY           → individual student performance (personalization layer)
```

These layers are kept strictly separate — a mistake or gap in one should never corrupt another. This is enforced at the database schema level (separate PostgreSQL schemas: `curriculum`, `knowledge`, `examination`, `mastery`).

---

## 2. What's Actually Done So Far

| Subject | Grades verified | Grades extracted from actual PDF | Status |
|---|---|---|---|
| **Physics** | 9, 10, 11, 12 | 9, 10, 11, 12 | **Complete.** All 4 grades read from source, formulas extracted, cross-grade dependency graph built, quality-gated. |
| **Chemistry** | 9, 10, 11, 12 (titles/units) | 9, 10 | **In progress.** Grades 9–10 extracted from uploaded PDFs. Grades 11–12 verified at title/unit level only (secondary sources) — no PDF uploaded yet. |
| **Biology** | — | — | Not started |
| **Mathematics** | — | — | Not started |
| **English** | — | — | Not started |
| **Aptitude** | — | — | Not started — needs a different research method (past exam papers, not textbooks) |

**Database schema:** designed and built (PostgreSQL), covering all four layers, informed directly by patterns discovered during Physics/Chemistry extraction (e.g. canonical-concept-vs-curriculum-occurrence deduplication, evidence-type tagging, cross-subject concept linking). No data has been seeded into it yet — deliberately, so the schema doesn't need reworking as more subjects reveal new patterns.

**Also produced:** a set of dashboard/UI design prompts (student dashboard, subject explorer, practice screen, progress analytics, admin curriculum tool) — not yet rendered or built.

---

## 3. The Repeatable Flow Template

This is the exact sequence used for Physics (fully) and Chemistry (partially), meant to be repeated identically for every remaining subject and grade. Deviating from this order is what causes uneven, untrustworthy graphs — several checkpoints in this project exist specifically because skipping a step caused problems.

### Phase 1 — Source Verification (before touching any content)

1. Web-search for the subject/grade's New Curriculum textbook (distinguish explicitly from Old Curriculum — Ethiopia went through a 2022/2023 GEQIP-E reform, and both versions circulate online).
2. Find at least 2 independent sources for unit titles, page counts, ISBN.
3. Cross-check — do not silently pick one source over another if they disagree. Record disagreements explicitly.
4. Output a verification table: Grade | Unit # | Exact Title | Source 1 | Source 2 | Confidence | Notes.
5. Output a Source Registry logging every source's type, organization, URL, and confidence.
6. List remaining research gaps honestly — do not treat a secondary aggregator (e.g. a summary website) as equivalent to reading the actual textbook.

### Phase 2 — Primary Source Acquisition

7. Person uploads the actual textbook PDF.
8. Extract text (`pdftotext -layout`). **Check for broken font encoding** — some PDFs (found with Grade 11 Physics) use custom fonts that garble to Unicode nonsense under normal extraction; the workaround is rendering pages to images (`pdftoppm`) and running OCR (`tesseract`), which is slower but reliable.
9. Confirm front matter: ISBN, contract number, publication year, writer/editor credits — this is what proves the file is genuinely the claimed edition, not a mislabeled mirror.
10. Extract the full table of contents with exact page numbers. This becomes the canonical curriculum map, replacing any earlier mirror-based page numbers.

### Phase 3 — Concept Extraction (per unit, per subsection)

11. Read actual body text section by section — never infer content from a subsection title alone.
12. For each subsection, extract only what the source supports:
    - Concepts, definitions, learning objectives
    - Formulas (with variable meanings, units, and conditions of use)
    - Problem-solving procedures/skills
    - Prerequisites explicitly stated or strongly implied by the text
13. Distinguish **canonical concept** from **curriculum occurrence** — a concept like "Newton's Second Law" or "Linear Thermal Expansion" may appear in multiple grades; it should be one concept row with multiple occurrence rows, never duplicated.
14. Label every relationship with one of four evidence tiers:
    - `SOURCE_EXPLICIT` — the textbook literally states the link (e.g. "as you learnt in grade 9") or uses an identical formula/symbols
    - `SOURCE_SUPPORTED` — strongly implied by content, not literally cited
    - `PEDAGOGICAL_INFERENCE` — our own educational reasoning, not textbook-derived
    - `UNRESOLVED` — insufficient evidence either way
15. Never let an inferred relationship get silently upgraded to a fact.

### Phase 4 — Cross-Grade / Cross-Subject Analysis

16. After a grade is extracted, compare it against the grade before it (or, when relevant, against another subject) looking for:
    - **Direct continuations** (identical formula/concept, extended)
    - **Deepened concepts** (same idea, more mathematical rigor at a later grade)
    - **New concepts** (genuinely no earlier precursor — confirmed by checking backward, not assumed)
    - **Reappearances** (literal repeats, e.g. a physics law taught the same way twice)
17. Cross-subject overlaps (e.g. "Temperature Scales" taught independently in both Physics and Chemistry) are linked via a dedicated relationship type rather than merged into one shared concept — this preserves which subject/textbook actually taught it, and prevents inventing a connection the textbooks themselves never made.

### Phase 5 — Quality Gate (before calling a grade "done")

Checklist run at the end of every grade:
- No invented concepts
- No invented prerequisites
- No unsupported cross-grade links presented as fact
- No duplicate canonical concepts
- No Old Curriculum contamination
- Every source-derived claim has a page/source reference
- Every inferred relationship is explicitly labeled
- TOC-only material (subsections not yet body-read) stays marked as such, never silently promoted to "verified"

### Phase 6 — Database / Schema (only after Phase 1–5 stabilize across ALL subjects)

18. Schema design happens once the conceptual model has been proven consistent across enough of the subject matter that it won't need reworking. (For this project: schema was designed once Physics reached full depth across all 4 grades and Chemistry validated the cross-subject-linking pattern.)
19. Seed data / JSON / CSV exports come last — deliberately deferred until Biology, Mathematics, English, and Aptitude have gone through the same phases, so the schema isn't redesigned five times.

---

## 4. Known Open Items (carried forward honestly, not hidden)

- Chemistry Grades 11–12: need PDFs uploaded, currently only title/unit-verified.
- Chemistry Grade 10, Units 5–6 (Metals/Nonmetals, Hydrocarbons): confirmed structurally, not deep-extracted.
- Physics Grade 12, Units 1 & 5: lower formula density by nature of content (narrative/electronics), confirmed at appropriate depth for their type.
- Biology, Mathematics, English, Aptitude: entirely unstarted.
- Aptitude specifically needs a different Phase 1–2 approach since there's no textbook to source from — likely past EUEE aptitude question banks instead.
- Database schema exists but is unpopulated — no seed data yet.

---

## 5. Why This Process, Specifically

Two mistakes this flow is designed to prevent, both of which happened at least once during this project and had to be corrected:

1. **Building on unverified mirrors instead of the real textbook.** Early Grade 9 Physics work briefly relied on secondary aggregator summaries before the actual PDF was available — content from Units 4–7 had to be paused and redone once the real file was uploaded, rather than filled in with generic international physics material.
2. **Uneven depth across grades/units.** Grade 10 Physics was initially extracted at a shallower level than Grade 9 (formulas only, not full conceptual depth) and had to be deliberately deepened before Grade 11 began — otherwise the final graph would be strong in some places and thin in others without anyone noticing until much later.

Both mistakes are now checkpoints baked into the flow above, rather than things to remember informally.
