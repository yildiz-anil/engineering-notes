# engineering-notes

Deep-dive study notes, labs and decisions, following roadmap.sh from the fundamentals up.
Goal: senior/staff backend or architect role abroad. Notes are written in English on purpose.

## Phases (compressed program, ~30 weeks; full plan: [ROADMAP.md](ROADMAP.md))

| Phase | Dates | Scope | Status |
| --- | --- | --- | --- |
| 1 · Foundations | 14 Dec 2026 – 17 Jan 2027 | Git, Linux + container primitives, CS core (data representation, concurrency, networking) | In progress |
| 2 · Backend core | 18 Jan – 14 Mar | Java + JVM internals, SQL + PostgreSQL internals, Spring Boot, API Design, Redis (+ Backend checklist) | Planned |
| 3 · Infrastructure | 15 Mar – 18 Apr | Docker + Kubernetes, Cyber Security | Planned |
| 4 · Architecture | 19 Apr – 30 May | System Design, Software Design & Architecture (+ Architect, Code Review checklists) | Planned |
| 5 · AI | 31 May – 4 Jul | Prompt & Context Engineering, AI Engineer, AI Agents, Claude Code | Planned |

Every phase ends with a gate: a 60-minute mock interview in English.

## Parallel interview tracks

- **Coding:** daily 25 min in [`leetcode-java`](../leetcode-java), one timed problem out loud every Saturday.
- **System design:** one design per week from Phase 2 → [`interview/system-design`](interview/system-design).
- **Behavioral:** one STAR story per week → [`interview/behavioral`](interview/behavioral).
- **English:** weekly notes in English, one 5-minute spoken explanation per week.
- **Payments domain:** one session per week from 4 Jan 2027 (card ecosystem, ISO 8583, ledger, ISO 20022/SEPA, PSD2/PSD3, PCI DSS, EU regulation, payment system design) → [ROADMAP.md](ROADMAP.md#payments-domain-track-added-2026-12-16).

## Study loop (per topic)

0. Diagnostic test (10-15 hard questions). Pass ≥80% → skim and only fill gaps.
1. Primary sources: RFCs, man pages, official docs, books.
2. Interview-level questions and trade-off discussion.
3. Apply it: lab or the wallet project, commit.
4. One-page note: [templates/weekly-note.md](templates/weekly-note.md).

## Layout

```
phase-1-foundations/PLAN.md     weekly plan of the current phase
phase-1-foundations/w1-git/     per week: README.md (note) + questions.md
phase-2-backend/ … phase-5-ai/  later phases
labs/                           runnable exercises (git, linux, cs)
runbooks/                       operational notes
interview/                      behavioral (STAR) and system-design write-ups
templates/                      note, question, ADR, STAR templates
```

Related repos: `leetcode-java` (daily DSA), `wallet-service` (portfolio project).
