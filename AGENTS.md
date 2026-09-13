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
