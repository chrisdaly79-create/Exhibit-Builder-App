# Long-Term Memory — Distilled Facts & Patterns

> Promoted from `recent-memory.md` by `/skills/consolidate-memory`. Entries here are stable, high-confidence, and manually reviewed or automatically promoted after recurring observation.

---

## Project Identity

| Field | Value |
|---|---|
| **Name** | Exhibit-Builder-App |
| **Purpose** | AI-assisted tool for organizing evidence, analyzing content, drafting statements, and creating court binder exhibits |
| **Target Users** | Legal professionals, pro-se litigants preparing court presentations |
| **Repo** | `chrisdaly79-create/exhibit-builder-app` |

---

## Architecture Decisions

> Record here: why X was chosen over Y, what was explicitly ruled out, and non-obvious constraints.

<!-- Example format:
### [YYYY-MM-DD] <Decision title>
**Decision:** <What was decided>
**Rationale:** <Why>
**Alternatives rejected:** <What was considered and why it lost>
**Constraints:** <Any hard limits this decision must respect>
-->

### [2026-05-29] Persistent memory layer adopted
**Decision:** Three-tier memory system (`recent` / `long-term` / `project`) stored as Markdown files in `/memory/`.
**Rationale:** Ephemeral cloud sessions lose context; Markdown files committed to git survive across sessions and are human-readable.
**Alternatives rejected:** Database/vector store — overkill for a single-developer project at this stage.
**Constraints:** Files must stay readable without tooling; no binary formats.

---

## Recurring Patterns

> Behaviors, idioms, or preferences observed 2+ times across sessions.

<!-- consolidate-memory promotes patterns here when they appear in recent-memory 2+ times -->

---

## Domain Knowledge

> Stable facts about the legal / exhibit domain that inform implementation.

- Court exhibits typically require: sequential numbering, clear chain-of-custody metadata, authenticated source references.
- Binder organization follows a standard structure: table of contents → index → tabbed sections → supporting documents.
- Evidence descriptions must be factually neutral and avoid argument in the label.

---

## Known Constraints & Gotchas

> Hard limits, third-party quirks, and anything that surprised us once.

<!-- Add entries as they are discovered -->

---

## Glossary

> Project-specific terms and abbreviations.

| Term | Meaning |
|---|---|
| Exhibit | A single piece of evidence formatted for court presentation |
| Binder | A compiled collection of exhibits with index and TOC |
| Statement | A narrative document accompanying a binder section |

