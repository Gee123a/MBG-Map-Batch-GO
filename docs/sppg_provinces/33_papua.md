# Province #33: Papua — SPPG ↔ named school pairs

- **Unique `(SPPG, school)` pairs:** **59** (target ≥ 100: **not met** — most Papua reporting publishes aggregate provincial/regency totals, kitchen launch counts without per-school rosters, or login-gated dashboards like `sagu.papua.go.id`)
- **Regencies / cities covered:** **3 / 9** with verified named `(SPPG, school)` pairs (**9 / 9** accounted for with live HTTP 200 operational evidence below)
- **Kitchens:** **8**
- **Verification:** Every cited URL returned HTTP 200 and was read directly in Python (no `wpr.py` / `probe.py`, no snippet-only rows, no guessed kitchen-to-school attribution).

## Caveats

- **(†) 0 rows:** none. Every row was verified directly against live HTTP 200 page text.
- **(‡) 1 row:** Kab. Biak Numfor row 18 — `AD YPK 2A` preserves the exact spelling in `rri.co.id` (14 May 2026), likely a typo for `SD YPK 2A`.
- **(§) 0 rows:** none.
- **Provincial overview (17 Sep 2025):** Disdik Papua reported **307 of ~2,000 schools (~14%)** and **176,000 of 245,000 students (~32%)** served across 34 SPPG kitchens — Kota Jayapura 15 kitchens (127/331 schools), Kab. Jayapura 11 kitchens (119/426 schools), Kepulauan Yapen 4, Sarmi 2, Biak Numfor 1, and Keerom 1 — while Mamberamo Raya, Waropen, and Supiori had not yet submitted reports (https://rri.co.id/jayapura/regional/1838231/baru-14-persen-sekolah-di-papua-jalankan-mbg).
- **Kota Jayapura (14 pairs, 1 kitchen):**
  - `SPPG Polda Papua (Yayasan Kemala Bhayangkari, Dok V Jayapura Utara)` serves 12 named schools at its 27 Aug 2025 launch (1,499 portions; *"SD YPK Sion I dan II Dok VIII"* expanded as 2 rows), expanded to `SMP Negeri 1 Jayapura` (13 Jan 2026), and ran a buffet (*prasmanan*) pilot at `SD Negeri Inpres Dok VIII` (1 Oct 2026).
  - Additional HTTP 200 operational evidence (no individual schools named): `SPPG Polresta Jayapura Kota` (Distrik Muara Tami; launched 26–29 Sep 2025 for 1,614 students across SD/SMP/SMA: https://tribratanews.polri.go.id/article/kapolresta-resmikan-dan-uji-coba-dapur-sppg-dukung-program-mbg-ribuan-siswa-di-muara-tami; 2 Polri kitchens serving 1,880 students reported 4 Nov 2025: https://kabarpapua.co/sppg-polri-di-papua-sentuhan-kearifan-lokal-untuk-gizi-anak-sekolah/).
- **Kabupaten Biak Numfor (16 pairs, 3 kitchens):**
  - `SPPG Waupnor` (reopened 14 May 2026 after IPAL installation; article spells kitchen *"SPPG Wapnor"* and *"SPPG Waupnor"*) serves **12** named schools (incl. `AD YPK 2A` `‡` and `Kb Bethesda` as printed).
  - `SPPG Yayasan Afa Matahari Peduli Papua (Jl. Nasaret No. 23, Sorido)` (8th SPPG in Biak Numfor, launched 8 Dec 2025) serves **3** named schools (`988` students total; `SD Inpres Sorido` has 260 students, also written *"SD Sorido"* in the KSPPG quote: https://papuaterkini.com/2025/12/08/bupati-biak-numfor-launching-sppg-ke-8-dan-bagikan-mbg-untuk-260-siswa-sd-inpres-sorido/).
  - `SPPG Sorido II "Dapur Kita" (Yayasan Phinisi Biak Numfor)` (9th SPPG in Biak Numfor, launched 29 Jan 2026; 15,355 students / 35.7% across 88 of 308 schools county-wide) names `SMP Negeri 3 Biak Kota`.
- **Kabupaten Kepulauan Yapen (1 pair, 1 kitchen):**
  - `SPPG Serui (Distrik Anotaurei)` → `SD Inpres Famboaman` (launch 23 Apr 2025, `mepago.co`). Additional HTTP 200 operational evidence: 8 schools in Distrik Anotaurei launched at SD Famboaman (22 Apr 2025, other 7 names omitted in RRI text: https://rri.co.id/serui/regional/1465009/bupati-yapen-launching-program-mbg-8-sekolah-distrik-anotaurei) and Wabup Yapen inspected 5 SPPG kitchens in Kota Serui (5 Aug 2026: https://kepyapenkab.go.id/pastikan-makanan-tetap-aman-wabup-yapen-tinjau-dapur-mbg-kota-serui/).
- **Additional regencies with HTTP 200 operational evidence only (0 named pairs — excluded from pairs table):**
  - **Kabupaten Jayapura:** `SPPG Asei Besar` (Yayasan TEKER Harapan Papua, Distrik Sentani Timur; 35 schools, 3,969–4,000 students via Lake Sentani speedboats, 26 Oct 2025: https://papua.antaranews.com/berita/754269/sppg-asei-besar-melayani-35-sekolah-di-wilayah-pesisir-kabupaten-jayapura); `SPPG Jayapura Depapre` (Yayasan KISP; 2,200 portions, ~10% suspected food poisoning, temp. suspended 4–6 Aug 2026: https://jayapurakab.go.id/yayasan-kisp-hentikan-operasional-dapur-mbg-depapre-siap-tanggung-biaya-korban-dan-tunggu-hasil-lab/; https://kabarpapua.co/kuasa-hukum-yayasan-pengelola-dapur-mbg-di-depapre-buka-suara/); VP Gibran visited `SMP Negeri 2 Sentani` (17 Sep 2025, supplying SPPG unnamed: https://jayapurakab.go.id/wapres-gibran-tinjau-program-mbg-di-smp-n-2-sentani/).
  - **Kabupaten Waropen:** Governor Matius D. Fakhiri visited MBG at `SMP Negeri 1 Waren` (18 May 2026, supplying SPPG unnamed: https://admediapapua.co.id/pendidikan/gubernur-fakhiri-tinjau-program-mbg-di-smpn-1-waren-minta-siswa-diberi-makan-ikan/).
  - **Kabupaten Supiori:** Pemkab provided 3 SPPG kitchens (Supiori Timur, Supiori Utara, Supiori Selatan) targeting 8,000 students (2 Oct 2025: https://papua.antaranews.com/berita/752685/wabup-hasan-sebut-pemkab-supiori-sediakan-tiga-sppg-dapur-mbg).
  - **Kabupaten Keerom:** 1 active kitchen in Sep 2025 Disdik Papua tally (`rri.co.id/jayapura/regional/1838231` above).
  - **Kabupaten Sarmi:** 2 active kitchens in Sep 2025 Disdik Papua tally (`rri.co.id/jayapura/regional/1838231` above).
  - **Kabupaten Mamberamo Raya:** Noted as not yet submitting MBG implementation report in Sep 2025 Disdik Papua tally (`rri.co.id/jayapura/regional/1838231` above).
- **Other notes:** Official monitoring portal `https://sagu.papua.go.id/` is HTTP 200 publicly (45K+ beneficiaries, 37.6K+ students), while `/dashboard` redirects to `/auth/login`. `lat`/`lng` are not geocoded.

## Summary by regency / city

| Regency / City | Pairs | Kitchens |
|---|---:|---:|
| Kota Jayapura | 14 | 1 |
| Kabupaten Jayapura | 0 | 0 |
| Kabupaten Keerom | 0 | 0 |
| Kabupaten Sarmi | 0 | 0 |
| Kabupaten Mamberamo Raya | 0 | 0 |
| Kabupaten Biak Numfor | 16 | 3 |
| Kabupaten Supiori | 0 | 0 |
| Kabupaten Kepulauan Yapen | 1 | 1 |
| Kabupaten Waropen | 0 | 0 |
| **Total** | **31** | **5** |

## Pairs

| # | Regency / City | SPPG Name | School Served | Notes (portions / date / incident) | Source URL |
|---:|---|---|---|---|---|
| 1 | Kota Jayapura | SPPG Polda Papua (Yayasan Kemala Bhayangkari, Dok V Jayapura Utara) | PAUD Humbolt GKI Rehobot | Launch 27 Aug 2025 (1,499 total portions across initial schools) | https://tribratanews.polri.go.id/article/sppg-polda-papua-salurkan-1-499-porsi-makanan-bergizi-ke-sekolah-di-jayapura |
| 2 | Kota Jayapura | SPPG Polda Papua (Yayasan Kemala Bhayangkari, Dok V Jayapura Utara) | TK Trikora I BKOW | Launch 27 Aug 2025 (1,499 total portions across initial schools) | https://tribratanews.polri.go.id/article/sppg-polda-papua-salurkan-1-499-porsi-makanan-bergizi-ke-sekolah-di-jayapura |
| 3 | Kota Jayapura | SPPG Polda Papua (Yayasan Kemala Bhayangkari, Dok V Jayapura Utara) | TK Humbolt GKI Rehobot | Launch 27 Aug 2025 (1,499 total portions across initial schools) | https://tribratanews.polri.go.id/article/sppg-polda-papua-salurkan-1-499-porsi-makanan-bergizi-ke-sekolah-di-jayapura |
| 4 | Kota Jayapura | SPPG Polda Papua (Yayasan Kemala Bhayangkari, Dok V Jayapura Utara) | TK Tutwuri Handayani | Launch 27 Aug 2025 (1,499 total portions across initial schools) | https://tribratanews.polri.go.id/article/sppg-polda-papua-salurkan-1-499-porsi-makanan-bergizi-ke-sekolah-di-jayapura |
| 5 | Kota Jayapura | SPPG Polda Papua (Yayasan Kemala Bhayangkari, Dok V Jayapura Utara) | TK Bhayangkara Base G | Launch 27 Aug 2025 (1,499 total portions across initial schools) | https://tribratanews.polri.go.id/article/sppg-polda-papua-salurkan-1-499-porsi-makanan-bergizi-ke-sekolah-di-jayapura |
| 6 | Kota Jayapura | SPPG Polda Papua (Yayasan Kemala Bhayangkari, Dok V Jayapura Utara) | SD YPK Sion I Dok VIII | Launch 27 Aug 2025 (expanded from "SD YPK Sion I dan II Dok VIII") | https://tribratanews.polri.go.id/article/sppg-polda-papua-salurkan-1-499-porsi-makanan-bergizi-ke-sekolah-di-jayapura |
| 7 | Kota Jayapura | SPPG Polda Papua (Yayasan Kemala Bhayangkari, Dok V Jayapura Utara) | SD YPK Sion II Dok VIII | Launch 27 Aug 2025 (expanded from "SD YPK Sion I dan II Dok VIII") | https://tribratanews.polri.go.id/article/sppg-polda-papua-salurkan-1-499-porsi-makanan-bergizi-ke-sekolah-di-jayapura |
| 8 | Kota Jayapura | SPPG Polda Papua (Yayasan Kemala Bhayangkari, Dok V Jayapura Utara) | SD YPK Paulus Dok V Atas | Launch 27 Aug 2025 (1,499 total portions across initial schools) | https://tribratanews.polri.go.id/article/sppg-polda-papua-salurkan-1-499-porsi-makanan-bergizi-ke-sekolah-di-jayapura |
| 9 | Kota Jayapura | SPPG Polda Papua (Yayasan Kemala Bhayangkari, Dok V Jayapura Utara) | SMP YPK Paulus Dok V Atas | Launch 27 Aug 2025 (1,499 total portions across initial schools) | https://tribratanews.polri.go.id/article/sppg-polda-papua-salurkan-1-499-porsi-makanan-bergizi-ke-sekolah-di-jayapura |
| 10 | Kota Jayapura | SPPG Polda Papua (Yayasan Kemala Bhayangkari, Dok V Jayapura Utara) | SMP YPPK Kristus Raja | Launch 27 Aug 2025 (1,499 total portions across initial schools) | https://tribratanews.polri.go.id/article/sppg-polda-papua-salurkan-1-499-porsi-makanan-bergizi-ke-sekolah-di-jayapura |
| 11 | Kota Jayapura | SPPG Polda Papua (Yayasan Kemala Bhayangkari, Dok V Jayapura Utara) | SMP YPK Sion Dok VIII | Launch 27 Aug 2025 (1,499 total portions across initial schools) | https://tribratanews.polri.go.id/article/sppg-polda-papua-salurkan-1-499-porsi-makanan-bergizi-ke-sekolah-di-jayapura |
| 12 | Kota Jayapura | SPPG Polda Papua (Yayasan Kemala Bhayangkari, Dok V Jayapura Utara) | SMK YPK Paulus Dok V Atas | Launch 27 Aug 2025 (1,499 total portions across initial schools) | https://tribratanews.polri.go.id/article/sppg-polda-papua-salurkan-1-499-porsi-makanan-bergizi-ke-sekolah-di-jayapura |
| 13 | Kota Jayapura | SPPG Polda Papua (Yayasan Kemala Bhayangkari, Dok V Jayapura Utara) | SMP Negeri 1 Jayapura | Coverage expansion reported 13 Jan 2026 | https://tribratanews.polri.go.id/article/sppg-polda-papua-perluas-layanan-mbg-smp-negeri-1-jayapura-resmi-jadi-penerima-manfaat |
| 14 | Kota Jayapura | SPPG Polda Papua (Yayasan Kemala Bhayangkari, Dok V Jayapura Utara) | SD Negeri Inpres Dok VIII | Buffet (prasmanan) pilot project, 1 Oct 2026 (grades 5 & 6) | https://rri.co.id/jayapura/asta-cita/2779412/sppg-polda-papua-menggelar-uji-coba-mbg-prasmanan-di-sd-negeri-inpres-dok-viii |
| 15 | Kabupaten Biak Numfor | SPPG Waupnor | SD Inpres Aru | Reopened 14 May 2026 after IPAL installation (source also spells "Wapnor") | https://rri.co.id/biak/asta-cita/2413693/mbg-biak-numfor-kembali-berjalan-sppg-waupnor-beroperasi-lagi |
| 16 | Kabupaten Biak Numfor | SPPG Waupnor | SD Inpres Burokup | Reopened 14 May 2026 after IPAL installation | https://rri.co.id/biak/asta-cita/2413693/mbg-biak-numfor-kembali-berjalan-sppg-waupnor-beroperasi-lagi |
| 17 | Kabupaten Biak Numfor | SPPG Waupnor | SD Negeri Samau | Reopened 14 May 2026 after IPAL installation | https://rri.co.id/biak/asta-cita/2413693/mbg-biak-numfor-kembali-berjalan-sppg-waupnor-beroperasi-lagi |
| 18 | Kabupaten Biak Numfor | SPPG Waupnor | AD YPK 2A ‡ | Reopened 14 May 2026; exact RRI spelling preserved (likely typo for "SD YPK 2A") | https://rri.co.id/biak/asta-cita/2413693/mbg-biak-numfor-kembali-berjalan-sppg-waupnor-beroperasi-lagi |
| 19 | Kabupaten Biak Numfor | SPPG Waupnor | SD YPK 2B | Reopened 14 May 2026 after IPAL installation | https://rri.co.id/biak/asta-cita/2413693/mbg-biak-numfor-kembali-berjalan-sppg-waupnor-beroperasi-lagi |
| 20 | Kabupaten Biak Numfor | SPPG Waupnor | SD Inpres Saramom | Reopened 14 May 2026 after IPAL installation | https://rri.co.id/biak/asta-cita/2413693/mbg-biak-numfor-kembali-berjalan-sppg-waupnor-beroperasi-lagi |
| 21 | Kabupaten Biak Numfor | SPPG Waupnor | SD YPK Rumainum Burokup | Reopened 14 May 2026 after IPAL installation | https://rri.co.id/biak/asta-cita/2413693/mbg-biak-numfor-kembali-berjalan-sppg-waupnor-beroperasi-lagi |
| 22 | Kabupaten Biak Numfor | SPPG Waupnor | TK Hang Tuah | Reopened 14 May 2026 after IPAL installation | https://rri.co.id/biak/asta-cita/2413693/mbg-biak-numfor-kembali-berjalan-sppg-waupnor-beroperasi-lagi |
| 23 | Kabupaten Biak Numfor | SPPG Waupnor | TK Ade Irma Suryani Nasution | Reopened 14 May 2026 after IPAL installation | https://rri.co.id/biak/asta-cita/2413693/mbg-biak-numfor-kembali-berjalan-sppg-waupnor-beroperasi-lagi |
| 24 | Kabupaten Biak Numfor | SPPG Waupnor | TK Maranatha | Reopened 14 May 2026 after IPAL installation | https://rri.co.id/biak/asta-cita/2413693/mbg-biak-numfor-kembali-berjalan-sppg-waupnor-beroperasi-lagi |
| 25 | Kabupaten Biak Numfor | SPPG Waupnor | Kb Bethesda | Reopened 14 May 2026 after IPAL installation | https://rri.co.id/biak/asta-cita/2413693/mbg-biak-numfor-kembali-berjalan-sppg-waupnor-beroperasi-lagi |
| 26 | Kabupaten Biak Numfor | SPPG Waupnor | SMP YPK Efata Waupnor Biak | Reopened 14 May 2026 after IPAL installation | https://rri.co.id/biak/asta-cita/2413693/mbg-biak-numfor-kembali-berjalan-sppg-waupnor-beroperasi-lagi |
| 27 | Kabupaten Biak Numfor | SPPG Yayasan Afa Matahari Peduli Papua (Jl. Nasaret No. 23, Sorido) | SD Inpres Sorido | 260 students; launch 8 Dec 2025 (8th SPPG; 988 students across 3 schools) | https://rri.co.id/biak/makan-bergizi-gratis/2027810/launching-sppg-dan-pembagian-mbg-sd-inpres-sorido-biak |
| 28 | Kabupaten Biak Numfor | SPPG Yayasan Afa Matahari Peduli Papua (Jl. Nasaret No. 23, Sorido) | SD YPK Sorido | Launch 8 Dec 2025 (8th SPPG; 988 students across 3 schools) | https://rri.co.id/biak/makan-bergizi-gratis/2027810/launching-sppg-dan-pembagian-mbg-sd-inpres-sorido-biak |
| 29 | Kabupaten Biak Numfor | SPPG Yayasan Afa Matahari Peduli Papua (Jl. Nasaret No. 23, Sorido) | SMP 5 | Launch 8 Dec 2025 (8th SPPG; 988 students across 3 schools) | https://rri.co.id/biak/makan-bergizi-gratis/2027810/launching-sppg-dan-pembagian-mbg-sd-inpres-sorido-biak |
| 30 | Kabupaten Biak Numfor | SPPG Sorido II "Dapur Kita" (Yayasan Phinisi Biak Numfor) | SMP Negeri 3 Biak Kota | Launch 29 Jan 2026 (9th SPPG; 15,355 students across 88 of 308 schools) | https://rri.co.id/biak/makan-bergizi-gratis/2143446/resmi-launching-sppg-dapur-kita-salurkan-mbg-di-smpn-3-biak |
| 31 | Kabupaten Kepulauan Yapen | SPPG Serui (Distrik Anotaurei) | SD Inpres Famboaman | Launch 23 Apr 2025 (Distrik Anotaurei) | https://www.mepago.co/babinsa-serui-dampingi-launching-mbg-perdana-di-sd-inpres-famboaman/ |
| 32 | Kabupaten Biak Numfor | SPPG Dapur Sehat Wijaya | SD YPK V Yafdas | MBG launch, Biak Numfor | https://biakkab.go.id/berita/peluncuran-program-mbg-di-dua-sekolah-plt-sekda-tekankan-standar-kebersihan-dan-gizi |
| 33 | Kabupaten Biak Numfor | SPPG Dapur Sehat Awin Minanga | SD Inpres Ridge II Biak | MBG launch, Biak Numfor | https://biakkab.go.id/berita/peluncuran-program-mbg-di-dua-sekolah-plt-sekda-tekankan-standar-kebersihan-dan-gizi |
| 34 | Kabupaten Kepulauan Yapen | SPPG Kota Serui | SD YPK Emanuel 2 Serui | 8-school distribution roster, Pj Gubernur Papua inspection | https://www.papua.go.id/view-detail-berita-9296/pastikan-mbg-berkualitas-pj-gubernur-papua-agus-fatoni-tinjau-sppg-di-kepulauan-yapen.html |
| 35 | Kabupaten Kepulauan Yapen | SPPG Kota Serui | SD Inpres 1 Serui | 8-school distribution roster, Pj Gubernur Papua inspection | https://www.papua.go.id/view-detail-berita-9296/pastikan-mbg-berkualitas-pj-gubernur-papua-agus-fatoni-tinjau-sppg-di-kepulauan-yapen.html |
| 36 | Kabupaten Kepulauan Yapen | SPPG Kota Serui | SD Negeri 1 Serui | 8-school distribution roster, Pj Gubernur Papua inspection | https://www.papua.go.id/view-detail-berita-9296/pastikan-mbg-berkualitas-pj-gubernur-papua-agus-fatoni-tinjau-sppg-di-kepulauan-yapen.html |
| 37 | Kabupaten Kepulauan Yapen | SPPG Kota Serui | SD Negeri 2 Serui | 8-school distribution roster, Pj Gubernur Papua inspection | https://www.papua.go.id/view-detail-berita-9296/pastikan-mbg-berkualitas-pj-gubernur-papua-agus-fatoni-tinjau-sppg-di-kepulauan-yapen.html |
| 38 | Kabupaten Kepulauan Yapen | SPPG Kota Serui | SMP Negeri 2 Serui | 8-school distribution roster, Pj Gubernur Papua inspection | https://www.papua.go.id/view-detail-berita-9296/pastikan-mbg-berkualitas-pj-gubernur-papua-agus-fatoni-tinjau-sppg-di-kepulauan-yapen.html |
| 39 | Kabupaten Kepulauan Yapen | SPPG Kota Serui | SMA Negeri 1 Serui | 8-school distribution roster, Pj Gubernur Papua inspection | https://www.papua.go.id/view-detail-berita-9296/pastikan-mbg-berkualitas-pj-gubernur-papua-agus-fatoni-tinjau-sppg-di-kepulauan-yapen.html |
| 40 | Kabupaten Kepulauan Yapen | SPPG Yayasan Titian Mas Yapen | SMP Negeri 1 Serui | 785 students; 11 Aug 2025 launch (19 schools / ~3,500 target students) | https://kabarpapua.co/785-siswa-smpn-1-serui-terima-mbg-dari-sppg-yayasan-titian-mas-yapen/ |
| 41 | Kabupaten Kepulauan Yapen | SPPG Yayasan Titian Mas Yapen | SMK YPK Serui | 11 Aug 2025 launch (article writes "SMK YPK"); 19 schools total | https://kabarpapua.co/785-siswa-smpn-1-serui-terima-mbg-dari-sppg-yayasan-titian-mas-yapen/ |
| 42 | Kabupaten Kepulauan Yapen | SPPG Yayasan Titian Mas Yapen | SD YPK Serui Laut | 11 Aug 2025 launch (19 schools / ~3,500 target students) | https://kabarpapua.co/785-siswa-smpn-1-serui-terima-mbg-dari-sppg-yayasan-titian-mas-yapen/ |
| 43 | Kabupaten Kepulauan Yapen | SPPG Yayasan Titian Mas Yapen | SD Warari | 11 Aug 2025 launch (19 schools / ~3,500 target students) | https://kabarpapua.co/785-siswa-smpn-1-serui-terima-mbg-dari-sppg-yayasan-titian-mas-yapen/ |
| 44 | Kabupaten Kepulauan Yapen | SPPG Yayasan Titian Mas Yapen | SD Yapis Serui | 11 Aug 2025 launch (article writes "SD Yapis"); 19 schools total | https://kabarpapua.co/785-siswa-smpn-1-serui-terima-mbg-dari-sppg-yayasan-titian-mas-yapen/ |
| 45 | Kabupaten Kepulauan Yapen | SPPG Yayasan Titian Mas Yapen | TK Pembina Serui | 11 Aug 2025 launch (article writes "TK Pembina"); 19 schools total | https://kabarpapua.co/785-siswa-smpn-1-serui-terima-mbg-dari-sppg-yayasan-titian-mas-yapen/ |
| 46 | Kabupaten Kepulauan Yapen | SPPG Yayasan Titian Mas Yapen | TK Muslimat Serui | 11 Aug 2025 launch (article writes "TK Muslimat"); 19 schools total | https://kabarpapua.co/785-siswa-smpn-1-serui-terima-mbg-dari-sppg-yayasan-titian-mas-yapen/ |
| 47 | Kabupaten Kepulauan Yapen | SPPG Yayasan Titian Mas Yapen | SMP Negeri Serui Laut | 16 Sep 2025 expansion (1,033 total beneficiaries across 5 new schools) | https://kabarpapua.co/yayasan-titian-mas-yapen-perluas-program-mbg-kepada-5-sekolah/ |
| 48 | Kabupaten Kepulauan Yapen | SPPG Yayasan Titian Mas Yapen | TK Ya Bunayya | 16 Sep 2025 expansion (1,033 total beneficiaries across 5 new schools) | https://kabarpapua.co/yayasan-titian-mas-yapen-perluas-program-mbg-kepada-5-sekolah/ |
| 49 | Kabupaten Kepulauan Yapen | SPPG Yayasan Titian Mas Yapen | SD Integral Luman Al Hakim | 16 Sep 2025 expansion (1,033 total beneficiaries across 5 new schools) | https://kabarpapua.co/yayasan-titian-mas-yapen-perluas-program-mbg-kepada-5-sekolah/ |
| 50 | Kabupaten Kepulauan Yapen | SPPG Yayasan Titian Mas Yapen | SMP Al Hirah | 16 Sep 2025 expansion (1,033 total beneficiaries across 5 new schools) | https://kabarpapua.co/yayasan-titian-mas-yapen-perluas-program-mbg-kepada-5-sekolah/ |
| 51 | Kabupaten Kepulauan Yapen | SPPG Dapur Elim Famboaman (Distrik Anotourei) | SD Negeri Anotourei | 22 Apr 2025 launch (1,225 packages across 8 schools) | https://kabarpapua.co/sukses-peluncuran-mbg-di-yapen-bupati-tetap-perhatikan-kualitas-dan-kelayakan-makanan/ |
| 52 | Kabupaten Kepulauan Yapen | SPPG Dapur Elim Famboaman (Distrik Anotourei) | SDN Kando | 22 Apr 2025 launch (1,225 packages across 8 schools) | https://kabarpapua.co/sukses-peluncuran-mbg-di-yapen-bupati-tetap-perhatikan-kualitas-dan-kelayakan-makanan/ |
| 53 | Kabupaten Kepulauan Yapen | SPPG Dapur Elim Famboaman (Distrik Anotourei) | SD Inpres Tingkat Serui | 22 Apr 2025 launch (1,225 packages across 8 schools) | https://kabarpapua.co/sukses-peluncuran-mbg-di-yapen-bupati-tetap-perhatikan-kualitas-dan-kelayakan-makanan/ |
| 54 | Kabupaten Kepulauan Yapen | SPPG Dapur Elim Famboaman (Distrik Anotourei) | SD YPK Sion Mantembu | 22 Apr 2025 launch (1,225 packages across 8 schools) | https://kabarpapua.co/sukses-peluncuran-mbg-di-yapen-bupati-tetap-perhatikan-kualitas-dan-kelayakan-makanan/ |
| 55 | Kabupaten Kepulauan Yapen | SPPG Dapur Elim Famboaman (Distrik Anotourei) | PAUD Kando | 22 Apr 2025 launch (1,225 packages across 8 schools) | https://kabarpapua.co/sukses-peluncuran-mbg-di-yapen-bupati-tetap-perhatikan-kualitas-dan-kelayakan-makanan/ |
| 56 | Kabupaten Kepulauan Yapen | SPPG Dapur Elim Famboaman (Distrik Anotourei) | PAUD Elim | 22 Apr 2025 launch (1,225 packages across 8 schools) | https://kabarpapua.co/sukses-peluncuran-mbg-di-yapen-bupati-tetap-perhatikan-kualitas-dan-kelayakan-makanan/ |
| 57 | Kabupaten Kepulauan Yapen | SPPG Dapur Elim Famboaman (Distrik Anotourei) | PAUD Yerussalem | 22 Apr 2025 launch (1,225 packages across 8 schools) | https://kabarpapua.co/sukses-peluncuran-mbg-di-yapen-bupati-tetap-perhatikan-kualitas-dan-kelayakan-makanan/ |
| 58 | Kabupaten Kepulauan Yapen | SPPG Kota Serui | TK Pertiwi | 31 Jul 2025 Pj Gubernur Papua inspection (3,955 students across 8 schools) | https://www.pasificpos.com/gubernur-papuatinjau-dapur-sppg-di-serui |
| 59 | Kabupaten Kepulauan Yapen | SPPG Kota Serui | TK Fil Adelfia | 31 Jul 2025 Pj Gubernur Papua inspection (3,955 students across 8 schools) | https://www.pasificpos.com/gubernur-papuatinjau-dapur-sppg-di-serui |
