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
