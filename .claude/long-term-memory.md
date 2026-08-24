# Long-Term Memory

Validated insights collected by the `/research-scout` skill. Each entry is timestamped, sourced, and cross-referenced against project docs before being stored.

**Format**: `## [YYYY-MM-DD HH:MM UTC] Research Scout Run` sections appended chronologically.  
**Storage rule**: Only `NEW` or `CHALLENGES` findings that pass credibility, relevance, and specificity gates are written here.

---

## [2026-06-01 00:00 UTC] Initial file created

This file was created when the research-scout skill was installed. No research has run yet.

Scheduled windows: **22:00, 02:00, 06:00 UTC** (via `nightly-research-trigger.sh` SessionStart hook).  
Manual invocation: `/research-scout` (optionally with a topic argument, e.g. `/research-scout AI evidence tagging`).

---

## [2026-08-24 00:00 UTC] Research Scout Run

**Queries run:** 8  |  **Sources checked:** 22  |  **Validated insights:** 6

### Findings

#### Proposed Federal Rule of Evidence 707 — AI-generated evidence now subject to expert-testimony standard

- **Tag**: NEW
- **Source**: https://www.meyersnave.com/proposed-new-federal-rule-regarding-ai-generated-evidence/ · https://judicialstudies.duke.edu/2025/10/reuters-qa-fre707-ai-evidence/ · https://www.purduegloballawschool.edu/blog/news/ai-generated-materials-federal-rules-evidence
- **Date**: Public comment closed 2026-02-16; final Committee vote 2026-05-07
- **Insight**: The Advisory Committee on Evidence Rules proposed FRE 707, which would require "machine-generated evidence" (any AI-produced output offered as evidence) to satisfy Rule 702 expert-testimony standards when presented without a qualified expert witness. A two-step burden-shifting process is introduced: an opponent who credibly suspects deepfake/AI fabrication can challenge the exhibit, at which point the proponent must prove authenticity by a "more likely than not" standard — higher than the traditional "sufficient to support a finding." Critics note the rule only applies when the proponent acknowledges AI creation, leaving unadmitted AI-altered evidence in a gap.
- **Relevance**: Any AI-analyzed output the Exhibit Builder App produces (summaries, extracted facts, drafted statements) may face FRE 707 scrutiny when offered as exhibits; the app should surface its reasoning chain and allow a human expert attestation workflow so produced exhibits meet Rule 702 standards.

---

#### Half of all modern case files are non-text — but most legal AI tools are text-only

- **Tag**: NEW
- **Source**: https://vidizmo.ai/blog/legal-document-processing (retrieved 2026-08-24)
- **Date**: retrieved 2026-08-24
- **Insight**: Industry analysis finds that documents constitute roughly half of a modern case file, while video, audio, and image evidence carry the other half. Despite this, the overwhelming majority of legal AI tools in the 2025–2026 market read text and only text. The highest-value AI tasks identified are first-pass review and triage, cited Q&A across the full case file, multilingual processing, and deposition/recording analysis — the latter two requiring multimodal capability.
- **Relevance**: The Exhibit Builder App's roadmap should include multimodal ingestion (video, audio, images) as a near-term priority; building text-only exhibit organization leaves half the evidence unaddressed and cedes ground to multimodal competitors.

---

#### Federal courts now mandate digital exhibits as PDFs with cryptographic authentication

- **Tag**: NEW
- **Source**: https://www.hib.uscourts.gov/news/trial-exhibit-procedures · https://www.wawd.uscourts.gov/sites/wawd/files/RBLProceduresforHandlingExhibits.pdf · https://truescreen.io/articles/admissibility-digital-evidence-guide/
- **Date**: 2026 court standing orders
- **Insight**: Multiple federal district courts now require all trial exhibits to be submitted as PDFs on a USB drive with sequentially numbered filenames (e.g. `Exhibit_001.pdf`). Audio/video evidence must be on a separate flash drive containing only admitted evidence. Beyond formatting, courts require four authentication elements: verified origin with timestamp, cryptographic hash proving post-capture integrity, documented chain of custody for every access event, and compliance with FRE 901/902. Forensic duplicates are accepted as originals only when bit-stream imaging and hash verification are demonstrated.
- **Relevance**: The Exhibit Builder App's export module must produce court-compliant PDF packages with sequential numbering and should generate or attach cryptographic hash documentation alongside exhibits to satisfy authentication requirements out-of-the-box.

---

#### eDiscovery AI benchmark: 500,000 documents per hour, 80%+ automated review (Epiq, 2026)

- **Tag**: NEW
- **Source**: https://www.epiqglobal.com/en-us/resource-center/news/epiq-expands-ai-capabilities-in-ediscovery-software-accelerating-data-analysis-and-discovery · https://ediscoverytoday.com/2026/02/19/epiq-expands-ai-capabilities-in-ediscovery-software/
- **Date**: 2026-02-19
- **Insight**: Epiq announced AI enhancements to Epiq Discover that can analyze up to 500,000 documents per hour (4× the nearest competitor), automate over 80% of document review, reduce total review time by up to 90% vs. traditional methods, and conduct fact research up to 45× faster than manual workflows. The architecture uses NLP-driven context-aware classification replacing traditional technology-assisted review (TAR) keyword workflows.
- **Relevance**: Establishes the performance ceiling the Exhibit Builder App's AI analysis component will be measured against in enterprise contexts; users comparing tools will expect sub-hour turnaround on large document sets.

---

#### AI legal reasoning faces "legally defensible" challenge — reproducibility and explainability gap

- **Tag**: NEW
- **Source**: https://news.ycombinator.com/item?id=47756245 (HN thread, April 2026 — "AI ran into the cold hard reality of the legal profession")
- **Date**: 2026-04 (retrieved via search snippet 2026-08-24)
- **Insight**: An April 2026 Hacker News discussion (flagged as notable by the community) centers on the finding that AI-produced legal analysis "can't be legally defended in many cases because it is not derived from a reasonable, logical, reproduceable decision-making process." Courts and opposing counsel increasingly demand that any AI-generated legal conclusion come with an auditable, step-by-step reasoning log that a human attorney can verify and stake their license on.
- **Relevance**: The Exhibit Builder App's statement-drafting and evidence-analysis outputs should include an explicit reasoning trace (sources cited, logic steps, confidence indicators) so the attorney of record can review and attest to them before submission — not just a final answer but a verifiable audit trail.

---

#### Active competitors in AI exhibit/trial prep space: ProPlaintiff.ai (G2 Best Software 2026) and TrialView

- **Tag**: NEW
- **Source**: https://www.g2.com/products/proplaintiff-ai/reviews · https://www.g2.com/products/trialview/discuss
- **Date**: retrieved 2026-08-24
- **Insight**: ProPlaintiff.ai won a G2 Best Software 2026 award and is an active AI-powered plaintiff litigation tool; TrialView is listed on G2 with community discussion around courtroom exhibit display and management. Both occupy the same market segment as the Exhibit Builder App. ExhibitsPad (iOS App Store) is a third product — an electronic exhibits binder app that mirrors iPads for courtroom display via USB drive ingestion.
- **Relevance**: The Exhibit Builder App competes directly with at least three established tools; differentiation likely lies in the AI-drafting of statements and binder assembly automation rather than pure exhibit display (where ExhibitsPad and TrialView are already established).
