# Overall study plan (23 roadmaps)

> Goal: a senior/staff backend or architect role abroad.

23 roadmap.sh roadmaps grouped into 5 blocks, continuous tracks and a payments domain track. Total: 25-36 weeks, **~30 weeks in the middle scenario (14 Dec 2026 – mid-July 2027)**.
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

## Payments domain track (added 2026-12-16)

Continuous track, one session per week (~60-75 min), starting 2027-01-04. Each module starts with diagnostic questions; topics I already know from work are fast-tracked.

| # | Module | When | Primary sources | wallet-service link |
| --- | --- | --- | --- | --- |
| D1 | Card ecosystem: 4-party model, issuer/acquirer/scheme, authorization, clearing, settlement, interchange, chargebacks | End of Block 1 | Visa/Mastercard public rules, *Payments Systems in the U.S.* (Benson) | Domain glossary + scope ADR |
| D2 | ISO 8583: MTI, bitmap, data elements, 0100/0200/0400/0800, EMV field 55 | Block 2 (with Java) | ISO 8583 spec summaries, jPOS docs | Small Java parser/builder with tests |
| D3 | Ledger: double-entry, balance invariants, reconciliation, idempotency, FX and rounding | Block 2 (with PostgreSQL) | *Accounting for Developers* (Modern Treasury), Stripe idempotency docs | PostgreSQL ledger schema + reconciliation job |
| D4 | ISO 20022 and account-to-account: pain/pacs/camt, SEPA SCT, SCT Inst, SDD, SWIFT MT to MX | Block 2 (with API Design) | EPC rulebooks, ISO 20022 catalogue | pain.001 to pacs.008 mapping |
| D5 | PSD2 / PSD3 + PSR: AISP/PISP, SCA and exemptions, Berlin Group NextGenPSD2 | End of Block 2 | Directive 2015/2366, RTS 2018/389 | Consent + SCA flow endpoint |
| D6 | PCI DSS v4, tokenization, HSM/PIN block, 3-D Secure 2, EMV | Block 3 (with Security) | PCI DSS v4.0.1, EMVCo 3DS spec | PAN tokenization, PCI scope ADR |
| D7 | EU regulation: Instant Payments Regulation, DORA, GDPR, AMLR, eIDAS 2, IFR, EMI/PI licensing, MiCA overview | Blocks 3-4 | EUR-Lex texts, EBA guidelines | Compliance ADRs, audit log, retention |
| D8 | Payment system design: switch/gateway, fraud and risk, payouts, multi-currency, batch vs real-time settlement | Block 4 (with System Design) | Stripe/Adyen engineering blogs, DDIA | Service split, outbox/saga payment flow |
| D9 | AI in payments: fraud detection, dispute triage | Block 5 | - | AI dispute triage agent |

Each module ends with a short English "explain it to an interviewer" note.
Impact: overall end date moves ~1-2 weeks (mid-July 2027).

## Wallet project by block

Block 1: repo, ADRs, NFRs, CI (no code) · Block 2: Spring Boot API, PostgreSQL ledger, idempotency, Redis · Block 3: Docker, K8s deployment, security hardening · Block 4: split into services, outbox/saga, design doc · Block 5: AI agent.

## Gates and career steps

- Each block ends with a 60-minute mock interview in English on that block's topics.
- Block 3: English CV, LinkedIn, target company list. Applications start in Block 4.
- The schedule is recalibrated at the start of each block based on diagnostic results.
