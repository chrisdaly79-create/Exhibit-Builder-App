---
name: research-scout
description: Hunts for new information that challenges or updates existing knowledge via web search, Reddit, and Hacker News. Cross-references findings against project docs and stores only validated new insights in long-term-memory.md with timestamp + source. Run automatically 3x nightly via SessionStart hook, or invoke manually with /research-scout.
---

# Research Scout

Hunt for new information that challenges or updates existing project knowledge using web search, Reddit, and Hacker News. Cross-reference against existing docs. Store only validated new insights in `.claude/long-term-memory.md` with timestamp and source.

## Inputs

- `$ARGS` — Optional topic override (e.g., "AI evidence analysis", "court exhibit rules"). If empty, derive topics from project docs.

## Workflow

### Step 1 — Load existing knowledge

Read these files to understand what is already known:

1. `README.md` — project purpose and scope
2. `.claude/long-term-memory.md` — all previously stored insights (note the most recent 10 entries to avoid duplicates)
3. Any `CLAUDE.md`, `docs/`, or spec files in the project root

Extract the core domain areas from the project. For the Exhibit Builder App, these typically include:
- Legal exhibit preparation and court presentation
- Evidence organization and binder construction
- AI-assisted legal document analysis
- eDiscovery and digital evidence handling
- Court rules and formatting requirements

Note any open questions or gaps mentioned in existing docs.

### Step 2 — Build search queries

Generate 6–10 targeted queries. Combine domain topics with intent modifiers:
- "new research [topic]"
- "[topic] best practices 2025"
- "[topic] challenges limitations"
- "[topic] emerging tools"
- "[topic] court rules update"

If `$ARGS` is set, prepend 2–3 topic-specific queries.

Example base queries for this project:
- "AI legal document analysis 2025"
- "court exhibit formatting rules update"
- "eDiscovery AI tools new"
- "evidence binder digital vs paper court"
- "legal tech exhibit builder software"
- "court presentation AI challenges"

### Step 3 — Web search

For each query, call `WebSearch`. Collect the top 3–5 results per query. For each result record:
- Source URL
- Publication date (if visible)
- Key claim or finding in one sentence
- Whether it **challenges**, **confirms**, or **extends** existing knowledge

Fetch full content from the 2–3 most promising URLs via `WebFetch` when the snippet is insufficient to evaluate the claim.

### Step 4 — Reddit search

Search Reddit for practitioner discussions using `WebSearch` with `site:reddit.com` prefixes:

Run these site-scoped queries (swap in project topics):
- `site:reddit.com/r/legaltech {topic}`
- `site:reddit.com/r/law {topic}`
- `site:reddit.com/r/paralegal {topic}`
- `site:reddit.com/r/ediscovery {topic}`
- `site:reddit.com/r/lawyers {topic}`

For each query, fetch the top 1–2 Reddit threads via `WebFetch` using the thread URL. Extract:
- Community pain points
- Tool recommendations or warnings
- Emerging practices or workarounds
- Contradictions to mainstream claims

### Step 5 — Hacker News search

Search HN for technical and startup perspectives:

Run `WebSearch` queries:
- `site:news.ycombinator.com {topic}`
- `site:hn.algolia.com {topic}`

Also fetch recent HN search results directly:
- `WebFetch` `https://hn.algolia.com/api/v1/search?query={encoded_topic}&tags=story&hitsPerPage=10`

Parse the JSON response. For the top 3–5 stories, fetch the HN thread URL and extract:
- Technical critiques of existing approaches
- Novel tools or frameworks announced
- Contrarian takes from practitioners
- High-signal comments (score > 50) that challenge assumptions

### Step 6 — Cross-reference against existing docs

For each finding, compare against `.claude/long-term-memory.md` and project docs. Classify:

| Tag | Meaning |
|-----|---------|
| `NEW` | Not previously known or stored |
| `CHALLENGES` | Contradicts or materially updates existing knowledge |
| `CONFIRMS` | Supports what's already stored — do not re-store |
| `DUPLICATE` | Already in long-term-memory.md — skip |

### Step 7 — Validate before storing

Only store a finding if it passes ALL of these gates:

1. Tagged `NEW` or `CHALLENGES` (skip CONFIRMS and DUPLICATES entirely)
2. Source is credible: peer-reviewed publication, established news outlet, official court/gov site, or a high-karma Reddit/HN thread (not spam, satire, or low-effort content)
3. Directly relevant to the project domain (legal tech, exhibit building, court procedure, evidence management, or AI in law)
4. Specific and actionable — a vague trend does not qualify; a named tool, rule change, or measurable finding does

For `CHALLENGES` findings: explicitly note what prior knowledge is being updated and why.

### Step 8 — Append to long-term-memory.md

Open `.claude/long-term-memory.md` and append at the **bottom** using this exact format:

```
---

## [YYYY-MM-DD HH:MM UTC] Research Scout Run

**Queries run:** N  |  **Sources checked:** N  |  **Validated insights:** N

### Findings

#### {Concise finding title}
- **Tag**: NEW | CHALLENGES
- **Source**: {full URL}
- **Date**: {publication date or "retrieved YYYY-MM-DD"}
- **Insight**: {2–4 sentences. What was found, why it matters, what it changes.}
- **Relevance**: {One sentence on the direct impact to this project.}
- **Updates prior belief** (CHALLENGES only): {What existing belief this overrides and why.}

#### {Next finding title}
...

```

If no findings passed validation, still append a timestamped "no new validated insights" entry so the run is auditable.

### Step 9 — Report to user

After writing, output this summary:

```
Research Scout — [YYYY-MM-DD HH:MM UTC]

Queries run:            {N}
Sources checked:        {N}
Findings collected:     {N}
Validated & stored:     {N}

Top insight:
  "{One sentence summary of the most important new finding, or 'No new validated insights this run.'}"

Full log → .claude/long-term-memory.md
```

---

## Scheduling notes

This skill is designed to run **3× nightly** via the `nightly-research-trigger.sh` SessionStart hook (configured in `.claude/settings.json`). Target windows: **22:00, 02:00, and 06:00 UTC**.

When triggered automatically by the hook, run the skill without waiting for user confirmation and skip the Step 9 report (the log in `long-term-memory.md` is the record).

For local environments with cron access, use `.claude/hooks/research-scout-cron.sh` instead.
