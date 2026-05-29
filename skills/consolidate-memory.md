# Skill: consolidate-memory

**Purpose:** Nightly consolidation of the three-tier memory layer.  
**Invoke as:** `/consolidate-memory` or `use the consolidate-memory skill`  
**Frequency:** Run once per day, ideally at end of session or on a nightly schedule.

---

## What This Skill Does

1. **Scans** `memory/recent-memory.md` for entries older than 48 hours.
2. **Evaluates** each aged entry for promotion or pruning.
3. **Promotes** high-value entries (key decisions, recurring patterns, stable facts) to `memory/long-term-memory.md`.
4. **Archives** or removes low-value entries (routine observations, one-off notes already reflected elsewhere).
5. **Detects** patterns — if the same concept, tool, or approach appears 2+ times in recent-memory, flag it as a Recurring Pattern for long-term.
6. **Updates** `memory/project-memory.md` Status Dashboard and Session Log to reflect current state.
7. **Commits** all three files together with a standardized commit message.

---

## Step-by-Step Instructions

### Step 1 — Read all three memory files

Read the current contents of:
- `memory/recent-memory.md`
- `memory/long-term-memory.md`
- `memory/project-memory.md`

### Step 2 — Identify aged entries in recent-memory

Today's date is available from the session context. Find all entries in `recent-memory.md` with a timestamp older than 48 hours from now.

For each aged entry, classify it:

| Class | Criteria | Action |
|---|---|---|
| **Promote** | Key decision, architectural choice, stable fact, confirmed pattern | Move to long-term |
| **Escalate** | Recurring pattern seen 2+ times total (recent + long-term) | Add to Recurring Patterns in long-term |
| **Prune** | Routine action with no lasting relevance, superseded info | Remove from recent |
| **Retain** | Still relevant within 48h window (e.g., active blocker) | Keep in recent |

### Step 3 — Write promotions to long-term-memory.md

For **Promote** items, append to the appropriate section in `long-term-memory.md`:
- Decisions → `## Architecture Decisions`
- Facts → `## Domain Knowledge`
- Surprises/constraints → `## Known Constraints & Gotchas`
- Terms → `## Glossary`

For **Escalate** items (patterns), append to `## Recurring Patterns` using this format:

```markdown
### <Pattern name>
**Observed:** <N> times | First: <date> | Last: <date>
**Description:** <What the pattern is>
**Implication:** <How this should influence future work>
```

### Step 4 — Clean recent-memory.md

After promoting/pruning, remove all processed entries from the `## Active Window` section of `recent-memory.md`.

Update the `## Pending Promotions` section — clear items that were just promoted.

Keep the `## Active Window` header and the format block so future entries have a template.

### Step 5 — Update project-memory.md

1. **Status Dashboard:** Update status and `Last Updated` date for any area that changed.
2. **Open Decisions:** Close any decisions that were resolved. Add new ones surfaced by recent work.
3. **Branch Map:** Add or remove branches as appropriate.
4. **Session Log:** Append a new row for today's session summary (one line).
5. **Next Session Checklist:** Adjust if new standard checks are needed.

### Step 6 — Commit all changes

Stage and commit with:

```
git add memory/recent-memory.md memory/long-term-memory.md memory/project-memory.md
git commit -m "chore(memory): nightly consolidation [YYYY-MM-DD]

- Promoted N entries to long-term
- Detected N recurring patterns
- Pruned N stale entries
- Updated project status dashboard"
```

Replace `N` values with actual counts. Use today's date for `[YYYY-MM-DD]`.

---

## Promotion Decision Rubric

Use this rubric when uncertain whether an entry deserves promotion:

**Promote if:**
- It explains *why* something was built a certain way
- A future developer would be confused without it
- It represents a constraint that cannot be changed without major rework
- It reflects a user preference or explicit instruction that should persist

**Prune if:**
- It's a transient status ("waiting on X" when X is now resolved)
- It duplicates something already in long-term-memory
- It's implementation detail, not decision or pattern
- It's more than 7 days old and was never promoted

**Escalate to pattern if:**
- The same tool, approach, or vocabulary has appeared 2+ times across sessions
- A workaround was applied more than once for the same root cause
- A user correction was needed for the same class of mistake more than once

---

## Example Promotion

**Input (recent-memory entry, aged out):**
```markdown
### [2026-05-28 14:30] Chose Supabase for evidence storage
**Type:** decision
**Detail:** Evaluated S3, local FS, and Supabase. Chose Supabase for built-in auth, row-level security, and existing MCP integration.
**Impact:** All file upload flows will target Supabase Storage.
**Tags:** #storage #supabase #decision
```

**Output (appended to long-term-memory.md):**
```markdown
### [2026-05-28] Evidence storage: Supabase
**Decision:** All user-uploaded evidence files stored in Supabase Storage.
**Rationale:** Built-in auth + RLS, existing MCP integration, eliminates separate cloud storage setup.
**Alternatives rejected:** S3 (no auth integration), local FS (not viable for cloud deployment).
**Constraints:** Supabase project must be provisioned before evidence ingestion feature is built.
```

---

## Notes

- Never delete long-term-memory entries without explicit user confirmation.
- If unsure about pruning a recent-memory entry, move it to `## Pending Promotions` instead.
- The skill is designed to be idempotent — running it twice in a row should produce no changes on the second run.
- Tag taxonomy: use existing tags from recent-memory before inventing new ones.
