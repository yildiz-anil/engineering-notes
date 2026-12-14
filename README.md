# engineering-notes

roadmap.sh üzerinden temelden derinlemesine çalışma notlarım, lab'lar ve kararlar.

## Fazlar

| Faz | Kapsam | Durum |
| --- | --- | --- |
| 1 · Temel | Git & GitHub, Linux, Computer Science | Devam ediyor (14 Ara 2026 – 14 Şub 2027) |
| 2 · Backend çekirdeği | Java, SQL, PostgreSQL, Spring Boot, API Design, Redis, Backend | Bekliyor |
| 3 · Altyapı | Docker, Kubernetes, Cyber Security | Bekliyor |
| 4 · Mimari | Software Design & Architecture, System Design, Software Architect, Code Review | Bekliyor |
| 5 · AI | Prompt & Context Engineering, AI Engineer, AI Agents, Claude Code | Bekliyor |

## Çalışma döngüsü (her konu)

1. Birincil kaynak: RFC, man page, resmi doküman, kitap.
2. Mülakat seviyesinde kontrol soruları ve trade-off tartışması.
3. Lab / portfolyo projesine uygulama, commit.
4. Bir sayfalık not: [templates/weekly-note.md](templates/weekly-note.md).

## Yapı

```
faz-1-temel/
  PLAN.md               # haftalık plan
  h1-git-internals/     # her hafta: README.md (not) + sorular.md
labs/                   # çalıştırılabilir egzersizler (git, linux, cs)
runbooks/               # operasyonel notlar (ör. jvm-high-cpu.md)
templates/              # not ve ADR şablonları
```

İlgili repo'lar: `leetcode-java` (günlük DSA), `wallet-service` (portfolyo projesi).
