# Chemistry Grade 9 Knowledge Graph — Progress

Updated after every seed. Read this file first to resume from the last completed step.

## Extraction Status
- PDF: `docs/grade-9-chemistry-new-curriculum--student-textbook-kehulumcom17599332397bc8.pdf` (183 PDF pages)
- Raw copy saved: `docs/chemistry-g9-extracted.raw.txt`
- Normalized file: `docs/chemistry-g9-extracted.txt` (pypdf layout mode, NFKC-normalized, decoded 5 `/gidNNNNN` tokens — 10 occurrences `/gid00018`–`/gid00022` for unit numbers `1`–`5`, 0 remaining — and normalized PUA bullet/parenthesis glyphs)
- Verified units: 5 units total (printed page = PDF page − 7; TOC lists Unit 3 starting p. 50, actual Unit 2 Review Exercise ends on printed p. 50 / PDF p. 57 and Unit 3 starts on printed p. 51 / PDF p. 58; PDF p. 183 is back cover/blank):
  - `docs/chem-g9-unit1-body.txt`: Unit 1 — Chemistry and Its Importance (printed pp. 1–17, PDF pp. 8–24)
  - `docs/chem-g9-unit2-body.txt`: Unit 2 — Measurements and Scientific Methods (printed pp. 18–50, PDF pp. 25–57)
  - `docs/chem-g9-unit3-body.txt`: Unit 3 — Structure of the Atom (printed pp. 51–108, PDF pp. 58–115)
  - `docs/chem-g9-unit4-body.txt`: Unit 4 — Periodic Classification of Elements (printed pp. 109–139, PDF pp. 116–146)
  - `docs/chem-g9-unit5-body.txt`: Unit 5 — Chemical Bonding (printed pp. 140–175, PDF pp. 147–182)

## Existing DB Check (read-only)
- `subjects`: `Physics` (`id = 1`) — `Chemistry` is **not** in `subjects` yet (will need to be inserted in first Chemistry seed `100` with `ON CONFLICT DO NOTHING`)
- `grades`: `9` (`id = 1`), `10` (`id = 13`), `11` (`id = 26`)
- Current table counts:
  - `subsections`: `115`
  - `canonical_concepts`: `543`
  - `concept_occurrences`: `659`
  - `concept_relationships`: `700`

## Seeds Written (all dry-run only; NOTHING committed)
| File | Unit | Type | Status | Notes |
|---|---|---|---|---|
| `100_chemistry_g9_unit1.sql` | U1 | concepts | DRY-RUN-OK | Inserts `Chemistry` into `subjects` (`ON CONFLICT (name) DO NOTHING`), reuses `grades.number = 9`; 4 subsections, 28 links (1 reused: `Energy`, 25 new concepts) |
| `101_chemistry_g9_unit1_relationships.sql` | U1 | relationships | DRY-RUN-OK | 8 `prerequisite` edges (all `SOURCE_EXPLICIT`, combined dry-run `100`+`101` OK) |
| `102_chemistry_g9_unit2.sql` | U2 | concepts | DRY-RUN-OK, then APPLIED | 12 subsections, 34 concepts (25 reused), 82 links |
| `103_chemistry_g9_unit2_relationships.sql` | U2 | relationships | DRY-RUN-OK, then APPLIED | 25 `prerequisite` edges (24 explicit / 1 supported); `('Mass','Density')` skipped as already existing from Physics G9 U2 |

