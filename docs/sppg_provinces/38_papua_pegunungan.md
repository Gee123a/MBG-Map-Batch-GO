# Province #38: Papua Pegunungan — SPPG ↔ named school pairs

- **Unique `(SPPG, school)` pairs:** **34** (target ≥ 100: **not met**; first pass 33, second pass +1 — Papua Pegunungan had only 5 operational SPPG in Dec 2025 and 13 SPPG across 8 regencies by Aug 2026, with most kitchens outside Jayawijaya publishing aggregate beneficiary totals rather than per-school rosters)
- **Regencies / cities covered:** **2 / 8** with verified named `(SPPG, school)` pairs (**8 / 8** accounted for with live HTTP 200 operational evidence)
- **Kitchens:** **5** named kitchen entries (note possible later consolidation/renaming between Jun 2025, Aug 2025, and Aug 2026 reports — flagged with `‡` below)
- **Verification:** Rows 1–33 (first pass): every cited URL returned HTTP 200 and was read directly in Python (no `wpr.py` / `probe.py`, no snippet-only rows, no guessed kitchen-to-school attribution).
- **Second pass (27 Dec 2026):** row 34. Pages were opened with a page-reading tool that summarises them, by Haiku subagents; no `wpr.py` / `probe.py`. An exact-text check of these rows is still to be done.

## Caveats

- **(†) 0 rows:** none. Every first-pass row was verified directly against live HTTP 200 page text.
- **(‡) 8 rows:** 7 from the first pass and 1 from the second pass. In the second pass, ‡ means the source implies the link or it needs two sources. First pass:
  - `Dapur Pertama Jayawijaya (SPPG-BGN Papua Pegunungan)` rows 3 (`TK Kartika Kodim`), 10 (`SMP PGRI Wamena`), and 11 (`SMA PGRI`) on 3 Aug 2025 overlap with `SPPG Yayasan Kitong Bisa` rows 27 (`SMP PGRI Wamena`), 28 (`SMA PGRI Wamena`), and 32 (`TK Kartika Kodim 1702`) on 11 Jun 2025. Both are retained as distinct `(SPPG, school)` rows because the 3 Aug 2025 report labels the kitchen generically as *"dapur pertama"* without naming the foundation, so it cannot be merged with certainty into `Yayasan Kitong Bisa`.
  - `SPPG Bhayangkara (Wamena)` row 33 (`SD Inpres Kulitarek Wamena`, 2 Aug 2026 photo caption) overlaps by school name with `Dapur Pertama` row 7 (`SD Kulitarek`, 3 Aug 2025). Retained as a distinct kitchen row because the 2026 caption explicitly names `SPPG Bhayangkara` while the 2025 report does not.
