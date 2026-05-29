# Project Memory — Active State

> The single source of truth for what is actively in-flight. Updated each session.

---

## Status Dashboard

| Area | Status | Last Updated |
|---|---|---|
| Memory layer | ✅ Initialized | 2026-05-29 |
| Core app scaffolding | ⬜ Not started | — |
| Evidence ingestion | ⬜ Not started | — |
| Exhibit formatting | ⬜ Not started | — |
| Binder generation | ⬜ Not started | — |
| Statement drafting | ⬜ Not started | — |
| UI / frontend | ⬜ Not started | — |
| CI / tests | ⬜ Not started | — |

**Legend:** ✅ Done · 🔄 In progress · 🔶 Blocked · ⬜ Not started

---

## Active Sprint / Focus

**Current focus:** Infrastructure setup — establishing memory layer and project conventions before feature development.

### In-progress tasks

- [ ] Define tech stack (language, framework, database)
- [ ] Scaffold initial project structure
- [ ] Create CLAUDE.md with codebase documentation

### Blocked

_Nothing blocked._

---

## Open Decisions

> Questions that must be answered before the related work can proceed.

| # | Question | Blocking | Raised |
|---|---|---|---|
| 1 | What tech stack? (Node/Python/other, framework, DB) | Core scaffolding | 2026-05-29 |
| 2 | Where does uploaded evidence live? (local FS / cloud storage / Supabase) | Evidence ingestion | 2026-05-29 |
| 3 | Output format for exhibits? (PDF, DOCX, HTML) | Exhibit formatting | 2026-05-29 |

---

## Current Branch Map

| Branch | Purpose | State |
|---|---|---|
| `main` | Stable trunk | Clean |
| `claude/persistent-memory-layer-2Qmzo` | Memory layer setup | Active |

---

## Session Log

> Brief one-line note per session to track momentum.

| Date | Summary |
|---|---|
| 2026-05-29 | Initialized repo memory layer; created `/memory/` dir and `/skills/consolidate-memory` skill |

---

## Next Session Checklist

When starting a new session, review these before writing code:

1. Read `recent-memory.md` for the last 48h of context.
2. Check the Status Dashboard above for current state.
3. Review Open Decisions — answer any that are blocking.
4. Run `consolidate-memory` if the last run was > 24h ago.

