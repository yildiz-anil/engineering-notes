# Faz 1 · Temel — Haftalık plan

Süre: 9 hafta, 14 Aralık 2026 – 14 Şubat 2027. Günde 1-2 saat; ilk 25 dk DSA (`leetcode-java`), kalanı ana hat.
Detaylı plan (kaynaklar, kontrol soruları): Claude Docs'taki "Faz 1 — Temel: Haftalık Çalışma Planı".

| Hafta | Tarih | Konu | Commit edilecek çıktı | Not başlığı | DSA pattern |
| --- | --- | --- | --- | --- | --- |
| H1 | 14–20 Ara | Git internals | `labs/git/plumbing.sh` | Git bir content-addressable key-value store'dur | Arrays & Hashing |
| H2 | 21–27 Ara | Git workflow, GitHub, wallet kickoff | CI + branch protection, `wallet-service` ADR-0001/0002 | Merge vs rebase | Two Pointers |
| H3 | 28 Ara–3 Oca | Linux 1: process, signal, fd (hafif) | `labs/linux/jvm-process-anatomy.md` | Bir process'in ömrü | Sliding Window |
| H4 | 4–10 Oca | Linux 2: tooling, systemd, troubleshooting | `labs/linux/wallet.service`, `runbooks/jvm-high-cpu.md` | USE method ile ilk 5 dakika | Stack |
| H5 | 11–17 Oca | CS 1: veri temsili, IEEE 754, cache | `labs/cs/money-representation` | Para nasıl temsil edilir? | Binary Search |
| H6 | 18–24 Oca | CS 2: OS, concurrency, virtual memory | `labs/cs/concurrency` | Transfer'de deadlock | Linked List |
| H7 | 25–31 Oca | CS 3: TCP, TLS 1.3, DNS, HTTP | `labs/cs/network` | Bir ödeme isteği kabloda | Trees 1 |
| H8 | 1–7 Şub | CS 4: complexity, caching, hashing, encoding | LRU cache, `labs/cs/encoding` | Encoding: görünmez bug kaynağı | Design + Heap |
| H9 | 8–14 Şub | Tekrar, mock interview, retro | Faz 1 özet notu | Faz 1 retrospektifi | REVIEW tekrarları |

## Çıkış kriterleri

- [ ] 8 haftalık not commit'li, her birinde "Kararım" dolu
- [ ] Kontrol sorularının %80'i kaynaksız anlatılabiliyor
- [ ] Plumbing, JVM process, network capture ve concurrency lab'ları repo'da
- [ ] `leetcode-java`'da ~45 problem, CI yeşil
- [ ] `wallet-service`'te ADR-0001..0005, NFR listesi, CI
- [ ] Mock interview yapıldı, zayıf alanlar Faz 2 planına yazıldı
