# Phase 1 · Foundations: weekly plan

5 weeks, 14 Dec 2026 – 17 Jan 2027. 1-2 h/day: first 25 min LeetCode (`leetcode-java`), the rest on the main track.
Detailed plan (sources, questions): Claude Docs, "Faz 1 — Temel: Haftalık Çalışma Planı".

Weekly rhythm: Mon diagnostic test · Tue-Wed primary sources · Thu-Fri lab + commit · Sat English note + timed LeetCode · Sun STAR story.

Moved out of Phase 1 (learned just-in-time): virtual memory, paging, GC → Phase 2 Java/JVM · storage/DB internals → Phase 2 PostgreSQL · hashing, caching, encoding → Phase 2 Redis/Java · complexity → daily LeetCode.

| Week | Dates | Topic | Commit | Note title | LeetCode pattern |
| --- | --- | --- | --- | --- | --- |
| H1 | 14–20 Dec | Git: test-out, internals, workflow | `labs/git/plumbing.sh`, CI + branch protection, wallet ADR-0001/0002 | Git is a content-addressable key-value store | Arrays & Hashing |
| H2 | 21–27 Dec | Linux 1: process, signal, fd | `labs/linux/jvm-process-anatomy.md` | The life of a process: from fork to SIGKILL | Two Pointers |
| H3 | 28 Dec–3 Jan | Linux 2 + container primitives (light, holidays) | `labs/linux/mini-container.sh`, `runbooks/jvm-high-cpu.md` | A container is just a process | Sliding Window |
| H4 | 4–10 Jan | CS core 1: data representation + concurrency | `labs/cs/money-representation`, `labs/cs/concurrency`, wallet ADR-0003/0004 | How to represent money, and how not to deadlock a transfer | Stack + Binary Search |
| H5 | 11–17 Jan | CS core 2: TCP, TLS 1.3, DNS, HTTP + **Phase 1 gate** | `labs/cs/network`, wallet ADR-0005 | What a payment request looks like on the wire | Linked List + Trees |

## Exit criteria

- [ ] 5 English notes committed, each with "My decision" filled in
- [ ] Plumbing, JVM process, mini-container, money/concurrency and network labs in the repo
- [ ] ~28 problems in `leetcode-java`, CI green
- [ ] `wallet-service`: ADR-0001..0005, NFR list, CI
- [ ] 5 STAR stories written in English
- [ ] Phase 1 gate: English mock interview passed, gaps added to the Phase 2 plan