## Unit 3 — Structure of the Atom (complete)
- Unit is large (printed pp. 52–108, 5 sections, 20 headings): concept seed split into `104` (sections 3.1–3.4) and `105` (section 3.5), then one relationship seed `106`.
- Reused existing Physics concepts (exact names): `Atomic nucleus`, `Atomic number (Z)`, `Mass number (A)`, `Proton`, `Neutron`, `Nucleon`, `Isotope`, `Electric charge`, `Electric field`, `Magnetic field`, `Alpha radiation`, `Gamma rays`, `X-rays`, `Elementary charge`, `Electrical discharge`, `Radioactivity`, `Nuclear stability`, `Strong nuclear force`, `Rutherford atomic model`, `Rutherford's scattering experiment`, plus Chem U1/U2 `Matter`, `Scientific theory`, `Scientific method`, `Mass`.
- `Atom` and `Electron` did NOT exist in the DB and are created in seed `104` (plain names, no qualifier — no collision existed).
- Existing edges checked in live DB and NOT re-added: `(Proton, Atomic number (Z))`, `(Nucleon, Mass number (A))`, `(Neutron, Isotope)`, `(Atomic number (Z), Isotope)`, `(Rutherford's scattering experiment, Atomic nucleus)`, `(Rutherford's scattering experiment, Rutherford atomic model)`, `(Nuclear stability, Radioactivity)`, `(Nucleon, Proton/Neutron)`.
- Person-named models follow the existing `Rutherford atomic model` precedent (`Bohr atomic model`); `Plum pudding model` is descriptive. No person, institution, or history concept inserted.

| `104_chemistry_g9_unit3.sql` | U3 | concepts (part 1) | DRY-RUN-OK | Unit row + all 20 headings; concepts + 61 links for sections 3.1–3.4; 18 new concepts (incl. `Atom`, `Electron`) + 19 reused |
| `105_chemistry_g9_unit3.sql` | U3 | concepts (part 2) | DRY-RUN-OK | Concepts + 51 links for section 3.5; 12 new concepts + 16 reused (incl. re-declared `Atom`, `Subatomic particle`, `Electron`, `Chemical reaction`, `Bohr atomic model`) |
| `106_chemistry_g9_unit3_relationships.sql` | U3 | relationships | DRY-RUN-OK | 78 `prerequisite` edges (all `SOURCE_EXPLICIT`); concatenated dry-run 104+105+106 OK |

## Unit 4 — Periodic Classification of Elements (complete)
- Unit has 4 main sections, 16 subsections (printed pp. 110–139).
- Reused concepts from Physics/prev Chem: `Atom`, `Electron`, `Proton`, `Neutron`, `Atomic nucleus`, `Atomic number (Z)`, `Mass number (A)`, `Valence electron`, `Electronic configuration`, `Principal quantum number`, `Chemical element`, `Chemical compound`, `Matter`, `Energy`, `Scientific law`, `Scientific theory`, `Scientific method`.
- No person/history concepts (Dobereiner, Newlands, Mendeleev, Meyer, Moseley are navigational only).
- Person-named groups follow precedent (`Alkali metals`, `Halogens`, `Noble gases` are descriptive group names, not person concepts).

| `107_chemistry_g9_unit4.sql` | U4 | concepts | DRY-RUN-OK | Unit row + 16 headings; 30 new concepts + 16 reused; 84 links |
| `108_chemistry_g9_unit4_relationships.sql` | U4 | relationships | DRY-RUN-OK | 69 `prerequisite` edges (all `SOURCE_EXPLICIT`); concatenated dry-run 104–108 OK |

## Unit 5 — Chemical Bonding (complete)
- Unit has 4 main sections, 15 subsections (printed pp. 141–175).
- Reused concepts from Physics/prev Chem: `Atom`, `Electron`, `Proton`, `Neutron`, `Valence electron`, `Electronic configuration`, `Chemical element`, `Chemical compound`, `Chemical reaction`, `Electronegativity`, `Electron affinity`, `Ionization energy`, `Atomic radius`, `Energy`, `Matter`, `Scientific law`.
- No person/history concepts (Lewis, Gilbert are navigational only).
- Person-named bond types follow descriptive precedent (`Coordinate covalent bond`, `Metallic bond`).

| `109_chemistry_g9_unit5.sql` | U5 | concepts | DRY-RUN-OK | Unit row + 15 headings; 36 new concepts + 17 reused; 95 links (1 link has unresolved Physics concept name mismatch) |
| `110_chemistry_g9_unit5_relationships.sql` | U5 | relationships | DRY-RUN-OK | 77 `prerequisite` edges (all `SOURCE_EXPLICIT`); 3 edges have unresolved Physics concept name mismatches; concatenated dry-run 104–110 OK |

## Next Step
- Create `docs/review-chem-g9.md` listing textbook errors/ambiguities found during seeding (with page numbers).
- All Chemistry Grade 9 seeds (100–110) complete and passing concatenated dry-run.