- **(§) 0 rows:** none.
- **Provincial overview (Dec 2025 – Dec 2026):**
  - On 16 Dec 2025, Kepala BGN Dadan Hindayana reported **5 operational SPPG** in Papua Pegunungan (out of 179 across Tanah Papua, with a national target of 2,500 SPPG by 17 Aug 2026: https://papuatengah.antaranews.com/berita/76519/prabowo-2500-sppg-beroperasi-di-seluruh-papua-pada-2026).
  - On 1 Feb 2026, BGN Papua Pegunungan reported **5 optimal kitchens** (`4` Jayawijaya, `1` Yahukimo; `~3,500` portions/kitchen, `~14,000` beneficiaries in Jayawijaya; https://papua.antaranews.com/berita/759102/sppg-sebut-lima-dapur-mbg-beroperasi-optimal-di-papua-pegunungan and https://mediademokrasi.id/news/9898_BGN_Sebut_Empat_Dapur_Telah_Beroperasi_di_Jayawijaya_Papua_Pegunungan.html).
  - On 2 Aug 2026, ANTARA reported **13 SPPG** in Papua Pegunungan (`5` in Jayawijaya, `8` across the other 7 regencies; `3,500–7,000` portions/beneficiaries per SPPG: https://www.antaranews.com/berita/5676693/mbg-harapan-baru-di-belantara-papua-pegunungan?page=all).
  - On 3 Dec 2026, Koordinator BGN Regional Papua Pegunungan Wahyu Adi Pratama confirmed that of the 3 regencies with operating SPPG (`Jayawijaya`, `Yahukimo`, `Lanny Jaya`), **only Lanny Jaya (6 SPPG)** remained active; the **5 SPPG in Jayawijaya** (`235` volunteers) and SPPG in Yahukimo had paused due to security threats and delayed central operational funding (https://papua.antaranews.com/berita/772143/bgn-pastikan-enam-sppg-beroperasi-di-lanny-jaya).
- **Kabupaten Jayawijaya (33 pairs, 4 kitchen entries):**
  - `Dapur Pertama Jayawijaya (SPPG-BGN Papua Pegunungan)` — **12 pairs** (3 Aug 2025; exact sum `38+80+25+45+50+180+182+490+700+75+220+201 = 2,286` students; 8 schools at 08.00 WIT + 4 schools at 10.00 WIT).
  - `Dapur Kedua Jayawijaya (Yayasan Yapis)` — **9 active pairs** (combined from 11 Jun 2025 and 3 Aug 2025; exact Aug 2025 sum `55+170+450+350+200+1,100+540+150+980 = 3,995` students; `SD Athahiriyah Yapis Wamena` appears with a spacing typo *"SD Athahiriya h Yapis Wamena"* in the Aug 2025 article). Three additional entries listed in the 3 Aug 2025 roster are **excluded from the table** because they were not actively served: `PAUD/TK Mitra Misi Baptis (menolak)`, `SMKS Yapis Sidratul Munathaha Bisnis Manajemen Wamena (0)`, and `SMKS Yapis Ar Djumati Bakti Kesehatan Wamena (0)`.
  - `SPPG Yayasan Kitong Bisa (Jayawijaya)` — **11 pairs** (11 Jun 2025; `SD YPPGI Anigou` has no portion count stated in the source; the 11 Jun 2025 article also lists the 7 `Yayasan Yapis` schools, which are consolidated into `Dapur Kedua Jayawijaya (Yayasan Yapis)` above to avoid double-counting).
  - `SPPG Bhayangkara (Wamena)` — **1 pair** (`SD Inpres Kulitarek Wamena`, 2 Aug 2026 ANTARA photo caption).
- **Operational HTTP 200 evidence only — 7 remaining regencies (first pass; Lanny Jaya gained 1 pair in the second pass):**
  - **Kabupaten Lanny Jaya:** **6 active SPPG** confirmed as of 3 Dec 2026 (https://papua.antaranews.com/berita/772143/bgn-pastikan-enam-sppg-beroperasi-di-lanny-jaya); `SPPG Tiom` (Kepala SPPG Nerry Salawala, S.P.) served **2,461 beneficiaries** as of 24 Nov 2026 (https://www.ceposonline.com/lanny-jaya/2611250049/tinjau-sppg-tiom-wabup-dorong-pasokan-pangan-dari-kebun-warga; https://papua.antaranews.com/berita/771943/wabup-lanny-jaya-pastikan-program-mbg-berjalan-baik-di-tiom). No per-school roster published.
  - **Kabupaten Yahukimo:** 1 early SPPG operated since early 2025 (`Yayasan Baliem Bakti Papua`, paused by Dec 2026 per `772143`). On 21 Apr 2026 VP Gibran Rakabuming Raka visited MBG at `Sekolah Dasar Kristen Dekai` (`Yayasan Fasilitator Pelayanan Pengharapan`; https://beraupost.jawapos.com/kaltara/2604230022/wapres-tinjau-program-mbg-dan-ckg-di-yahukimo), without naming the supplying SPPG — not tabulated to avoid guessed attribution.
  - **Kabupaten Nduga:** Kemhan and `Satgas Yonif 733/Masariku` operated a military-facility field-kitchen SPPG in `Pos Batas Batu` and `Kenyam` (28 Oct 2025), alongside health services (*Yankes*) near `SD Rimba Mumuhu` (https://www.kemhan.go.id/2025/10/29/program-makan-bergizi-gratis-kemhan-bersama-satgas-yonif-733-masariku-hadir-di-pedalaman-papua-pegunungan.html) — not tabulated as a permanent BGN SPPG pair.
  - **Kabupaten Mamberamo Tengah:** Pemkab formed *Satgas Percepatan MBG* on 19 Dec 2025 with `Kodim 1702/Jayawijaya` (https://papua.antaranews.com/berita/757441/pemkab-mamberamo-tengah-bentuk-satgas-mbg-dukung-program-prioritas-nasional).
  - **Kabupaten Tolikara:** MBG entered 2025 RPJMD/RKPD planning; Bupati Willem Wandik cited severe geography, limited infrastructure, and `37%` stunting (27 Jul 2025: https://papua.antaranews.com/berita/748121/pemkab-tolikara-sebut-program-mbg-perkuat-ketahanan-gizi-anak-bangsa).
  - **Kabupaten Pegunungan Bintang:** Bupati Spei Yan Bidana confirmed MBG had not yet launched due to air-only transport and missing local budget channel (20 Feb 2025: https://www.jpnn.com/news/program-mbg-belum-dijalankan-di-pegunungan-bintang-papua-ini-kendalanya).
  - **Kabupaten Yalimo:** Named among the 8 regencies in Papua Pegunungan's provincial MBG rollout (`antaranews.com`, 2 Aug 2026: https://www.antaranews.com/berita/5676693/mbg-harapan-baru-di-belantara-papua-pegunungan?page=all); no published SPPG–school roster found.
- **Excluded / directory-only sites:** `https://sppgpapuapegunungan.com/` (unofficial directory listing 14 kitchens in Jayawijaya, Lanny Jaya, and Yahukimo with `–` placeholders and no per-school rosters).
- **Other notes:** `lat`/`lng` are not geocoded.

## Second pass (27 Dec 2026)

- **Added:** 1 pairs, from 46 extended searches. Standard searches in the first round found almost nothing new.
- **Lanny Jaya (+1, ‡):** SMA YPPGI Tiom. The kitchen programme was launched at the school; the page does not confirm daily deliveries.
- **Why still below 100:** school lists for Tiom and Prime appear in search text, but the pages behind them returned 404 or 525, so they are left out. No page names both a kitchen and a school in Yahukimo, Nduga, Mamberamo Tengah, Tolikara, Pegunungan Bintang or Yalimo.

## Summary by regency / city

| Regency / City | Pairs | Kitchens |
|---|---:|---:|
| Kabupaten Jayawijaya | 33 | 4 |
| Kabupaten Lanny Jaya | 1 | 1 |
| Kabupaten Yahukimo | 0 | 0 |
| Kabupaten Nduga | 0 | 0 |
| Kabupaten Mamberamo Tengah | 0 | 0 |
| Kabupaten Tolikara | 0 | 0 |
| Kabupaten Pegunungan Bintang | 0 | 0 |
| Kabupaten Yalimo | 0 | 0 |
| **Total** | **34** | **5** |

## Pairs

| # | Regency / City | SPPG Name | School Served | Notes (portions / date / incident) | Source URL |
|---:|---|---|---|---|---|
| 1 | Kabupaten Jayawijaya | Dapur Pertama Jayawijaya (SPPG-BGN Papua Pegunungan) | TK Filadelfia | 38 students; 08.00 WIT drop (3 Aug 2025) | https://papua.antaranews.com/berita/748641/bgn-dorong-dua-dapur-tangani-mbg-22-sekolah-di-jayawijaya |
| 2 | Kabupaten Jayawijaya | Dapur Pertama Jayawijaya (SPPG-BGN Papua Pegunungan) | TK Ceria Terpadu | 80 students; 08.00 WIT drop (3 Aug 2025) | https://papua.antaranews.com/berita/748641/bgn-dorong-dua-dapur-tangani-mbg-22-sekolah-di-jayawijaya |
| 3 | Kabupaten Jayawijaya | Dapur Pertama Jayawijaya (SPPG-BGN Papua Pegunungan) | TK Kartika Kodim ‡ | 25 students; 08.00 WIT drop (3 Aug 2025; overlaps Kitong Bisa row 32) | https://papua.antaranews.com/berita/748641/bgn-dorong-dua-dapur-tangani-mbg-22-sekolah-di-jayawijaya |
| 4 | Kabupaten Jayawijaya | Dapur Pertama Jayawijaya (SPPG-BGN Papua Pegunungan) | TK Kemala Bhayangkari | 45 students; 08.00 WIT drop (3 Aug 2025) | https://papua.antaranews.com/berita/748641/bgn-dorong-dua-dapur-tangani-mbg-22-sekolah-di-jayawijaya |
| 5 | Kabupaten Jayawijaya | Dapur Pertama Jayawijaya (SPPG-BGN Papua Pegunungan) | TK Betlehem | 50 students; 08.00 WIT drop (3 Aug 2025) | https://papua.antaranews.com/berita/748641/bgn-dorong-dua-dapur-tangani-mbg-22-sekolah-di-jayawijaya |
| 6 | Kabupaten Jayawijaya | Dapur Pertama Jayawijaya (SPPG-BGN Papua Pegunungan) | SD Effata | 180 students; 08.00 WIT drop (3 Aug 2025) | https://papua.antaranews.com/berita/748641/bgn-dorong-dua-dapur-tangani-mbg-22-sekolah-di-jayawijaya |
| 7 | Kabupaten Jayawijaya | Dapur Pertama Jayawijaya (SPPG-BGN Papua Pegunungan) | SD Kulitarek | 182 students; 08.00 WIT drop (3 Aug 2025) | https://papua.antaranews.com/berita/748641/bgn-dorong-dua-dapur-tangani-mbg-22-sekolah-di-jayawijaya |
| 8 | Kabupaten Jayawijaya | Dapur Pertama Jayawijaya (SPPG-BGN Papua Pegunungan) | SD Negeri 1 | 490 students; 08.00 WIT drop (3 Aug 2025) | https://papua.antaranews.com/berita/748641/bgn-dorong-dua-dapur-tangani-mbg-22-sekolah-di-jayawijaya |
| 9 | Kabupaten Jayawijaya | Dapur Pertama Jayawijaya (SPPG-BGN Papua Pegunungan) | SMP Negeri 2 | 700 students; 10.00 WIT drop (3 Aug 2025) | https://papua.antaranews.com/berita/748641/bgn-dorong-dua-dapur-tangani-mbg-22-sekolah-di-jayawijaya |
| 10 | Kabupaten Jayawijaya | Dapur Pertama Jayawijaya (SPPG-BGN Papua Pegunungan) | SMP PGRI Wamena ‡ | 75 students; 10.00 WIT drop (3 Aug 2025; overlaps Kitong Bisa row 28) | https://papua.antaranews.com/berita/748641/bgn-dorong-dua-dapur-tangani-mbg-22-sekolah-di-jayawijaya |
| 11 | Kabupaten Jayawijaya | Dapur Pertama Jayawijaya (SPPG-BGN Papua Pegunungan) | SMA PGRI ‡ | 220 students; 10.00 WIT drop (3 Aug 2025; overlaps Kitong Bisa row 27) | https://papua.antaranews.com/berita/748641/bgn-dorong-dua-dapur-tangani-mbg-22-sekolah-di-jayawijaya |
| 12 | Kabupaten Jayawijaya | Dapur Pertama Jayawijaya (SPPG-BGN Papua Pegunungan) | SMA Unggulan Lapago | 201 students; 10.00 WIT drop (3 Aug 2025) | https://papua.antaranews.com/berita/748641/bgn-dorong-dua-dapur-tangani-mbg-22-sekolah-di-jayawijaya |
| 13 | Kabupaten Jayawijaya | Dapur Kedua Jayawijaya (Yayasan Yapis) | TK AR-Rahman | 55 students (3 Aug 2025); 50 portions (11 Jun 2025) | https://papua.antaranews.com/berita/748641/bgn-dorong-dua-dapur-tangani-mbg-22-sekolah-di-jayawijaya |
| 14 | Kabupaten Jayawijaya | Dapur Kedua Jayawijaya (Yayasan Yapis) | MI Ar Rahman | 170 students (3 Aug 2025); 185 portions (11 Jun 2025) | https://papua.antaranews.com/berita/748641/bgn-dorong-dua-dapur-tangani-mbg-22-sekolah-di-jayawijaya |
| 15 | Kabupaten Jayawijaya | Dapur Kedua Jayawijaya (Yayasan Yapis) | SMP YPK Betlehem Wamena | 450 students (3 Aug 2025) | https://papua.antaranews.com/berita/748641/bgn-dorong-dua-dapur-tangani-mbg-22-sekolah-di-jayawijaya |
| 16 | Kabupaten Jayawijaya | Dapur Kedua Jayawijaya (Yayasan Yapis) | SMP Nurul Haq Yapis Wamena | 350 students (3 Aug 2025); 200 portions (11 Jun 2025) | https://papua.antaranews.com/berita/748641/bgn-dorong-dua-dapur-tangani-mbg-22-sekolah-di-jayawijaya |
| 17 | Kabupaten Jayawijaya | Dapur Kedua Jayawijaya (Yayasan Yapis) | SMAS YPK Betlehem | 200 students (3 Aug 2025); 140 portions (11 Jun 2025) | https://papua.antaranews.com/berita/748641/bgn-dorong-dua-dapur-tangani-mbg-22-sekolah-di-jayawijaya |
| 18 | Kabupaten Jayawijaya | Dapur Kedua Jayawijaya (Yayasan Yapis) | SMAN 1 Wamena | 1,100 students (3 Aug 2025); 769 portions (11 Jun 2025) | https://papua.antaranews.com/berita/748641/bgn-dorong-dua-dapur-tangani-mbg-22-sekolah-di-jayawijaya |
| 19 | Kabupaten Jayawijaya | Dapur Kedua Jayawijaya (Yayasan Yapis) | SD Athahiriyah Yapis Wamena | 540 students (3 Aug 2025); 520 portions (11 Jun 2025) | https://papuatengah.antaranews.com/berita/66569/dua-dapur-mbg-layani-4716-pelajar-di-jayawijaya |
| 20 | Kabupaten Jayawijaya | Dapur Kedua Jayawijaya (Yayasan Yapis) | SD Tri Esa Unggul | 150 students (3 Aug 2025); 260 portions (11 Jun 2025) | https://papua.antaranews.com/berita/748641/bgn-dorong-dua-dapur-tangani-mbg-22-sekolah-di-jayawijaya |
| 21 | Kabupaten Jayawijaya | Dapur Kedua Jayawijaya (Yayasan Yapis) | SMPN 1 Wamena | 980 students (3 Aug 2025) | https://papua.antaranews.com/berita/748641/bgn-dorong-dua-dapur-tangani-mbg-22-sekolah-di-jayawijaya |
| 22 | Kabupaten Jayawijaya | SPPG Yayasan Kitong Bisa (Jayawijaya) | TK YPPGI Anigou | 27 portions (11 Jun 2025) | https://papuatengah.antaranews.com/berita/66569/dua-dapur-mbg-layani-4716-pelajar-di-jayawijaya |
| 23 | Kabupaten Jayawijaya | SPPG Yayasan Kitong Bisa (Jayawijaya) | SD YPPGI Anigou | portions not specified (11 Jun 2025) | https://papuatengah.antaranews.com/berita/66569/dua-dapur-mbg-layani-4716-pelajar-di-jayawijaya |
| 24 | Kabupaten Jayawijaya | SPPG Yayasan Kitong Bisa (Jayawijaya) | SMP YPPGI Anigou | 332 portions (11 Jun 2025) | https://papuatengah.antaranews.com/berita/66569/dua-dapur-mbg-layani-4716-pelajar-di-jayawijaya |
| 25 | Kabupaten Jayawijaya | SPPG Yayasan Kitong Bisa (Jayawijaya) | SMA YPPGI Anigou | 495 portions (11 Jun 2025) | https://papuatengah.antaranews.com/berita/66569/dua-dapur-mbg-layani-4716-pelajar-di-jayawijaya |
| 26 | Kabupaten Jayawijaya | SPPG Yayasan Kitong Bisa (Jayawijaya) | SMK YPPGI Anigou | 90 portions (11 Jun 2025) | https://papuatengah.antaranews.com/berita/66569/dua-dapur-mbg-layani-4716-pelajar-di-jayawijaya |
| 27 | Kabupaten Jayawijaya | SPPG Yayasan Kitong Bisa (Jayawijaya) | SMA PGRI Wamena ‡ | 434 portions (11 Jun 2025; overlaps Dapur Pertama row 11) | https://papuatengah.antaranews.com/berita/66569/dua-dapur-mbg-layani-4716-pelajar-di-jayawijaya |
| 28 | Kabupaten Jayawijaya | SPPG Yayasan Kitong Bisa (Jayawijaya) | SMP PGRI Wamena ‡ | 208 portions (11 Jun 2025; overlaps Dapur Pertama row 10) | https://papuatengah.antaranews.com/berita/66569/dua-dapur-mbg-layani-4716-pelajar-di-jayawijaya |
| 29 | Kabupaten Jayawijaya | SPPG Yayasan Kitong Bisa (Jayawijaya) | SD YPPK Honelama | 498 portions (11 Jun 2025) | https://papuatengah.antaranews.com/berita/66569/dua-dapur-mbg-layani-4716-pelajar-di-jayawijaya |
| 30 | Kabupaten Jayawijaya | SPPG Yayasan Kitong Bisa (Jayawijaya) | SD YPK Betlehem | 648 portions (11 Jun 2025) | https://papuatengah.antaranews.com/berita/66569/dua-dapur-mbg-layani-4716-pelajar-di-jayawijaya |
| 31 | Kabupaten Jayawijaya | SPPG Yayasan Kitong Bisa (Jayawijaya) | SMP Yapesmi Wamena | 78 portions (11 Jun 2025) | https://papuatengah.antaranews.com/berita/66569/dua-dapur-mbg-layani-4716-pelajar-di-jayawijaya |
| 32 | Kabupaten Jayawijaya | SPPG Yayasan Kitong Bisa (Jayawijaya) | TK Kartika Kodim 1702 ‡ | 26 portions (11 Jun 2025; overlaps Dapur Pertama row 3) | https://papuatengah.antaranews.com/berita/66569/dua-dapur-mbg-layani-4716-pelajar-di-jayawijaya |
| 33 | Kabupaten Jayawijaya | SPPG Bhayangkara (Wamena) | SD Inpres Kulitarek Wamena ‡ | ANTARA photo caption (2 Aug 2026; overlaps Dapur Pertama row 7) | https://www.antaranews.com/berita/5676693/mbg-harapan-baru-di-belantara-papua-pegunungan?page=all |
| 34 | Kabupaten Lanny Jaya | Dapur Sehat Anak Negeri Satuan Pelayanan Pemenuhan Gizi Yayasan Garuda Bagimu Negeri (Tiom) | SMA YPPGI Tiom | Launch of MBG kitchen at this school, 12 Mar 2026; no portion count; implied link (launch event at school, not stated as ongoing supply); kitchen name truncated on source (‡) | https://potretpapua.com/dapur-mbg-lanny-jaya-sinergi-pangan-lokal-dan-mama-mama-untuk-generasi-sehat-dan-cerdas/ |
