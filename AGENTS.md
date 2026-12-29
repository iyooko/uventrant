# UVentrant — AI Development Rules

## Project
Web app, React frontend + Node backend (stack details TBD as project develops).
Early stage — this file will be updated as architecture, conventions, and
known issues get established.

## Critical rules
- Never modify .env or credentials without explicit confirmation.
- Show full diff before considering a task complete. Do not auto-commit
  unless explicitly requested.
- If a change could affect production data, auth, schemas, or is
  destructive, stop and ask before proceeding.
- Update this file when architecture decisions are made, so future
  sessions don't have to rediscover them.

## Credential handling
- Never console.log, print, or otherwise output a full connection
  string, API key, or password value — not even for debugging. If a
  connection fails, log which env var is missing/undefined, not its
  value. This applies to MONGODB_URI, POSTGRES_URI, and any API keys.

## Infrastructure gotchas
- Supabase free-tier projects auto-pause after ~7 days of inactivity.
  If a Postgres query fails with "(ENOTFOUND) tenant/user ... not
  found", check the Supabase dashboard for a "Project paused" banner
  and click Restore/Resume before assuming it's a credential problem.

## Knowledge-graph seed rules (all subjects)
- Dry-run only: never run seeds with --commit. Never edit an applied seed; fix mistakes in a new seed. No git commit or push by agents. Never print or edit secrets or .env.
- Seed pattern: copy seeds 045 (first-of-grade), 053 (concepts), 055 (relationships), 066 (cross-grade). Temp links table plus a DO $$ count guard.
- canonical_concepts.name is UNIQUE across ALL subjects. Query existing names first. Same idea: reuse the exact name. Different meaning: add a qualifier, e.g. "Energy (chemical)". Names are singular and capitalized.
- No concepts for people, institutions or history. Never use a person as a prerequisite.
- Prerequisite edge: FROM is the prerequisite of TO. Check direction on every edge. Prefer few solid edges. PEDAGOGICAL_INFERENCE only sparingly. No branch-of-science or example-only edges.
- No duplicate edges (check the live DB first), no same-pair-different-type, no self-loops.
- Textbook errors: never copy them into concepts. List them with page numbers in docs/review-<subject>-g<N>.md.
- Chemistry seeds are numbered from 100 upward. Physics uses 067-099.
- Keep docs/progress-<subject>-g<N>.md updated after every seed.
