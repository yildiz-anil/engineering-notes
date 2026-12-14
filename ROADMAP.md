# Overall study plan (23 roadmaps)

> Goal: a senior/staff backend or architect role abroad.

23 roadmap.sh roadmaps grouped into 5 blocks and 2 continuous tracks. Total: 24-34 weeks, **29 weeks in the middle scenario (14 Dec 2026 – 4 Jul 2027)**.
Whether a topic gets a fast pass or a deep dive is decided at the start of that topic, after a diagnostic test. That is why durations are ranges.

Order follows dependencies: Linux before Docker, SQL before PostgreSQL, Java before Spring Boot, Docker before Kubernetes, Backend before System Design.

## Continuous tracks (whole program)

- **Data Structures & Algorithms + LeetCode:** 25 min every day. DSA theory is studied with that week's pattern. Every Saturday one problem timed, out loud, in English. Target: ~150 problems.
- **Code Review:** from week 1, every PR of mine gets a checklist review. The roadmap itself is completed in Block 4.
- **Claude Code:** used daily as a tool from week 1. The roadmap itself is studied in Block 5.
- **Interview tracks:** system design (weekly from Block 2), one behavioral STAR story per week, one English note and one 5-minute spoken explanation per week.

## Blocks

| Block | Dates (middle scenario) | Roadmap | Order and parallelism | Estimate |
| --- | --- | --- | --- | --- |
| 1 · Foundations | 14 Dec – 17 Jan | Git and GitHub | First topic | 0.5–1 wk |
| | | Linux | After Git; last week bridges to Docker via container primitives | 1–2 wk |
| | | Computer Science | After Linux, core only (data representation, concurrency, networking). The rest is learned with the related topic | 2 wk + spread |
| 2 · Backend core | 18 Jan – 14 Mar | Java (+ JVM) | In parallel with SQL | 1–2 wk |
| | | SQL | In parallel with Java | 0.5–1 wk |
| | | PostgreSQL | After SQL; last week in parallel with Redis | 2–3 wk |
| | | Redis | In parallel with PostgreSQL | 1–1.5 wk |
| | | Spring Boot | After Java, in parallel with API Design | 1–2 wk |
| | | API Design | In parallel with Spring Boot | 1–2 wk |
| | | Backend | Checklist across the block; gap-filling in the last week | 0.5 wk |
| 3 · Infrastructure | 15 Mar – 18 Apr | Docker | Start of block | 1–1.5 wk |
| | | Kubernetes | After Docker | 2–3 wk |
| | | Cyber Security | Across the block, alongside Docker and K8s (API, container and cluster security) | ~2 wk equivalent |
| 4 · Architecture | 19 Apr – 30 May | Software Design and Architecture | Start of block | 1–2 wk |
| | | System Design | Weekly since Block 2; focus here | 3–4 wk |
| | | Software Architect | In parallel with System Design, mostly a checklist | 1–2 wk |
| | | Code Review | Theory to complete the continuous track | 0.5–1 wk |
| 5 · AI | 31 May – 4 Jul | Prompt & Context Engineering | Start of block | 1 wk |
| | | AI Engineer | After Prompt & Context Engineering | 1.5–2 wk |
| | | AI Agents | After AI Engineer, in parallel with Claude Code | 1.5–2 wk |
| | | Claude Code | In parallel with AI Agents | 1 wk |
| Continuous | 14 Dec – 4 Jul | Data Structures & Algorithms | Daily, together with LeetCode | 25 min/day |
| | | LeetCode | Daily; timed on Saturdays | ~150 problems |

## Wallet project by block

Block 1: repo, ADRs, NFRs, CI (no code) · Block 2: Spring Boot API, PostgreSQL ledger, idempotency, Redis · Block 3: Docker, K8s deployment, security hardening · Block 4: split into services, outbox/saga, design doc · Block 5: AI agent.

## Gates and career steps

- Each block ends with a 60-minute mock interview in English on that block's topics.
- Block 3: English CV, LinkedIn, target company list. Applications start in Block 4.
- The schedule is recalibrated at the start of each block based on diagnostic results.
