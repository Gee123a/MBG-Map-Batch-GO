# Province #37: Papua Selatan — SPPG ↔ named school pairs

- **Unique `(SPPG, school)` pairs:** **54** (target ≥ 100: **not met**; first pass 39, second pass +15 — Papua Selatan had only 20 licensed SPPG across four regencies as of October 2026, and most units do not publish per-school rosters online)
- **Regencies / cities covered:** **4 / 4** with verified named `(SPPG, school)` pairs (**100%** regency coverage)
- **Kitchens:** **11**
- **Verification:** Rows 1–39 (first pass): every cited URL returned HTTP 200 and was read directly in Python (no `wpr.py` / `probe.py`, no snippet-only rows, no guessed kitchen-to-school attribution).
- **Second pass (27 Dec 2026):** rows 40–54. Pages were opened with a page-reading tool that summarises them, by Haiku subagents; no `wpr.py` / `probe.py`. An exact-text check of these rows is still to be done.

## Caveats

- **(†) 0 rows:** none. Every first-pass row was verified directly against live HTTP 200 page text.
- **(‡) 4 rows:** 3 from the first pass and 1 from the second pass. In the second pass, ‡ means the source implies the link or it needs two sources. First pass: Merauke rows 16 (`SD Gudang Arang`), 19 (`SD Yapis`), and 20 (`SMP Negeri Gudang Arang`) under `SPPG Merauke Seringgu Jaya 2` (18 Dec 2026) — these school names also appear under `SPPG Putri Papua Selatan` (4 Aug 2025). Both are retained as distinct `(SPPG, school)` pairs because they are distinct kitchens reported 16 months apart, reflecting BGN roster reassignment between semesters (explicitly noted by Kepala SPPG Seringgu Jaya 2 Melinda Afsari Siregar in `rri.co.id/merauke/asta-cita/2990836`).
- **(§) 0 rows:** none.
- **Provincial overview (Oct 2026):** On 2 Oct 2026, Koordinator Regional BGN Papua Selatan Sadika Nur Hidayah reported **20 licensed operational SPPG** across all 4 regencies (`14` Merauke, `4` Asmat, `1` Boven Digoel, `1` Mappi), with 3 previously IPAL-suspended units reopened; 1 additional unit (`SPPG Malind Padang Raharja`, Merauke) was held pending review, while `SPPG Merauke Kelapa 5-1` (Yayasan Satuan Komando Kesejahteraan Prajurit) and `SPPG Merauke Kelapa 5-2` launched the same day (https://suara.merauke.go.id/post/5278/terdapat-20-unit-sppg-di-papua-selatan-telah-berizin-operasional-satu-masih-tertahan.html).
- **Kabupaten Merauke (30 pairs, 6 kitchens; text below is from the first pass):**
  - `SPPG Pertama Merauke (Kodim 1707/Merauke)` — **7 pairs** launched 13 Jan 2025 (`131 + 523 + 296 + 432 + 284 + 834 + 668 = 3,168` students exact sum). Cross-reference `rri.co.id` 28 Jan 2025 (https://rri.co.id/merauke/makan-bergizi-gratis/1284853/privacy.html) uses alternate spellings `TK Kartika Jaya`, `SD YPPK Don Boscho Budhi Mulia`, and `Pondok Pesantren Al Munawwaroh`; `rri.co.id` 10 Feb 2025 notes a second early kitchen at Wanam run directly by BIN (https://rri.co.id/merauke/regional/1314373/sppg-kodim-merauke-peroleh-predikat-terbaik-se-indonesia).
  - `SPPG Putri Papua Selatan (Yayasan SPPG Putri Papua)` — **8 pairs** launched 4 Aug 2025 at `SD Inpres Gudang Arang` (`3,963` target incl. 3B group; school sum `246 + 512 + 597 + 284 + 531 + 455 + 217 + 1,086 = 3,928`; `SD Inpres Gudang Arang` is written `SD Gudang Arang` in the student-count sentence). Note: `pasificpos.com` 17 Dec 2026 reports `SPPG Merauke Seringgu Jaya 1` under the same `Yayasan Putri Papua Selatan` (Maria Dolorosa Liu) serving `SD Inpres Gudang Arang` (`275` students, since Jul 2026) — treated as a foundation/name cross-reference rather than double-counted as an extra kitchen (https://www.pasificpos.com/sppg-merauke-seringgu-jaya-kunjungan-kasih-natal-ke-sd-inpres-gudang-arang/).
  - `SPPG Merauke Seringgu Jaya 2` — **7 named pairs** of 8 reported (1 unnamed TK; operating since 28 Oct 2025; `>3,000` portions/day: https://rri.co.id/merauke/asta-cita/2990836/sppg-seringgu-jaya-2-produksi-ribuan-porsi-mbg; attendance impact at `SD Xaverius` and `SMP Gudang Arang`: https://rri.co.id/merauke/asta-cita/2990886/mbg-dorong-kehadiran-siswa-di-sekolah).
- **Kabupaten Asmat (19 pairs, 3 kitchens; text below is from the first pass):**
  - `SPPG Ambas Cem (Jl. Mimika, Distrik Agats)` — **6 pairs** launched 17 Nov 2025 (`363 + 243 + 170 + 213 + 55 + 52 = 1,096` exact sum; Kepala SPPG Halima Sadat, S.Tr.Gz.).
  - `SPPG Tame Ayetu (Distrik Agats)` — **6 named pairs** (`1,466` portions/day, operating since 24 Feb 2026; prose states *"tujuh sekolah"* while listing 6 explicitly — only the 6 named schools are tabulated).
  - Additional HTTP 200 operational evidence (5 Mar 2026): DPRK Asmat reported 4 kitchens (3 in Agats: `SPPG Ambas Cem`, `SPPG Pasar Dolog`, `SPPG Tame Ayetu`; 1 in Distrik Atsy) and ~99 proposed 3T kitchens approved by BGN (https://suarabentara.com/2026/03/05/dprk-asmat-kawal-program-mbg-99-dapur-baru-disiapkan-dorong-ekonomi-lokal/).
- **Kabupaten Boven Digoel (4 pairs, 1 kitchen):**
  - `SPPG Distrik Mandobo (Tanah Merah)` — **4 pairs** (`SMP Negeri 1 Tanah Merah`, `PAUD IT`, `SD IT`, `SD Inpres Tanah Merah`; Kepala SPPG Andi Alfian Rifaldi, 18 Sep 2025).
  - Additional HTTP 200 operational evidence: official Pemkab launch 3 Nov 2025 (https://www.bovendigoelkab.go.id/berita/boven-digoel-resmi-luncurkan-program-makanan-bergizi-gratis-untuk-anak-sekolah); `~12,000` students still served by 1 SPPG as of 21 Jan 2026 (https://rri.co.id/bovendigoel/daerah-3t/2121578/jumlah-siswa-boven-digoel-meningkat-perlu-penambahan-sppg).
- **Kabupaten Mappi (1 pair, 1 kitchen):**
  - `SPPG Yayasan Lagenggo Multi Dimensi (Distrik Obaa, Kepi)` — **1 pair** (`SMK Negeri 1 Obaa`, `860` initial beneficiaries, launched 15 Apr 2026). Pre-launch article (25 Feb 2026) notes a target of 6 schools without naming the other 5 (https://papuaselatanpos.com/2026/02/25/yayasan-lagenggo-multi-dimensi-akan-segera-jalankan-mbg-di-kepi/).
- **Excluded / directory-only sites:** `https://sppgpapuaselatan.com/` (unofficial directory of 20 kitchens managed by `SPPG Asmat Agats Bis Agats`; displays `–` for all school/posyandu lists); `kompastv.com` URLs returned HTTP 403.
- **Other notes:** `lat`/`lng` are not geocoded.

## Second pass (27 Dec 2026)

- **Added:** 15 pairs, from about 51 extended searches. Standard searches in the first round found almost nothing new.
- **Merauke (+8):** SPPG Rimba Jaya 3 (6 schools; suspended from 1 Apr 2026), SPPG Merauke Mandala 3 (1) and SPPG Samkai (1, ‡, known only from an aggregator copy of the article).
- **Asmat (+7):** SPPG Pasar Dolog Agats.
- **Left out:** the 11 schools of SPPG Kelapa Lima Polres Merauke (the July 2026 opening report uses the future tense, and no later page confirms deliveries), SD Yapis 2 (probably the `SD Yapis` already listed) and SPPG Seringgu Jaya 1 (already explained above).
- **Same kitchen:** the 9 Apr 2026 report calls the Kodim 1707 kitchen "SPPG Merauke Mandala 1", with the same seven schools as rows 1–7.
- **Why still below 100:** SPPG Samkai (16 schools) and Mandala 3 (7) have only one named school each. Boven Digoel and Mappi gave nothing new.

## Summary by regency / city

| Regency / City | Pairs | Kitchens |
|---|---:|---:|
| Kabupaten Merauke | 30 | 6 |
| Kabupaten Asmat | 19 | 3 |
| Kabupaten Boven Digoel | 4 | 1 |
| Kabupaten Mappi | 1 | 1 |
| **Total** | **54** | **11** |

## Pairs

| # | Regency / City | SPPG Name | School Served | Notes (portions / date / incident) | Source URL |
|---:|---|---|---|---|---|
| 1 | Kabupaten Merauke | SPPG Pertama Merauke (Kodim 1707/Merauke) | TK Kartika Kodim | 131 students; launched 13 Jan 2025 (RRI: TK Kartika Jaya) | https://portal.merauke.go.id/berita/makan-bergizi-gratis-dimulai-di-merauke-ribuan-pelajar-7-sekolah-jadi-targetnya |
| 2 | Kabupaten Merauke | SPPG Pertama Merauke (Kodim 1707/Merauke) | SD YPPK Budi Mulia | 523 students; launched 13 Jan 2025 (RRI: SD YPPK Don Boscho Budhi Mulia) | https://portal.merauke.go.id/berita/makan-bergizi-gratis-dimulai-di-merauke-ribuan-pelajar-7-sekolah-jadi-targetnya |
| 3 | Kabupaten Merauke | SPPG Pertama Merauke (Kodim 1707/Merauke) | SD YPK Ermasu | 296 students; launched 13 Jan 2025 | https://portal.merauke.go.id/berita/makan-bergizi-gratis-dimulai-di-merauke-ribuan-pelajar-7-sekolah-jadi-targetnya |
| 4 | Kabupaten Merauke | SPPG Pertama Merauke (Kodim 1707/Merauke) | SD Inpres Seringgu | 432 students; launched 13 Jan 2025 | https://portal.merauke.go.id/berita/makan-bergizi-gratis-dimulai-di-merauke-ribuan-pelajar-7-sekolah-jadi-targetnya |
| 5 | Kabupaten Merauke | SPPG Pertama Merauke (Kodim 1707/Merauke) | SMP Negeri Buti | 284 students; launched 13 Jan 2025 | https://portal.merauke.go.id/berita/makan-bergizi-gratis-dimulai-di-merauke-ribuan-pelajar-7-sekolah-jadi-targetnya |
| 6 | Kabupaten Merauke | SPPG Pertama Merauke (Kodim 1707/Merauke) | SMK Negeri 1 Merauke | 834 students; launched 13 Jan 2025 | https://portal.merauke.go.id/berita/makan-bergizi-gratis-dimulai-di-merauke-ribuan-pelajar-7-sekolah-jadi-targetnya |
| 7 | Kabupaten Merauke | SPPG Pertama Merauke (Kodim 1707/Merauke) | Ponpes Al Munawaroh | 668 students; launched 13 Jan 2025 (RRI: Pondok Pesantren Al Munawwaroh) | https://portal.merauke.go.id/berita/makan-bergizi-gratis-dimulai-di-merauke-ribuan-pelajar-7-sekolah-jadi-targetnya |
| 8 | Kabupaten Merauke | SPPG Putri Papua Selatan (Yayasan SPPG Putri Papua) | SD Gudang Arang | 246 students; launched 4 Aug 2025 (also written SD Inpres Gudang Arang) | https://suara.merauke.go.id/post/4351/satuan-pelayanan-pemenuhan-gizi-putri-papua-selatan-dilaunching.html |
| 9 | Kabupaten Merauke | SPPG Putri Papua Selatan (Yayasan SPPG Putri Papua) | SD Negeri 1 | 512 students; launched 4 Aug 2025 | https://suara.merauke.go.id/post/4351/satuan-pelayanan-pemenuhan-gizi-putri-papua-selatan-dilaunching.html |
| 10 | Kabupaten Merauke | SPPG Putri Papua Selatan (Yayasan SPPG Putri Papua) | SD Negeri 2 | 597 students; launched 4 Aug 2025 | https://suara.merauke.go.id/post/4351/satuan-pelayanan-pemenuhan-gizi-putri-papua-selatan-dilaunching.html |
| 11 | Kabupaten Merauke | SPPG Putri Papua Selatan (Yayasan SPPG Putri Papua) | SD Biankuk | 284 students; launched 4 Aug 2025 | https://suara.merauke.go.id/post/4351/satuan-pelayanan-pemenuhan-gizi-putri-papua-selatan-dilaunching.html |
| 12 | Kabupaten Merauke | SPPG Putri Papua Selatan (Yayasan SPPG Putri Papua) | SD Yapis 1 | 531 students; launched 4 Aug 2025 | https://suara.merauke.go.id/post/4351/satuan-pelayanan-pemenuhan-gizi-putri-papua-selatan-dilaunching.html |
| 13 | Kabupaten Merauke | SPPG Putri Papua Selatan (Yayasan SPPG Putri Papua) | SD Yapis | 455 students; launched 4 Aug 2025 | https://suara.merauke.go.id/post/4351/satuan-pelayanan-pemenuhan-gizi-putri-papua-selatan-dilaunching.html |
| 14 | Kabupaten Merauke | SPPG Putri Papua Selatan (Yayasan SPPG Putri Papua) | SMP Gudang Arang | 217 students; launched 4 Aug 2025 | https://suara.merauke.go.id/post/4351/satuan-pelayanan-pemenuhan-gizi-putri-papua-selatan-dilaunching.html |
| 15 | Kabupaten Merauke | SPPG Putri Papua Selatan (Yayasan SPPG Putri Papua) | SMA Negeri 2 | 1,086 students; launched 4 Aug 2025 | https://suara.merauke.go.id/post/4351/satuan-pelayanan-pemenuhan-gizi-putri-papua-selatan-dilaunching.html |
| 16 | Kabupaten Merauke | SPPG Merauke Seringgu Jaya 2 | SD Gudang Arang ‡ | 1 of 8 schools (>3,000 portions/day; 18 Dec 2026) | https://rri.co.id/merauke/asta-cita/2990824/sppg-seringgu-jaya-2-layani-delapan-sekolah |
| 17 | Kabupaten Merauke | SPPG Merauke Seringgu Jaya 2 | SD Xaverius | 1 of 8 schools (>3,000 portions/day; 18 Dec 2026) | https://rri.co.id/merauke/asta-cita/2990824/sppg-seringgu-jaya-2-layani-delapan-sekolah |
| 18 | Kabupaten Merauke | SPPG Merauke Seringgu Jaya 2 | SD Negeri Polder | 1 of 8 schools (>3,000 portions/day; 18 Dec 2026) | https://rri.co.id/merauke/asta-cita/2990824/sppg-seringgu-jaya-2-layani-delapan-sekolah |
| 19 | Kabupaten Merauke | SPPG Merauke Seringgu Jaya 2 | SD Yapis ‡ | 1 of 8 schools (>3,000 portions/day; 18 Dec 2026) | https://rri.co.id/merauke/asta-cita/2990824/sppg-seringgu-jaya-2-layani-delapan-sekolah |
| 20 | Kabupaten Merauke | SPPG Merauke Seringgu Jaya 2 | SMP Negeri Gudang Arang ‡ | 1 of 8 schools (>3,000 portions/day; 18 Dec 2026) | https://rri.co.id/merauke/asta-cita/2990824/sppg-seringgu-jaya-2-layani-delapan-sekolah |
| 21 | Kabupaten Merauke | SPPG Merauke Seringgu Jaya 2 | SMP Jhon | 1 of 8 schools (>3,000 portions/day; 18 Dec 2026) | https://rri.co.id/merauke/asta-cita/2990824/sppg-seringgu-jaya-2-layani-delapan-sekolah |
| 22 | Kabupaten Merauke | SPPG Merauke Seringgu Jaya 2 | SMA Jhon | 1 of 8 schools (>3,000 portions/day; 18 Dec 2026) | https://rri.co.id/merauke/asta-cita/2990824/sppg-seringgu-jaya-2-layani-delapan-sekolah |
| 23 | Kabupaten Asmat | SPPG Ambas Cem (Jl. Mimika, Distrik Agats) | SMA YPPGI | 363 portions; launched 17 Nov 2025 | https://rri.co.id/merauke/regional/1978013/pemerintah-kabupaten-asmat-resmikan-sppg-untuk-laksanakan-mbg |
| 24 | Kabupaten Asmat | SPPG Ambas Cem (Jl. Mimika, Distrik Agats) | SMK Seni Kreatif | 243 portions; launched 17 Nov 2025 | https://rri.co.id/merauke/regional/1978013/pemerintah-kabupaten-asmat-resmikan-sppg-untuk-laksanakan-mbg |
| 25 | Kabupaten Asmat | SPPG Ambas Cem (Jl. Mimika, Distrik Agats) | SMP YPPGI | 170 portions; launched 17 Nov 2025 | https://rri.co.id/merauke/regional/1978013/pemerintah-kabupaten-asmat-resmikan-sppg-untuk-laksanakan-mbg |
| 26 | Kabupaten Asmat | SPPG Ambas Cem (Jl. Mimika, Distrik Agats) | SD Mbait 2 | 213 portions; launched 17 Nov 2025 | https://rri.co.id/merauke/regional/1978013/pemerintah-kabupaten-asmat-resmikan-sppg-untuk-laksanakan-mbg |
| 27 | Kabupaten Asmat | SPPG Ambas Cem (Jl. Mimika, Distrik Agats) | TK KB Bintang Laut | 55 portions; launched 17 Nov 2025 | https://rri.co.id/merauke/regional/1978013/pemerintah-kabupaten-asmat-resmikan-sppg-untuk-laksanakan-mbg |
| 28 | Kabupaten Asmat | SPPG Ambas Cem (Jl. Mimika, Distrik Agats) | TK Deces Cuz Bemab | 52 portions; launched 17 Nov 2025 | https://rri.co.id/merauke/regional/1978013/pemerintah-kabupaten-asmat-resmikan-sppg-untuk-laksanakan-mbg |
| 29 | Kabupaten Asmat | SPPG Tame Ayetu (Distrik Agats) | SPS Betlehem | 1 of 6 named schools (1,466 portions/day; 2 Mar 2026) | https://suarabentara.com/2026/03/02/tak-hanya-penuhi-gizi-mbg-di-agats-gerakkan-ekonomi-warga/ |
| 30 | Kabupaten Asmat | SPPG Tame Ayetu (Distrik Agats) | TK Yapis | 1 of 6 named schools (1,466 portions/day; 2 Mar 2026) | https://suarabentara.com/2026/03/02/tak-hanya-penuhi-gizi-mbg-di-agats-gerakkan-ekonomi-warga/ |
| 31 | Kabupaten Asmat | SPPG Tame Ayetu (Distrik Agats) | SMP Yapis | 1 of 6 named schools (1,466 portions/day; 2 Mar 2026) | https://suarabentara.com/2026/03/02/tak-hanya-penuhi-gizi-mbg-di-agats-gerakkan-ekonomi-warga/ |
| 32 | Kabupaten Asmat | SPPG Tame Ayetu (Distrik Agats) | SMPIT Ma’arif | 1 of 6 named schools (1,466 portions/day; 2 Mar 2026) | https://suarabentara.com/2026/03/02/tak-hanya-penuhi-gizi-mbg-di-agats-gerakkan-ekonomi-warga/ |
| 33 | Kabupaten Asmat | SPPG Tame Ayetu (Distrik Agats) | SDIT Ma’arif | 1 of 6 named schools (1,466 portions/day; 2 Mar 2026) | https://suarabentara.com/2026/03/02/tak-hanya-penuhi-gizi-mbg-di-agats-gerakkan-ekonomi-warga/ |
| 34 | Kabupaten Asmat | SPPG Tame Ayetu (Distrik Agats) | SD Negeri Mbait | 1 of 6 named schools (1,466 portions/day; 2 Mar 2026) | https://suarabentara.com/2026/03/02/tak-hanya-penuhi-gizi-mbg-di-agats-gerakkan-ekonomi-warga/ |
| 35 | Kabupaten Boven Digoel | SPPG Distrik Mandobo (Tanah Merah) | SMP Negeri 1 Tanah Merah | 1 of 4 launch schools (18 Sep 2025) | https://papuaselatanpos.com/2025/09/18/mbg-di-boven-digoel-baru-4-sekolah-yang-terlayani/ |
| 36 | Kabupaten Boven Digoel | SPPG Distrik Mandobo (Tanah Merah) | PAUD IT | 1 of 4 launch schools (18 Sep 2025) | https://papuaselatanpos.com/2025/09/18/mbg-di-boven-digoel-baru-4-sekolah-yang-terlayani/ |
| 37 | Kabupaten Boven Digoel | SPPG Distrik Mandobo (Tanah Merah) | SD IT | 1 of 4 launch schools (18 Sep 2025) | https://papuaselatanpos.com/2025/09/18/mbg-di-boven-digoel-baru-4-sekolah-yang-terlayani/ |
| 38 | Kabupaten Boven Digoel | SPPG Distrik Mandobo (Tanah Merah) | Sekolah Dasar Inpres Tanah Merah | 1 of 4 launch schools (18 Sep 2025) | https://papuaselatanpos.com/2025/09/18/mbg-di-boven-digoel-baru-4-sekolah-yang-terlayani/ |
| 39 | Kabupaten Mappi | SPPG Yayasan Lagenggo Multi Dimensi (Distrik Obaa, Kepi) | SMK Negeri 1 Obaa | 860 initial beneficiaries; launched 15 Apr 2026 | https://cendrawasi7.com/perdana-di-mappi-program-makan-bergizi-gratis-disalurkan-ke-siswa-smk-negeri-1-obaa/ |
| 40 | Kabupaten Merauke | SPPG Merauke Mandala 3 | SMP YPK Merauke | 428 students; MBG launch 19 Jan 2026; kitchen says it covers 7 schools in Merauke city but only this one is named on the page; deliveries begun | https://suara.merauke.go.id/post/4682/pantau-mbg-wabup-paskalis-minta-penyedia-utamakan-kesehatan-makanan.html |
| 41 | Kabupaten Asmat | SPPG Pasar Dolog Agats | TK Terpadu Negeri 3 Agats | school named in article; no per-school portions; kitchen operating since 23 Feb 2026; ~1,100 portions week 1, 2,500 daily target | https://suarabentara.com/2026/03/09/sppg-pasar-dolog-agats-layani-7-sekolah-produksi-mbg-bertahap-hingga-2-500-porsi/ |
| 42 | Kabupaten Asmat | SPPG Pasar Dolog Agats | TK Terpadu Negeri 1 Syuru | school named in article; no per-school portions; kitchen operating since 23 Feb 2026; ~1,100 portions week 1, 2,500 daily target | https://suarabentara.com/2026/03/09/sppg-pasar-dolog-agats-layani-7-sekolah-produksi-mbg-bertahap-hingga-2-500-porsi/ |
| 43 | Kabupaten Asmat | SPPG Pasar Dolog Agats | PAUD Anugerah Api Kemuliaan | school named in article; no per-school portions; kitchen operating since 23 Feb 2026; ~1,100 portions week 1, 2,500 daily target | https://suarabentara.com/2026/03/09/sppg-pasar-dolog-agats-layani-7-sekolah-produksi-mbg-bertahap-hingga-2-500-porsi/ |
| 44 | Kabupaten Asmat | SPPG Pasar Dolog Agats | PAUD Al Ma'arif Yasnu | school named in article; no per-school portions; kitchen operating since 23 Feb 2026; ~1,100 portions week 1, 2,500 daily target | https://suarabentara.com/2026/03/09/sppg-pasar-dolog-agats-layani-7-sekolah-produksi-mbg-bertahap-hingga-2-500-porsi/ |
| 45 | Kabupaten Asmat | SPPG Pasar Dolog Agats | TK/PAUD SPS GKI | school named in article; no per-school portions; kitchen operating since 23 Feb 2026; ~1,100 portions week 1, 2,500 daily target | https://suarabentara.com/2026/03/09/sppg-pasar-dolog-agats-layani-7-sekolah-produksi-mbg-bertahap-hingga-2-500-porsi/ |
| 46 | Kabupaten Asmat | SPPG Pasar Dolog Agats | SMA Negeri 1 Agats | school named in article; no per-school portions; kitchen operating since 23 Feb 2026; ~1,100 portions week 1, 2,500 daily target | https://suarabentara.com/2026/03/09/sppg-pasar-dolog-agats-layani-7-sekolah-produksi-mbg-bertahap-hingga-2-500-porsi/ |
| 47 | Kabupaten Asmat | SPPG Pasar Dolog Agats | SMAK Seminari Yohanes Penginjil Asmat | school named in article; no per-school portions; kitchen operating since 23 Feb 2026; ~1,100 portions week 1, 2,500 daily target | https://suarabentara.com/2026/03/09/sppg-pasar-dolog-agats-layani-7-sekolah-produksi-mbg-bertahap-hingga-2-500-porsi/ |
| 48 | Kabupaten Merauke | SPPG Rimba Jaya 3 | TK Nurul Huda | page lists 6 schools under this kitchen; target 2,274 children; suspended from 1 Apr 2026 (IPAL/hygiene); article 9 Apr 2026 | https://papuaselatanpos.com/2026/04/09/dapur-sppg-mbg-pertama-di-papua-selatan-di-suspend-bgn/ |
| 49 | Kabupaten Merauke | SPPG Rimba Jaya 3 | SD Muhammadiyah Mopah | page lists 6 schools under this kitchen; target 2,274 children; suspended from 1 Apr 2026 (IPAL/hygiene); article 9 Apr 2026 | https://papuaselatanpos.com/2026/04/09/dapur-sppg-mbg-pertama-di-papua-selatan-di-suspend-bgn/ |
| 50 | Kabupaten Merauke | SPPG Rimba Jaya 3 | SD YPK 2 | page lists 6 schools under this kitchen; target 2,274 children; suspended from 1 Apr 2026 (IPAL/hygiene); article 9 Apr 2026 | https://papuaselatanpos.com/2026/04/09/dapur-sppg-mbg-pertama-di-papua-selatan-di-suspend-bgn/ |
| 51 | Kabupaten Merauke | SPPG Rimba Jaya 3 | SMP YPK 2 | page lists 6 schools under this kitchen; target 2,274 children; suspended from 1 Apr 2026 (IPAL/hygiene); article 9 Apr 2026 | https://papuaselatanpos.com/2026/04/09/dapur-sppg-mbg-pertama-di-papua-selatan-di-suspend-bgn/ |
| 52 | Kabupaten Merauke | SPPG Rimba Jaya 3 | SMP Muhammadiyah Kartosentanan | page lists 6 schools under this kitchen; target 2,274 children; suspended from 1 Apr 2026 (IPAL/hygiene); article 9 Apr 2026 | https://papuaselatanpos.com/2026/04/09/dapur-sppg-mbg-pertama-di-papua-selatan-di-suspend-bgn/ |
| 53 | Kabupaten Merauke | SPPG Rimba Jaya 3 | SMK Negeri 3 Teknologi dan Rekayasa | page lists 6 schools under this kitchen; target 2,274 children; suspended from 1 Apr 2026 (IPAL/hygiene); article 9 Apr 2026 | https://papuaselatanpos.com/2026/04/09/dapur-sppg-mbg-pertama-di-papua-selatan-di-suspend-bgn/ |
| 54 | Kabupaten Merauke | SPPG Samkai | SD YPPK Santa Theresia Buti | article (headtopics aggregator, 27 Nov 2026) says kitchen covers 16 schools and 2,736 beneficiaries but names only this one school; link implied; original outlet not found; no per-school count (‡) | https://id.headtopics.com/news/program-mbg-jangkau-wilayah-3t-dapur-sppg-samkai-layani-90228253 |
