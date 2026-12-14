# Genel çalışma planı (23 roadmap)

> 2026-12-14 · Hedef: yurt dışında Senior/Staff Backend veya Architect rolü

23 roadmap 5 blokta ve 2 sürekli hatta toplanıyor. Toplam süre 24-34 hafta, orta senaryoda **29 hafta (14 Aralık 2026 – 4 Temmuz 2027)**.
Bir konuyu hızlı mı geçeceğimize, derine mi ineceğimize o konu başlarken, tanı sınavından sonra birlikte karar veriyoruz. Süreler bu yüzden aralık olarak verildi.

Sıra bağımlılığa göre kuruldu: Linux Docker'dan, SQL PostgreSQL'den, Java Spring Boot'tan, Docker Kubernetes'ten, Backend de System Design'dan önce geliyor.

## Sürekli hatlar (tüm program)

- **Data Structures & Algorithms + LeetCode:** her gün 25 dk. DSA teorisi o haftanın pattern'iyle birlikte çalışılıyor. Cumartesi bir problem süreli, sesli ve İngilizce. Hedef ~150 problem.
- **Code Review:** 1. haftadan itibaren kendi PR'larına checklist ile review. Roadmap'in kendisi Blok 4'te tamamlanıyor.
- **Claude Code:** 1. haftadan itibaren günlük araç olarak kullanılıyor. Roadmap'in kendisi Blok 5'te çalışılıyor.
- **Mülakat hatları:** system design (Blok 2'den itibaren haftada 1), behavioral STAR hikayesi (haftada 1), İngilizce not ve 5 dakikalık sesli anlatım (haftada 1).

## Bloklar

| Blok | Tarih (orta senaryo) | Roadmap | Sıra ve paralellik | Tahmini süre |
| --- | --- | --- | --- | --- |
| 1 · Temel | 14 Ara – 17 Oca | Git and GitHub | İlk konu | 0,5–1 hf |
| | | Linux | Git'ten sonra; son haftası container primitives ile Docker'a köprü | 1–2 hf |
| | | Computer Science | Linux'tan sonra, yalnızca çekirdek (veri temsili, concurrency, networking). Geri kalanı ilgili konuyla birlikte çalışılıyor | 2 hf + dağıtık |
| 2 · Backend çekirdeği | 18 Oca – 14 Mar | Java (+ JVM) | SQL ile paralel | 1–2 hf |
| | | SQL | Java ile paralel | 0,5–1 hf |
| | | PostgreSQL | SQL'den sonra; son haftası Redis ile paralel | 2–3 hf |
| | | Redis | PostgreSQL ile paralel | 1–1,5 hf |
| | | Spring Boot | Java'dan sonra, API Design ile paralel | 1–2 hf |
| | | API Design | Spring Boot ile paralel | 1–2 hf |
| | | Backend | Blok boyunca kontrol listesi; son hafta boşluk kapatma | 0,5 hf |
| 3 · Altyapı | 15 Mar – 18 Nis | Docker | Blok başında | 1–1,5 hf |
| | | Kubernetes | Docker'dan sonra | 2–3 hf |
| | | Cyber Security | Blok boyunca Docker ve K8s ile paralel (API, container ve cluster güvenliği) | ~2 hf eşdeğeri |
| 4 · Mimari | 19 Nis – 30 May | Software Design and Architecture | Blok başında | 1–2 hf |
| | | System Design | Blok 2'den beri haftalık; burada yoğunlaşıyor | 3–4 hf |
| | | Software Architect | System Design ile paralel, büyük kısmı kontrol listesi | 1–2 hf |
| | | Code Review | Sürekli hattın teorik tamamlanması | 0,5–1 hf |
| 5 · AI | 31 May – 4 Tem | Prompt & Context Engineering | Blok başında | 1 hf |
| | | AI Engineer | Prompt'tan sonra | 1,5–2 hf |
| | | AI Agents | AI Engineer'dan sonra, Claude Code ile paralel | 1,5–2 hf |
| | | Claude Code | AI Agents ile paralel | 1 hf |
| Sürekli | 14 Ara – 4 Tem | Data Structures & Algorithms | Her gün, LeetCode ile birlikte | Günde 25 dk |
| | | LeetCode | Her gün; Cumartesi süreli | ~150 problem |

## Wallet projesi bloklara göre

Blok 1: repo, ADR'ler, NFR, CI (kod yok) · Blok 2: Spring Boot API, PostgreSQL ledger, idempotency, Redis · Blok 3: Docker, K8s deploy, güvenlik sertleştirme · Blok 4: servislere bölme, outbox/saga, design doc · Blok 5: AI agent.

## Kapılar ve kariyer adımları

- Her blok sonunda o bloğun konularından 60 dakikalık İngilizce mock interview.
- Blok 3: İngilizce CV, LinkedIn, hedef şirket listesi. Blok 4'ten itibaren başvurular.
- Her blok başında takvim, test-out sonuçlarına göre yeniden kalibre ediliyor.
