# Province #34: Papua Barat — SPPG ↔ named school pairs

- **Unique `(SPPG, school)` pairs:** **37** (target ≥ 100: **not met** — most Papua Barat reporting publishes aggregate provincial/regency totals, kitchen counts without per-school rosters, or launch articles without explicit single-kitchen attribution)
- **Regencies / cities covered:** **3 / 7** with verified named `(SPPG, school)` pairs (**7 / 7** accounted for with live HTTP 200 operational evidence below)
- **Kitchens:** **4**
- **Verification:** Every cited URL returned HTTP 200 and was read directly in Python (no `wpr.py` / `probe.py`, no snippet-only rows, no guessed kitchen-to-school attribution).

## Caveats

- **(†) 0 rows:** none. Every row was verified directly against live HTTP 200 page text.
- **(‡) 20 rows:** Kabupaten Kaimana rows 1–20 (`SPPG 1 / Dapur 1 Kota Kaimana (Kodim 1804/Kaimana)`) — `rri.co.id` (17 Feb 2025) prints the full 20-school phase-1 roster summing to `3,217` students overseen by Dandim 1804/Kaimana; `kabartriton.com` (27 May 2025) confirms those 20 schools belong to **Dapur 1 / SPPG 1** (reporting `3,216` students, 1 student difference vs RRI's itemized `3,217`).
- **(§) 0 rows:** none.
- **Note on province split:** Papua Barat comprises **7 regencies** (Manokwari, Manokwari Selatan, Pegunungan Arfak, Teluk Bintuni, Teluk Wondama, Fakfak, Kaimana). Kota Sorong, Kab. Sorong, Raja Ampat, Sorong Selatan, Tambrauw, and Maybrat belong to **Papua Barat Daya (#35)** and are excluded here.
- **Provincial 3T overview (Jul–Oct 2026):** BGN activated **16 SPPG 3T kitchens** across 6 regencies — Fakfak **5**, Manokwari Selatan **4**, Manokwari **2**, Teluk Wondama **2**, Kaimana **2**, Pegunungan Arfak **1** — serving `7,177` beneficiaries in Jul 2026 (`5,844` cited at the Oct 2026 virtual activation), alongside `111,954` non-3T beneficiaries as of Jun 2026 (https://papuatengah.antaranews.com/berita/85289/16-sppg-3t-jangkau-7177-penerima-mbg-di-papua-barat; https://papuatengah.antaranews.com/berita/89907/bgn-aktifkan-16-dapur-sppg-3t-di-provinsi-papua-barat).
- **Kabupaten Kaimana (26 pairs, 2 kitchens):**
  - `SPPG 1 / Dapur 1 Kota Kaimana (Kodim 1804/Kaimana)`: 20 named phase-1 schools from `rri.co.id` (17 Feb 2025), student counts summing to `3,217` (cross-referenced with `kabartriton.com` 27 May 2025: 3 kitchens total serving `9,443` students — Dapur 1: 20 schools / `3,216`, SPPG 2: 9 schools / `3,123`, SPPG 3: 13 schools / `3,104`).
  - `SPPG Dapur 3 Air Tiba` (Kepala SPPG Mohamad Akmal Rahman): serves 13 schools; `rri.co.id` explicitly names **6** (`PAUD Anggrek`, `TK Tarsisius`, `TK Pertiwi`, `SD Negeri 3`, `SMP Yapis`, `SMA YPPK`).
  - Additional HTTP 200 operational evidence: `rri.co.id/kaimana/makan-bergizi-gratis/1329640/program-mbg-sma-negeri-2-kaimana-berjalan-lancar` (703 students, 17 Feb 2025) and `rri.co.id/kaimana/makan-bergizi-gratis/1335439/siswa-sd-negeri-krooy-kaimana-program-mbg-bantu-gizi-anak`.
- **Kabupaten Manokwari (10 pairs, 1 kitchen):**
  - `SPPG Makodim 1801/Manokwari` (Kepala SPPG Widayanti Sukan): 10 named schools (`papuatengah.antaranews.com` 20 Jan 2025 + `klikpapua.com` 20 Jan 2025). Itemized boxes sum to `3,153` (`32+11+523+78+189+156+172+437+65+1490`), matching Antara's `3,153` (KlikPapua prose says `3,152`). Minor spelling variants preserved from Antara (`SD YPGGI` vs `SD YPPGI`, `SD YPK 04` vs `SD 04`, `SD YPK 14` vs `SD 14`, `SMPN 3 Kwawi` vs `SMP N 3` / `SMP Negeri 3 Manokwari`).
  - Additional HTTP 200 operational evidence (no individual schools named): `SPPG Polda Papua Barat` (SPN Polda, Sowi Gunung; 16 schools, `2,387` students: https://papuatengah.antaranews.com/berita/74537/sppg-polda-papua-barat-jamin-mutu-setiap-porsi-mbg-untuk-2387-pelajar; https://manokwari.pom.go.id/berita/perkuat-layanan-gizi-kepala-bpom-manokwari-hadiri-launching-sppg-spn-polda-papua-barat); `SPPG Pami` (Distrik Manokwari Utara, 706 beneficiaries) & `SPPG Mansinam` (Distrik Manokwari Timur) (https://suryaarfak.com/dua-sppg-3t-di-manokwari-diaktivasi-perluas-layanan-mbg-ke-wilayah-utara-dan-timur/); 20 kitchens / ~`42,000` children (5 with SLHS, Nov 2025: https://taburapos.co/2025/11/12/bgn-lima-sppg-di-manokwari-telah-miliki-sertifikat-higienis/); `SD Negeri 05 Sanggeng` (~600 students, 7 Dec 2026, kitchen unnamed: https://rri.co.id/manokwari/regional/2961077/guru-awasi-kelayakan-mbg-siswa-rasakan-manfaat-program); Ombudsman monitoring (21 Feb 2025: https://ombudsman.go.id/perwakilan/news/r/pwk--ombudsman-papua-barat-kawal-program-makan-bergizi-gratis-mbg-di-manokwari).
- **Kabupaten Fakfak (1 pair, 1 kitchen):**
  - `SPPG Yayasan Lentera Henggi Fakfak / CV. Kencana Tata Boga` → `SD Inpres Kampung Tanama` (`135` students, Distrik Pariwari, 30 Apr 2025).
  - Additional HTTP 200 operational evidence (kitchen unnamed): `SD Inpres Nemewikarya` (`170` students, Distrik Fakfak Tengah, 23 Nov 2026: https://rri.co.id/fak-fak/asta-cita/2917847/penyaluran-mbg-di-sd-inpres-nemewikarya-berjalan-aman-terkendali); `SMA Negeri 1 Fakfak` (`1,121` students, launched 12 Jan 2026: https://rri.co.id/fak-fak/makan-bergizi-gratis/2103839/program-mbg-mulai-dinikmati-siswa-sma-negeri-1-fakfak).
- **Additional regencies with HTTP 200 operational evidence only (0 named pairs — excluded from pairs table):**
  - **Kabupaten Teluk Bintuni:** Launch articles name schools without naming the supplying SPPG — `TK Bustanul Athfal II`, `TK YPK Lahairoi Steirira Bina Desa`, `SD & SMP Negeri Terpadu`, `SMP & SMA YPK Bintuni` (`1,237` students, 21 Aug 2025: https://linkpapua.id/1-237-siswa-di-teluk-bintuni-mulai-nikmati-makan-bergizi-gratis/); `SD Inpres V Manimeri` (Kampung Argosigemerai SP 5), `TK Hokut`, `SMP Muhammadiyah` (19 Mar 2025: https://linkpapua.id/pemkab-teluk-bintuni-luncurkan-program-makan-bergizi-gratis-prioritaskan-bahan-lokal/).
  - **Kabupaten Teluk Wondama:** `2,700` students in Distrik Rasiei & Wondiboi incl. `SMAN 03 Kaibi` (21–22 Aug 2025, kitchen attribution unclear at launch: https://papuatengah.antaranews.com/berita/70365/2700-pelajar-di-teluk-wondama-terima-program-mbg; https://kabartimur.com/mbg-di-teluk-wondama-dimulai-2-700-siswa-perdana-nikmati-makan-siang-gratis/); `SPPG Golden Star (Wasior / Iriati)` serving `>4,000` beneficiaries/day over the 3,000 cap (31 Aug 2026, individual schools unnamed: https://kabartimur.com/tinjau-sppg-komisi-a-dprk-wondama-sarankan-penambahan-dapur-mbg-penggunaan-pangan-lokal/); BGN food-safety training (29 Sep 2025: https://lingkarpapua.id/sppg-di-teluk-wondama-diberi-pelatihan-pengelolaan-dapur-mbg/).
  - **Kabupaten Manokwari Selatan:** 2 SPPG kitchens in Distrik Ransiki & Oransbari serving ~`7,000` beneficiaries (8 Jun 2025: https://papuatengah.antaranews.com/berita/66441/program-mbg-telah-jangkau-7000-anak-di-manokwari-selatan); 4 SPPG 3T kitchens serving `1,979` beneficiaries (Jul 2026 Antara above).
  - **Kabupaten Pegunungan Arfak:** `SPPG Kampung Anggi Giji (Distrik Anggi)` 100% built (21 May 2026), targeting 9 schools (5 SD, 2 SMP, 2 SMK; no names given: https://beritapress.id/tinjau-dapur-sppg-di-pegunungan-arfak-danrem-182-jo-apresiasi-kesiapan-fasilitas-gizi-pelajar/); 1 SPPG 3T serving `1,000` beneficiaries (Jul 2026 Antara above).
- **Excluded sites:**
  - `https://sppgpapuabarat.org/` — self-labeled placeholder template (*"Seluruh angka pada templat ini berstatus contoh sampai diganti data resmi provinsi"*).
  - `https://mbgtelukbintuni.org/` — cloned spam SEO template referencing *"Deli Teluk Bintuni"* (adapted from Deli Serdang).
- **Other notes:** `lat`/`lng` are not geocoded.

## Summary by regency / city

| Regency / City | Pairs | Kitchens |
|---|---:|---:|
| Kabupaten Kaimana | 26 | 2 |
| Kabupaten Manokwari | 10 | 1 |
| Kabupaten Fakfak | 1 | 1 |
| Kabupaten Teluk Bintuni | 0 | 0 |
| Kabupaten Teluk Wondama | 0 | 0 |
| Kabupaten Manokwari Selatan | 0 | 0 |
| Kabupaten Pegunungan Arfak | 0 | 0 |
| **Total** | **37** | **4** |

## Pairs

| # | Regency / City | SPPG Name | School Served | Notes (portions / date / incident) | Source URL |
|---:|---|---|---|---|---|
| 1 | Kabupaten Kaimana | SPPG 1 / Dapur 1 Kota Kaimana (Kodim 1804/Kaimana) ‡ | PAUD Aisyiyah Busnatul Athfal | 28 students; Jl. Utarum Air Merah; launch 17 Feb 2025 (Dapur 1 cross-ref kabartriton.com) | https://rri.co.id/kaimana/makan-bergizi-gratis/1329792/inilah-20-sekolah-di-kaimana-yang-menerima-program-mbg |
| 2 | Kabupaten Kaimana | SPPG 1 / Dapur 1 Kota Kaimana (Kodim 1804/Kaimana) ‡ | PAUD El-Shaday | 14 students; Jl. Perumahan Negara; launch 17 Feb 2025 | https://rri.co.id/kaimana/makan-bergizi-gratis/1329792/inilah-20-sekolah-di-kaimana-yang-menerima-program-mbg |
| 3 | Kabupaten Kaimana | SPPG 1 / Dapur 1 Kota Kaimana (Kodim 1804/Kaimana) ‡ | PAUD Kuntum PKK | 13 students; Jl. Casuarina; launch 17 Feb 2025 | https://rri.co.id/kaimana/makan-bergizi-gratis/1329792/inilah-20-sekolah-di-kaimana-yang-menerima-program-mbg |
| 4 | Kabupaten Kaimana | SPPG 1 / Dapur 1 Kota Kaimana (Kodim 1804/Kaimana) ‡ | PAUD Masa Depan Cerah | 34 students; Jl. Batu Putih Krooy; launch 17 Feb 2025 | https://rri.co.id/kaimana/makan-bergizi-gratis/1329792/inilah-20-sekolah-di-kaimana-yang-menerima-program-mbg |
| 5 | Kabupaten Kaimana | SPPG 1 / Dapur 1 Kota Kaimana (Kodim 1804/Kaimana) ‡ | PAUD Solafide | 34 students; Jl. Utarum Kel. Krooy; launch 17 Feb 2025 | https://rri.co.id/kaimana/makan-bergizi-gratis/1329792/inilah-20-sekolah-di-kaimana-yang-menerima-program-mbg |
| 6 | Kabupaten Kaimana | SPPG 1 / Dapur 1 Kota Kaimana (Kodim 1804/Kaimana) ‡ | PAUD Torsina | 25 students; Jl. Casuarina; launch 17 Feb 2025 | https://rri.co.id/kaimana/makan-bergizi-gratis/1329792/inilah-20-sekolah-di-kaimana-yang-menerima-program-mbg |
| 7 | Kabupaten Kaimana | SPPG 1 / Dapur 1 Kota Kaimana (Kodim 1804/Kaimana) ‡ | PAUD Terpadu St. Martinus Kaimana | 66 students; Jl. Perumahan DPR; launch 17 Feb 2025 | https://rri.co.id/kaimana/makan-bergizi-gratis/1329792/inilah-20-sekolah-di-kaimana-yang-menerima-program-mbg |
| 8 | Kabupaten Kaimana | SPPG 1 / Dapur 1 Kota Kaimana (Kodim 1804/Kaimana) ‡ | PAUD Teratai Coa | 32 students; Jl. Amatua Kp. Coacoa; launch 17 Feb 2025 | https://rri.co.id/kaimana/makan-bergizi-gratis/1329792/inilah-20-sekolah-di-kaimana-yang-menerima-program-mbg |
| 9 | Kabupaten Kaimana | SPPG 1 / Dapur 1 Kota Kaimana (Kodim 1804/Kaimana) ‡ | TK Islam Terpadu Nurul Ashar | 26 students; Jl. Utarum Air Merah; launch 17 Feb 2025 | https://rri.co.id/kaimana/makan-bergizi-gratis/1329792/inilah-20-sekolah-di-kaimana-yang-menerima-program-mbg |
| 10 | Kabupaten Kaimana | SPPG 1 / Dapur 1 Kota Kaimana (Kodim 1804/Kaimana) ‡ | TK Kuntum PKK | 103 students; Jl. Casuarina; launch 17 Feb 2025 | https://rri.co.id/kaimana/makan-bergizi-gratis/1329792/inilah-20-sekolah-di-kaimana-yang-menerima-program-mbg |
| 11 | Kabupaten Kaimana | SPPG 1 / Dapur 1 Kota Kaimana (Kodim 1804/Kaimana) ‡ | TK Parakletos | 35 students; Jl. Perumahan Negara; launch 17 Feb 2025 | https://rri.co.id/kaimana/makan-bergizi-gratis/1329792/inilah-20-sekolah-di-kaimana-yang-menerima-program-mbg |
| 12 | Kabupaten Kaimana | SPPG 1 / Dapur 1 Kota Kaimana (Kodim 1804/Kaimana) ‡ | TK Umul Quro | 32 students; Jl. Utarum Coa; launch 17 Feb 2025 | https://rri.co.id/kaimana/makan-bergizi-gratis/1329792/inilah-20-sekolah-di-kaimana-yang-menerima-program-mbg |
| 13 | Kabupaten Kaimana | SPPG 1 / Dapur 1 Kota Kaimana (Kodim 1804/Kaimana) ‡ | TK Kartika XXII-2 | 34 students; Jl. Utarum Krooy; launch 17 Feb 2025 | https://rri.co.id/kaimana/makan-bergizi-gratis/1329792/inilah-20-sekolah-di-kaimana-yang-menerima-program-mbg |
| 14 | Kabupaten Kaimana | SPPG 1 / Dapur 1 Kota Kaimana (Kodim 1804/Kaimana) ‡ | TK Negeri Senja Indah Coa | 83 students; Jl. Batu Putih Kp. Coa; launch 17 Feb 2025 | https://rri.co.id/kaimana/makan-bergizi-gratis/1329792/inilah-20-sekolah-di-kaimana-yang-menerima-program-mbg |
| 15 | Kabupaten Kaimana | SPPG 1 / Dapur 1 Kota Kaimana (Kodim 1804/Kaimana) ‡ | SD Negeri Krooy | 702 students; Jl. Utarum Krooy; launch 17 Feb 2025 | https://rri.co.id/kaimana/makan-bergizi-gratis/1329792/inilah-20-sekolah-di-kaimana-yang-menerima-program-mbg |
| 16 | Kabupaten Kaimana | SPPG 1 / Dapur 1 Kota Kaimana (Kodim 1804/Kaimana) ‡ | SD Negeri 4 Kaimana | 343 students; Jl. Batu Putih Krooy; launch 17 Feb 2025 | https://rri.co.id/kaimana/makan-bergizi-gratis/1329792/inilah-20-sekolah-di-kaimana-yang-menerima-program-mbg |
| 17 | Kabupaten Kaimana | SPPG 1 / Dapur 1 Kota Kaimana (Kodim 1804/Kaimana) ‡ | SD Negeri Coa | 285 students; Jl. Batu Putih Kp. Coa; launch 17 Feb 2025 | https://rri.co.id/kaimana/makan-bergizi-gratis/1329792/inilah-20-sekolah-di-kaimana-yang-menerima-program-mbg |
| 18 | Kabupaten Kaimana | SPPG 1 / Dapur 1 Kota Kaimana (Kodim 1804/Kaimana) ‡ | SMP Negeri 3 Kaimana | 410 students; Jl. Utarum Krooy; launch 17 Feb 2025 | https://rri.co.id/kaimana/makan-bergizi-gratis/1329792/inilah-20-sekolah-di-kaimana-yang-menerima-program-mbg |
| 19 | Kabupaten Kaimana | SPPG 1 / Dapur 1 Kota Kaimana (Kodim 1804/Kaimana) ‡ | SMP Negeri 6 Kaimana | 215 students; Jl. Batu Putih Kp. Coa; launch 17 Feb 2025 | https://rri.co.id/kaimana/makan-bergizi-gratis/1329792/inilah-20-sekolah-di-kaimana-yang-menerima-program-mbg |
| 20 | Kabupaten Kaimana | SPPG 1 / Dapur 1 Kota Kaimana (Kodim 1804/Kaimana) ‡ | SMA Negeri 2 Kaimana | 703 students; Jl. Utarum Air Merah; launch 17 Feb 2025 | https://rri.co.id/kaimana/makan-bergizi-gratis/1329792/inilah-20-sekolah-di-kaimana-yang-menerima-program-mbg |
| 21 | Kabupaten Kaimana | SPPG Dapur 3 Air Tiba | PAUD Anggrek | Part of 13 schools served by Dapur 3 (Kepala SPPG Mohamad Akmal Rahman) | https://rri.co.id/kaimana/makan-bergizi-gratis/1514621/program-mbg-di-kaimana-tuai-pro-dan-kontra-ini-penjelasan-pihak-dapur |
| 22 | Kabupaten Kaimana | SPPG Dapur 3 Air Tiba | TK Tarsisius | Part of 13 schools served by Dapur 3 | https://rri.co.id/kaimana/makan-bergizi-gratis/1514621/program-mbg-di-kaimana-tuai-pro-dan-kontra-ini-penjelasan-pihak-dapur |
| 23 | Kabupaten Kaimana | SPPG Dapur 3 Air Tiba | TK Pertiwi | Part of 13 schools served by Dapur 3 | https://rri.co.id/kaimana/makan-bergizi-gratis/1514621/program-mbg-di-kaimana-tuai-pro-dan-kontra-ini-penjelasan-pihak-dapur |
| 24 | Kabupaten Kaimana | SPPG Dapur 3 Air Tiba | SD Negeri 3 | Part of 13 schools served by Dapur 3 (SD Negeri 3 Kaimana) | https://rri.co.id/kaimana/makan-bergizi-gratis/1514621/program-mbg-di-kaimana-tuai-pro-dan-kontra-ini-penjelasan-pihak-dapur |
| 25 | Kabupaten Kaimana | SPPG Dapur 3 Air Tiba | SMP Yapis | Part of 13 schools served by Dapur 3 | https://rri.co.id/kaimana/makan-bergizi-gratis/1514621/program-mbg-di-kaimana-tuai-pro-dan-kontra-ini-penjelasan-pihak-dapur |
| 26 | Kabupaten Kaimana | SPPG Dapur 3 Air Tiba | SMA YPPK | Part of 13 schools served by Dapur 3 | https://rri.co.id/kaimana/makan-bergizi-gratis/1514621/program-mbg-di-kaimana-tuai-pro-dan-kontra-ini-penjelasan-pihak-dapur |
| 27 | Kabupaten Manokwari | SPPG Makodim 1801/Manokwari | TK Kartika | 32 boxes; 20 Jan 2025 (launched 6 Jan 2025) | https://klikpapua.com/papua-barat/manokwari/hari-ini-program-makan-bergizi-gratis-sasar-10-sekolah-di-manokwari.html |
| 28 | Kabupaten Manokwari | SPPG Makodim 1801/Manokwari | TK Pertiwi | 11 boxes; 20 Jan 2025 (launched 6 Jan 2025) | https://klikpapua.com/papua-barat/manokwari/hari-ini-program-makan-bergizi-gratis-sasar-10-sekolah-di-manokwari.html |
| 29 | Kabupaten Manokwari | SPPG Makodim 1801/Manokwari | SDN 25 Fanindi | 523 boxes; 20 Jan 2025 | https://papuatengah.antaranews.com/berita/57674/sasaran-program-mbg-di-manokwari-meningkat-hingga-lebih-dari-3000-siswa |
| 30 | Kabupaten Manokwari | SPPG Makodim 1801/Manokwari | SD YPGGI | 78 boxes; 20 Jan 2025 (KlikPapua spells "SD YPPGI") | https://papuatengah.antaranews.com/berita/57674/sasaran-program-mbg-di-manokwari-meningkat-hingga-lebih-dari-3000-siswa |
| 31 | Kabupaten Manokwari | SPPG Makodim 1801/Manokwari | SD YPK 04 | 189 boxes; 20 Jan 2025 (KlikPapua spells "SD 04") | https://papuatengah.antaranews.com/berita/57674/sasaran-program-mbg-di-manokwari-meningkat-hingga-lebih-dari-3000-siswa |
| 32 | Kabupaten Manokwari | SPPG Makodim 1801/Manokwari | SD YPK 14 | 156 boxes; 20 Jan 2025 (KlikPapua spells "SD 14") | https://papuatengah.antaranews.com/berita/57674/sasaran-program-mbg-di-manokwari-meningkat-hingga-lebih-dari-3000-siswa |
| 33 | Kabupaten Manokwari | SPPG Makodim 1801/Manokwari | SD Ayambori | 172 boxes; 20 Jan 2025 | https://papuatengah.antaranews.com/berita/57674/sasaran-program-mbg-di-manokwari-meningkat-hingga-lebih-dari-3000-siswa |
| 34 | Kabupaten Manokwari | SPPG Makodim 1801/Manokwari | SMPN 3 Kwawi | 437 boxes; 20 Jan 2025 (KlikPapua spells "SMP Negeri 3 Manokwari") | https://papuatengah.antaranews.com/berita/57674/sasaran-program-mbg-di-manokwari-meningkat-hingga-lebih-dari-3000-siswa |
| 35 | Kabupaten Manokwari | SPPG Makodim 1801/Manokwari | SMP Don Bosco | 65 boxes; 20 Jan 2025 | https://papuatengah.antaranews.com/berita/57674/sasaran-program-mbg-di-manokwari-meningkat-hingga-lebih-dari-3000-siswa |
| 36 | Kabupaten Manokwari | SPPG Makodim 1801/Manokwari | SMAN 1 Manokwari | 1,490 boxes; 20 Jan 2025 | https://papuatengah.antaranews.com/berita/57674/sasaran-program-mbg-di-manokwari-meningkat-hingga-lebih-dari-3000-siswa |
| 37 | Kabupaten Fakfak | SPPG Yayasan Lentera Henggi Fakfak / CV. Kencana Tata Boga | SD Inpres Kampung Tanama | 135 students; Distrik Pariwari; 30 Apr 2025 | https://rri.co.id/fak-fak/makan-bergizi-gratis/1487784/mbg-bantu-tingkatkan-gizi-siswa-tanama-fakfak |
