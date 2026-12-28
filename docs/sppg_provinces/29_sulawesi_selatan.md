# Province #29: Sulawesi Selatan — SPPG ↔ named school pairs

- **Unique `(SPPG, school)` pairs:** **88** (target ≥ 100: **not met** — most Sulawesi Selatan news/government HTTP 200 reports publish aggregate school/student totals, list affected schools across multiple suspended kitchens without per-kitchen attribution, or cover kitchens and schools separately without naming pairs)
- **Regencies / cities covered:** **10 / 24** with verified named `(SPPG, school)` pairs (**20 / 24** accounted for with live HTTP 200 operational evidence below)
- **Kitchens:** **12**
- **Verification:** Every cited URL returned HTTP 200 and was read directly in Python (no `wpr.py` / `probe.py`, no snippet-only rows, no guessed kitchen-to-school attribution).

## Caveats

- **(†) 0 rows:** none. Every row was verified directly against live HTTP 200 page text.
- **(‡) 1 row:** `SPPG SDN 223 Balantang` ↔ `SDN 223 Balantang` (article writes *"Program Sarapan Pagi Bergizi (SPPG)"* instead of *"Satuan Pelayanan Pemenuhan Gizi"*).
- **Regional oversight / BGN 1 April 2026 suspension:** 136 SPPGs across Sulawesi Selatan were temporarily suspended under BGN letter `1221/D.TWS/03/2026` (31 Mar 2026) due to missing SLHS/IPAL (https://kareba-toraja.com/136-dapur-mbg-di-sulsel-ditutup-sementara-2-diantaranya-di-tana-toraja/).
- **Kota Makassar (3 pairs, 1 kitchen):**
  - `SPPG Ujung Pandang Mangkura` supplies `SMP Negeri 6 Makassar` (1,261 students + 76 teachers/staff = 1,358 total), `SMP Mangkura`, and `SD Negeri Percontohan PAM` (19 Nov 2026; restarted Sep 2026 after facility repairs).
  - **Excluded unnamed-kitchen HTTP 200 evidence:** Phase-1 launch (6 Jan 2025, 9–10 pilot schools across Manggala, Mamajang, and Panakkukang: `SMPN 17 Makassar`, `SMAN 10 Makassar`, `SDN Cendrawasih`, `SDI Sambung Jawa 2`, `SMPN 1 Makassar`, `SMAN 3 Makassar`, `KB-TKIT Wihdatul Ummah`, `SDI Tamajene`, `SDI Tamamaung IV`, and `SMPN 23 Makassar` — https://www.celebesmedia.id/celebes/artikel/1008060125/makassar-mulai-terapkan-makan-bergizi-gratis-siswa-bisa-hemat-uang-jajan; https://sulsel.idntimes.com/news/sulawesi-selatan/program-makan-bergizi-gratis-di-makassar-dimulai-dari-9-sekolah-00-ghkwk-99mhjl; https://makassar.rakyat.news/read/127196/12-sekolah-di-makassar-gelar-program-makan-bergizi-gratis-hari-ini). Also `SPPG MBG Panakkukang` serves 7 unnamed schools / 3,500 trays/day (https://rri.co.id/makassar/regional/1350640/about.html).
- **Kota Palopo (3 pairs, 1 kitchen):**
  - `SPPG Balandai` (Kec. Bara) produces ~3,375 portions/day across 8 schools; 3 schools are explicitly named (`SMP 8 Palopo`, `MAN Palopo`, `SMK Pelayaran Palopo`).
  - **Excluded ambiguous multi-kitchen HTTP 200 evidence:** On 1 Apr 2026, 3 suspended Palopo kitchens — `SPPG Wara Utara Pattene (Yayasan Humanity Yasa Tenteram)`, `SPPG Wara Timur Malatunrung (Yayasan Matahati Tanah Airku)`, and `SPPG Wara Timur Malatunrung 2 (Yayasan Panrita Mulia Mandiri)` — affected 20 named schools (`SDN 26 Pattene`, `SDN 15 Salolo`, `SD Muhammadiyah I`, `SDIT Harith Foundation I`, `SDN 30 Mattirowalie`, `SDIT Al-Hazman Wakhattab`, `SMPN 3 Palopo`, `SMPN 4 Palopo`, and 12 TKs), totaling ~4,200 students. Excluded from the pairs table because the source does not map which of the 3 SPPGs serves each school (https://koranseruya.com/tiga-sppg-tutup-sementara-4-200-siswa-di-palopo-tak-lagi-santap-mbg.html).
- **Kabupaten Maros (9 pairs, 1 kitchen):**
  - `SPPG Lanud Sultan Hasanuddin` (Kec. Mandai) serves 2,776 packages across 9 target schools (19 Sep 2025); note the article writes *"SD Angkasa 1,2,3"*, expanded as 3 distinct rows (`SD Angkasa 1`, `SD Angkasa 2`, `SD Angkasa 3`) matching the stated 9 target points.
- **Kabupaten Luwu Timur (12 pairs, 2 kitchens):**
  - `SPPG Dapur Umum Yayasan Bowo Garuda Indonesia` (Kompleks Ponpes Ittihad Al-Ummah, Desa Ussu, Kec. Malili): 11 named schools listed (article headline says 12 schools / 2,481 students; listed counts sum to `2,443`).
  - `SPPG SDN 223 Balantang` (Kec. Malili): temporarily halted due to raw-material and fuel blockade (`‡`).
  - Aggregate HTTP 200 evidence: `SPPG Puncak Indah Malili` prepares >2,300 portions/day (Ombudsman Sulsel visit 20 May 2026: https://ombudsman.go.id/perwakilan/news/r/pwk--kunjungi-sppg-puncak-indah-malili-ombudsman-sulsel-pantau-pelaksanaan-mbg-di-luwu-timur).
- **Kabupaten Bone (3 pairs, 1 kitchen):**
  - `SPPG Al Nur Patangnga` (Jl. Husain Djeddawi No. 35): initial focus distribution to `SMAN 1 Bone`, `SDN 22 Bone`, and `SDN 23 Bone` (29 Sep 2025).
  - **Excluded aggregate/unnamed HTTP 200 evidence:** `SPPG Merdeka 1 & 2` launched in Watampone (14 Nov 2025: https://bone.go.id/2025/11/14/wakil-bupati-bone-dampingi-wagub-sulsel-resmikan-10-titik-dapur-bergizi-dan-launching-sppg-merdeka-1-2/); `SMAN 13 Bone` (1,276 students, started 13 Oct 2025, kitchen unnamed: https://tribunboneonline.com/2025/10/16/program-mbg-mulai-sasar-sman-13-bone-1-276-siswa-rasakan-manfaat-langsung/).
- **Kabupaten Sinjai (2 pairs, 1 kitchen):**
  - `SPPG 01 Yayasan Al Hidayah Amanah` (Jl. Jenderal Sudirman, Kel. Biringere, Kec. Sinjai Utara): Bupati inspection covering `SD Negeri 23 Biringere` and `SD Negeri 29 Maroanging`.
- **Kabupaten Bulukumba (1 pair, 1 kitchen):**
  - `SPPG Ujung Bulu 01` → `SMP Negeri 2 Bulukumba` (712 rejected fried-rice packages, 24 May 2025).
  - **Excluded unnamed-kitchen HTTP 200 evidence:** 29 Sep 2025 worm complaint in MBG meals at `SMA Negeri 5 Bulukumba` and `SD Negeri 249 Daloba` (Kec. Kajang), supplying SPPG name omitted (https://www.cnnindonesia.com/nasional/20250930162809-20-1279377/menu-pisang-dan-tempe-mbg-di-bulukumba-berulat-sppg-angkat-bicara).
- **Kabupaten Enrekang (2 pairs, 1 kitchen):**
  - `SPPG Baroko` serves 1,850 beneficiaries; 17 students from `SDN 120 Baroko` and `SD 195 Buntu Ampang` experienced suspected food poisoning on 31 Mar 2026 (note: kitchen rep mentioned only `SD 195 Buntu Ampang`, while Plt Kadis Kesehatan Enrekang reported 17 students from 2 schools).
- **Kabupaten Tana Toraja (2 pairs, 1 kitchen):**
  - `SPPG Makale Batupapan 1` → `SMPN 1 Makale` and `SMPN 2 Makale` (150 students & teachers suspected food poisoning on 3 Sep 2026; suspended 30 days on 4 Sep 2026). Later report cites 194 total victims (https://kareba-toraja.com/orang-tua-siswa-keracunan-mbg-di-tana-toraja-diancam-di-medsos-oleh-oknum-mengaku-keluarga-pemilik-sppg/).
- **Kabupaten Toraja Utara (2 pairs, 1 kitchen):**
  - `SPPG Palawa’ Sesean` → `SMAN 3 Toraja Utara` (68 students + 5 teachers + 1 staff = 74 suspected food poisoning, 8 Oct 2026; suspended) and `SMPN 1 Sesean` (12 Oct 2026).
- **Additional regencies / cities with HTTP 200 operational evidence only (0 named pairs — excluded from pairs table):**
  - **Kota Parepare:** 2,245 students across 11 schools including `MAN 2 Parepare`, `SDN 35 Parepare`, and `SMPN 3 Parepare` (12 Jun 2025 launch; SPPG name omitted: https://www.beritasatu.com/nusantara/2895465/program-mbg-perdana-di-parepare-disambut-senang-siswa).
  - **Kabupaten Gowa:** `SPPG Somba Opu Tombolo 2` serves 9 unnamed schools / 2,817 beneficiaries (2,620 students + 197 teachers/staff, 6 Feb 2026: https://kemenkopangan.go.id/detail-artikel/menko-pangan-tinjau-dua-sppg-di-kabupaten-gowa-tegaskan-pentingnya-layanan-gizi-tanpa-henti-saat-libur-sekolah).
  - **Kabupaten Takalar:** `SPPG Bontokadatto` controversy over `UPT SDN 204 Inpres Balang` and `SD Cura’-Cura’` being *excluded* from the KPM Sementara 2 list (not currently served, so excluded from pairs table: https://www.mediagempaindonesia.com/post/ada-apa-dengan-sppg-bontokadatto-sdn-204-balang-dan-sd-cura-cura-tak-masuk-daftar-kpm-sementara-m).
  - **Kabupaten Jeneponto:** 23 Apr 2026 suspected fish-spoilage incident at `SDN 7 Rumbia` (SPPG name omitted: https://radarpalu.jawapos.com/nasional/2604230050/puluhan-siswa-sd-keracunan-mbg-diduga-ikan-busuk).
  - **Kabupaten Soppeng:** `SPPG Yayasan Pendidikan Sandi` (Kel. Tettikenrarae, Kec. Marioriwawo) launched 10 Sep 2025 targeting 22 unnamed schools / 2,438 students (https://rri.co.id/bone/regional/1826437/grand-launching-sppg-2-438-siswa-jadi-penerima-manfaat).
  - **Kabupaten Sidenreng Rappang (Sidrap):** `SPPG Macorawalie` (Kec. Pancarijang, 999 TK–SD portions on 3 Nov 2025: https://sidrapkab.go.id/berita/detail_berita/Berita142444-SPPG-Macorawalie-Resmi-Beroperasi--Sidrap-Perkuat-Pelayanan-Gizi-Masyarakat) and `SPPG Yayasan Primadeva Utama Bakti` (Desa Mojong, Kec. Watang Sidenreng, 20 unnamed schools / 2,800 portions: https://sidrapkab.go.id/berita/detail_berita/Berita113543-Bupati-Sidrap-Antar-Langsung-Makanan-Bergizi-Gratis--Murid-Sambut-dengan-Ceria).
  - **Kabupaten Barru:** `SPPG Polres Barru` (Kel. Lompo Riaja, Kec. Tanete Riaja) launched 13 Feb 2026; 14 active SPPGs county-wide (https://petta.id/lainnya/health/dukung-program-presiden-bupati-barru-resmikan-satuan-pelayanan-pemenuhan-gizi/).
  - **Kabupaten Pinrang:** `SPPG Desa Sali Sali` (Kec. Lembang) 3T launch on 2 Oct 2026 (https://www.matalasinrang.com/sppg-hadir-gizi-warga-dataran-tinggi-pinrang-utara-didekatkan/).
  - **Kabupaten Luwu:** `SD Negeri 227 Larompong` MBG inspection + unnamed SPPG Kec. Larompong (23 Oct 2025: https://disdik.luwukab.go.id/post/bupati-luwu-pantau-langsung-pelaksanaan-program-makan-bergizi-gratis-mbg-di-sdn-227-larompong).
  - **Kabupaten Wajo:** `SDN 96 Simpursia` food-security meal review (20 Feb 2025, not attributed to an SPPG: https://tribratanews.polri.go.id/article/kapolda-sulsel-tinjau-pembagian-makan-gratis-bergizi-di-kabupaten-wajo).
  - **Not yet covered with verified HTTP 200 pairs:** Bantaeng, Kepulauan Selayar, Pangkep, Luwu Utara (named in BGN's 31 Mar 2026 suspension notice above, no school-level HTTP 200 pair found in this pass).
- **Other notes:** `lat`/`lng` are not geocoded.

## Summary by regency / city

| Regency / City | Pairs | Kitchens |
|---|---:|---:|
| Kota Makassar | 3 | 1 |
| Kota Parepare | 0 | 0 |
| Kota Palopo | 3 | 1 |
| Kabupaten Maros | 9 | 1 |
| Kabupaten Gowa | 0 | 0 |
| Kabupaten Takalar | 0 | 0 |
| Kabupaten Jeneponto | 1 | 1 |
| Kabupaten Bantaeng | 0 | 0 |
| Kabupaten Bulukumba | 1 | 1 |
| Kabupaten Kepulauan Selayar | 0 | 0 |
| Kabupaten Sinjai | 2 | 1 |
| Kabupaten Bone | 3 | 1 |
| Kabupaten Soppeng | 0 | 0 |
| Kabupaten Wajo | 0 | 0 |
| Kabupaten Barru | 0 | 0 |
| Kabupaten Pangkep | 0 | 0 |
| Kabupaten Sidenreng Rappang | 0 | 0 |
| Kabupaten Pinrang | 0 | 0 |
| Kabupaten Enrekang | 2 | 1 |
| Kabupaten Tana Toraja | 2 | 1 |
| Kabupaten Toraja Utara | 2 | 1 |
| Kabupaten Luwu | 0 | 0 |
| Kabupaten Luwu Utara | 0 | 0 |
| Kabupaten Luwu Timur | 12 | 2 |
| **Total** | **39** | **11** |

## Pairs

| # | Regency / City | SPPG Name | School Served | Notes (portions / date / incident) | Source URL |
|---:|---|---|---|---|---|
| 1 | Kota Makassar | SPPG Ujung Pandang Mangkura | SMP Negeri 6 Makassar | 1,261 students + 76 teachers/staff = 1,358 total (19 Nov 2026) | https://rri.co.id/makassar/asta-cita/2908402/siswa-smpn-6-makassar-antusias-nikmati-mbg-sekolah-harap-program-berlanjut |
| 2 | Kota Makassar | SPPG Ujung Pandang Mangkura | SMP Mangkura | Active distribution (19 Nov 2026) | https://rri.co.id/makassar/asta-cita/2908402/siswa-smpn-6-makassar-antusias-nikmati-mbg-sekolah-harap-program-berlanjut |
| 3 | Kota Makassar | SPPG Ujung Pandang Mangkura | SD Negeri Percontohan PAM | Active distribution (19 Nov 2026) | https://rri.co.id/makassar/asta-cita/2908402/siswa-smpn-6-makassar-antusias-nikmati-mbg-sekolah-harap-program-berlanjut |
| 4 | Kota Palopo | SPPG Balandai (Kec. Bara) | SMP 8 Palopo | Active supplier (~3,375 portions/day across 8 schools) | https://koranseruya.com/sisi-lain-pengelola-sppg-balandai-palopo-sering-dapat-surat-dari-siswa-ada-yang-minta-sate-sampai-spaghetti.html |
| 5 | Kota Palopo | SPPG Balandai (Kec. Bara) | MAN Palopo | Active supplier (~3,375 portions/day across 8 schools) | https://koranseruya.com/sisi-lain-pengelola-sppg-balandai-palopo-sering-dapat-surat-dari-siswa-ada-yang-minta-sate-sampai-spaghetti.html |
| 6 | Kota Palopo | SPPG Balandai (Kec. Bara) | SMK Pelayaran Palopo | Active supplier (~3,375 portions/day across 8 schools) | https://koranseruya.com/sisi-lain-pengelola-sppg-balandai-palopo-sering-dapat-surat-dari-siswa-ada-yang-minta-sate-sampai-spaghetti.html |
| 7 | Kabupaten Maros | SPPG Lanud Sultan Hasanuddin (Kec. Mandai) | TK Angkasa 3 | 19 Sep 2025 (part of 9 target schools / 2,776 packages) | https://tni-au.mil.id/berita/detail/sppg-lanud-sultan-hasanuddin-salurkan-ribuan-paket-makan-bergizi-gratis |
| 8 | Kabupaten Maros | SPPG Lanud Sultan Hasanuddin (Kec. Mandai) | SD Angkasa 1 | 19 Sep 2025 (part of 9 target schools / 2,776 packages) | https://tni-au.mil.id/berita/detail/sppg-lanud-sultan-hasanuddin-salurkan-ribuan-paket-makan-bergizi-gratis |
| 9 | Kabupaten Maros | SPPG Lanud Sultan Hasanuddin (Kec. Mandai) | SD Angkasa 2 | 19 Sep 2025 (part of 9 target schools / 2,776 packages) | https://tni-au.mil.id/berita/detail/sppg-lanud-sultan-hasanuddin-salurkan-ribuan-paket-makan-bergizi-gratis |
| 10 | Kabupaten Maros | SPPG Lanud Sultan Hasanuddin (Kec. Mandai) | SD Angkasa 3 | 19 Sep 2025 (part of 9 target schools / 2,776 packages) | https://tni-au.mil.id/berita/detail/sppg-lanud-sultan-hasanuddin-salurkan-ribuan-paket-makan-bergizi-gratis |
| 11 | Kabupaten Maros | SPPG Lanud Sultan Hasanuddin (Kec. Mandai) | SD Malewang | 19 Sep 2025 (part of 9 target schools / 2,776 packages) | https://tni-au.mil.id/berita/detail/sppg-lanud-sultan-hasanuddin-salurkan-ribuan-paket-makan-bergizi-gratis |
| 12 | Kabupaten Maros | SPPG Lanud Sultan Hasanuddin (Kec. Mandai) | SDN Baddo-Baddo | 19 Sep 2025 (part of 9 target schools / 2,776 packages) | https://tni-au.mil.id/berita/detail/sppg-lanud-sultan-hasanuddin-salurkan-ribuan-paket-makan-bergizi-gratis |
| 13 | Kabupaten Maros | SPPG Lanud Sultan Hasanuddin (Kec. Mandai) | SMP Angkasa | 19 Sep 2025 (part of 9 target schools / 2,776 packages) | https://tni-au.mil.id/berita/detail/sppg-lanud-sultan-hasanuddin-salurkan-ribuan-paket-makan-bergizi-gratis |
| 14 | Kabupaten Maros | SPPG Lanud Sultan Hasanuddin (Kec. Mandai) | SMP IT Darussalam | 19 Sep 2025 (part of 9 target schools / 2,776 packages) | https://tni-au.mil.id/berita/detail/sppg-lanud-sultan-hasanuddin-salurkan-ribuan-paket-makan-bergizi-gratis |
| 15 | Kabupaten Maros | SPPG Lanud Sultan Hasanuddin (Kec. Mandai) | SMA Angkasa | 19 Sep 2025 (part of 9 target schools / 2,776 packages) | https://tni-au.mil.id/berita/detail/sppg-lanud-sultan-hasanuddin-salurkan-ribuan-paket-makan-bergizi-gratis |
| 16 | Kabupaten Bulukumba | SPPG Ujung Bulu 01 | SMP Negeri 2 Bulukumba | 712 fried-rice packages rejected over suspected spoilage (24 May 2025) | https://www.cnnindonesia.com/nasional/20250524094356-20-1232688/ratusan-nasi-goreng-mbg-di-bulukumba-diduga-basi-siswa-tak-mau-makan |
| 17 | Kabupaten Sinjai | SPPG 01 Yayasan Al Hidayah Amanah | SD Negeri 23 Biringere | Active partner school inspected by Bupati Sinjai | https://humas.sinjaikab.go.id/v1/post/bupati-ratnawati-pantau-sppg-dan-sekolah-penerima-mbg-pastikan-kualitasnya-sesuai-standar-bgn |
| 18 | Kabupaten Sinjai | SPPG 01 Yayasan Al Hidayah Amanah | SD Negeri 29 Maroanging | Active partner school inspected by Bupati Sinjai | https://humas.sinjaikab.go.id/v1/post/bupati-ratnawati-pantau-sppg-dan-sekolah-penerima-mbg-pastikan-kualitasnya-sesuai-standar-bgn |
| 19 | Kabupaten Bone | SPPG Al Nur Patangnga | SMAN 1 Bone | Initial launch distribution (29 Sep 2025) | https://katadia.co/2025/09/membangun-generasi-emas-mbg-di-sman-1-bone-di-sambut-meriah/ |
| 20 | Kabupaten Bone | SPPG Al Nur Patangnga | SDN 22 Bone | Initial launch focus (29 Sep 2025) | https://katadia.co/2025/09/membangun-generasi-emas-mbg-di-sman-1-bone-di-sambut-meriah/ |
| 21 | Kabupaten Bone | SPPG Al Nur Patangnga | SDN 23 Bone | Initial launch focus (29 Sep 2025) | https://katadia.co/2025/09/membangun-generasi-emas-mbg-di-sman-1-bone-di-sambut-meriah/ |
| 22 | Kabupaten Enrekang | SPPG Baroko | SDN 120 Baroko | 31 Mar 2026 suspected food poisoning (17 students across 2 schools; 1,850 total) | https://www.detik.com/sulsel/berita/d-8425711/mitra-mbg-di-enrekang-dampingi-17-siswa-diduga-keracunan-hingga-ke-rumah |
| 23 | Kabupaten Enrekang | SPPG Baroko | SD 195 Buntu Ampang | 31 Mar 2026 suspected food poisoning (17 students across 2 schools; 1,850 total) | https://www.detik.com/sulsel/berita/d-8425711/mitra-mbg-di-enrekang-dampingi-17-siswa-diduga-keracunan-hingga-ke-rumah |
| 24 | Kabupaten Tana Toraja | SPPG Makale Batupapan 1 | SMPN 1 Makale | 3 Sep 2026 suspected food poisoning (150 students & teachers; suspended 30 days) | https://www.detik.com/sulsel/berita/d-8648151/sppg-di-tator-ditutup-30-hari-imbas-150-siswa-guru-smp-diduga-keracunan-mbg |
| 25 | Kabupaten Tana Toraja | SPPG Makale Batupapan 1 | SMPN 2 Makale | 3 Sep 2026 suspected food poisoning (150 students & teachers; suspended 30 days) | https://www.detik.com/sulsel/berita/d-8648151/sppg-di-tator-ditutup-30-hari-imbas-150-siswa-guru-smp-diduga-keracunan-mbg |
| 26 | Kabupaten Toraja Utara | SPPG Palawa’ Sesean | SMAN 3 Toraja Utara | 8 Oct 2026 suspected food poisoning (74 total: 68 students, 5 teachers, 1 staff; suspended) | https://www.detik.com/sulsel/berita/d-8701689/sppg-di-torut-ditutup-buntut-74-siswa-guru-diduga-keracunan-mbg |
| 27 | Kabupaten Toraja Utara | SPPG Palawa’ Sesean | SMPN 1 Sesean | Active beneficiary school requesting continuation (12 Oct 2026) | https://torajatimes.com/para-guru-dan-siswa-penerima-manfaat-dari-sppg-palawa-masih-butuhkan-mbg-dan-minta-program-mbg-jangan-dihentikan/ |
| 28 | Kabupaten Luwu Timur | SPPG Dapur Umum Yayasan Bowo Garuda Indonesia (Desa Ussu, Malili) | UPT SDN 233 Ussu | 130 students; 23 May 2025 (2,481 students across 12 schools) | https://tribratanews.polresluwutimur.id/pelaksanaan-program-makan-bergizi-gratis-mbg-di-kecamatan-malili-berjalan-lancar-dan-tepat-sasaran/ |
| 29 | Kabupaten Luwu Timur | SPPG Dapur Umum Yayasan Bowo Garuda Indonesia (Desa Ussu, Malili) | UPT SDN 238 Mallaulu | 632 students; 23 May 2025 (2,481 students across 12 schools) | https://tribratanews.polresluwutimur.id/pelaksanaan-program-makan-bergizi-gratis-mbg-di-kecamatan-malili-berjalan-lancar-dan-tepat-sasaran/ |
| 30 | Kabupaten Luwu Timur | SPPG Dapur Umum Yayasan Bowo Garuda Indonesia (Desa Ussu, Malili) | MIS Al-Muhajirin | 108 students incl. TK; 23 May 2025 (2,481 students across 12 schools) | https://tribratanews.polresluwutimur.id/pelaksanaan-program-makan-bergizi-gratis-mbg-di-kecamatan-malili-berjalan-lancar-dan-tepat-sasaran/ |
| 31 | Kabupaten Luwu Timur | SPPG Dapur Umum Yayasan Bowo Garuda Indonesia (Desa Ussu, Malili) | PPS Al-Hidayah | 73 students (MIS & MTs); 23 May 2025 (2,481 students across 12 schools) | https://tribratanews.polresluwutimur.id/pelaksanaan-program-makan-bergizi-gratis-mbg-di-kecamatan-malili-berjalan-lancar-dan-tepat-sasaran/ |
| 32 | Kabupaten Luwu Timur | SPPG Dapur Umum Yayasan Bowo Garuda Indonesia (Desa Ussu, Malili) | PPS Ittihad Al-Ummah | 155 students (MIS, MTs, MA); 23 May 2025 (2,481 students across 12 schools) | https://tribratanews.polresluwutimur.id/pelaksanaan-program-makan-bergizi-gratis-mbg-di-kecamatan-malili-berjalan-lancar-dan-tepat-sasaran/ |
| 33 | Kabupaten Luwu Timur | SPPG Dapur Umum Yayasan Bowo Garuda Indonesia (Desa Ussu, Malili) | SD IT Al-Fatih Malili | 110 students; 23 May 2025 (2,481 students across 12 schools) | https://tribratanews.polresluwutimur.id/pelaksanaan-program-makan-bergizi-gratis-mbg-di-kecamatan-malili-berjalan-lancar-dan-tepat-sasaran/ |
| 34 | Kabupaten Luwu Timur | SPPG Dapur Umum Yayasan Bowo Garuda Indonesia (Desa Ussu, Malili) | UPT SMPN 2 Malili | 303 students; 23 May 2025 (2,481 students across 12 schools) | https://tribratanews.polresluwutimur.id/pelaksanaan-program-makan-bergizi-gratis-mbg-di-kecamatan-malili-berjalan-lancar-dan-tepat-sasaran/ |
| 35 | Kabupaten Luwu Timur | SPPG Dapur Umum Yayasan Bowo Garuda Indonesia (Desa Ussu, Malili) | MAN Luwu Timur | 84 students; 23 May 2025 (2,481 students across 12 schools) | https://tribratanews.polresluwutimur.id/pelaksanaan-program-makan-bergizi-gratis-mbg-di-kecamatan-malili-berjalan-lancar-dan-tepat-sasaran/ |
| 36 | Kabupaten Luwu Timur | SPPG Dapur Umum Yayasan Bowo Garuda Indonesia (Desa Ussu, Malili) | SMKN 1 Malili | 594 students; 23 May 2025 (2,481 students across 12 schools) | https://tribratanews.polresluwutimur.id/pelaksanaan-program-makan-bergizi-gratis-mbg-di-kecamatan-malili-berjalan-lancar-dan-tepat-sasaran/ |
| 37 | Kabupaten Luwu Timur | SPPG Dapur Umum Yayasan Bowo Garuda Indonesia (Desa Ussu, Malili) | SMAN 12 Malili | 163 students; 23 May 2025 (2,481 students across 12 schools) | https://tribratanews.polresluwutimur.id/pelaksanaan-program-makan-bergizi-gratis-mbg-di-kecamatan-malili-berjalan-lancar-dan-tepat-sasaran/ |
| 38 | Kabupaten Luwu Timur | SPPG Dapur Umum Yayasan Bowo Garuda Indonesia (Desa Ussu, Malili) | TK Puncak Indah | 91 students; 23 May 2025 (2,481 students across 12 schools) | https://tribratanews.polresluwutimur.id/pelaksanaan-program-makan-bergizi-gratis-mbg-di-kecamatan-malili-berjalan-lancar-dan-tepat-sasaran/ |
| 39 | Kabupaten Luwu Timur | SPPG SDN 223 Balantang | SDN 223 Balantang | Temporarily halted due to raw-material/fuel blockade (‡) | https://sinyaltajam.com/dapur-mbg-kekurangan-bahan-baku-sppg-sdn-223-balantang-terhenti-siswa-diminta-bawa-bekal/ |
| 40 | Kabupaten Luwu Timur | SPPG Dapur Umum Yayasan Bowo Garuda Indonesia (Desa Ussu, Malili) | SDN 229 Waru | 102 students; 2 Jun 2025 (2,998 portions across 14 schools) | https://tribratanews.polresluwutimur.id/yayasan-bowo-garuda-indonesia-salurkan-ribuan-paket-makanan-bergizi-gratis-di-malili/ |
| 41 | Kabupaten Luwu Timur | SPPG Dapur Umum Yayasan Bowo Garuda Indonesia (Desa Ussu, Malili) | UPT SMPN 1 Malili | 382 students; 2 Jun 2025 (2,998 portions across 14 schools) | https://tribratanews.polresluwutimur.id/yayasan-bowo-garuda-indonesia-salurkan-ribuan-paket-makanan-bergizi-gratis-di-malili/ |
| 42 | Kabupaten Luwu Timur | SPPG Dapur Umum Yayasan Bowo Garuda Indonesia (Desa Ussu, Malili) | TK Ussu | 38 students; 2 Jun 2025 (2,998 portions across 14 schools) | https://tribratanews.polresluwutimur.id/yayasan-bowo-garuda-indonesia-salurkan-ribuan-paket-makanan-bergizi-gratis-di-malili/ |
| 43 | Kabupaten Pangkajene dan Kepulauan (Pangkep) | SPPG Tumampua (Kec. Pangkajene) | SMAN 1 Pangkep | 25 Aug 2025 launch (2,310 initial beneficiaries across SMAN 1 & SMPN 1 Pangkep) | https://pedomanrakyat.com/sppg-tumampua-resmi-beroperasi-langkah-nyata-pemkab-pangkep-lawan-stunting/ |
| 44 | Kabupaten Pangkajene dan Kepulauan (Pangkep) | SPPG Tumampua (Kec. Pangkajene) | SMPN 1 Pangkep | 25 Aug 2025 launch (2,310 initial beneficiaries across SMAN 1 & SMPN 1 Pangkep) | https://pedomanrakyat.com/sppg-tumampua-resmi-beroperasi-langkah-nyata-pemkab-pangkep-lawan-stunting/ |
| 45 | Kabupaten Toraja Utara | SPPG Pongtiku (Rantepao) | TK Kartika Rantepao | 20 Mar 2025 launch (3,115 packages/day across 6 schools) | https://pedomanrakyat.com/pastikan-kesiapan-pelaksanaan-mbg-bupati-toraja-utara-frederik-tinjau-sppg-pongtiku/ |
| 46 | Kabupaten Toraja Utara | SPPG Pongtiku (Rantepao) | SDN 1 Rantepao | 20 Mar 2025 launch (3,115 packages/day across 6 schools) | https://pedomanrakyat.com/pastikan-kesiapan-pelaksanaan-mbg-bupati-toraja-utara-frederik-tinjau-sppg-pongtiku/ |
| 47 | Kabupaten Toraja Utara | SPPG Pongtiku (Rantepao) | SD Kristen 5 Rantepao | 20 Mar 2025 launch (3,115 packages/day across 6 schools) | https://pedomanrakyat.com/pastikan-kesiapan-pelaksanaan-mbg-bupati-toraja-utara-frederik-tinjau-sppg-pongtiku/ |
| 48 | Kabupaten Toraja Utara | SPPG Pongtiku (Rantepao) | SDN 8 Rantepao | 20 Mar 2025 launch (3,115 packages/day across 6 schools) | https://pedomanrakyat.com/pastikan-kesiapan-pelaksanaan-mbg-bupati-toraja-utara-frederik-tinjau-sppg-pongtiku/ |
| 49 | Kabupaten Toraja Utara | SPPG Pongtiku (Rantepao) | SMA Kristen Rantepao | 20 Mar 2025 launch (3,115 packages/day across 6 schools) | https://pedomanrakyat.com/pastikan-kesiapan-pelaksanaan-mbg-bupati-toraja-utara-frederik-tinjau-sppg-pongtiku/ |
| 50 | Kabupaten Toraja Utara | SPPG Pongtiku (Rantepao) | SMA Katolik Rantepao | 20 Mar 2025 launch (3,115 packages/day across 6 schools) | https://pedomanrakyat.com/pastikan-kesiapan-pelaksanaan-mbg-bupati-toraja-utara-frederik-tinjau-sppg-pongtiku/ |
| 51 | Kabupaten Tana Toraja | SPPG Sillanan (Kec. Gandangbatu Sillanan) | TK Good News | 11 May 2026 launch (654 initial beneficiaries across 11 schools & 1 Posyandu) | https://kareba-toraja.com/anak-sekolah-di-gandangbatu-sillanan-mulai-nikmati-mbg |
| 52 | Kabupaten Tana Toraja | SPPG Sillanan (Kec. Gandangbatu Sillanan) | TK Negeri Pembina | 11 May 2026 launch (654 initial beneficiaries across 11 schools & 1 Posyandu) | https://kareba-toraja.com/anak-sekolah-di-gandangbatu-sillanan-mulai-nikmati-mbg |
| 53 | Kabupaten Tana Toraja | SPPG Sillanan (Kec. Gandangbatu Sillanan) | TK Meriba Sillanan | 11 May 2026 launch (654 initial beneficiaries across 11 schools & 1 Posyandu) | https://kareba-toraja.com/anak-sekolah-di-gandangbatu-sillanan-mulai-nikmati-mbg |
| 54 | Kabupaten Tana Toraja | SPPG Sillanan (Kec. Gandangbatu Sillanan) | SDN 6 Gandangbatu Sillanan | 11 May 2026 launch (654 initial beneficiaries across 11 schools & 1 Posyandu) | https://kareba-toraja.com/anak-sekolah-di-gandangbatu-sillanan-mulai-nikmati-mbg |
| 55 | Kabupaten Tana Toraja | SPPG Sillanan (Kec. Gandangbatu Sillanan) | SDN 10 Gandangbatu Sillanan | 11 May 2026 launch (654 initial beneficiaries across 11 schools & 1 Posyandu) | https://kareba-toraja.com/anak-sekolah-di-gandangbatu-sillanan-mulai-nikmati-mbg |
| 56 | Kabupaten Tana Toraja | SPPG Sillanan (Kec. Gandangbatu Sillanan) | SDN 13 Gandangbatu Sillanan | 11 May 2026 launch (654 initial beneficiaries across 11 schools & 1 Posyandu) | https://kareba-toraja.com/anak-sekolah-di-gandangbatu-sillanan-mulai-nikmati-mbg |
| 57 | Kabupaten Tana Toraja | SPPG Sillanan (Kec. Gandangbatu Sillanan) | SMPN 3 Gandangbatu Sillanan | 11 May 2026 launch (654 initial beneficiaries across 11 schools & 1 Posyandu) | https://kareba-toraja.com/anak-sekolah-di-gandangbatu-sillanan-mulai-nikmati-mbg |
| 58 | Kabupaten Tana Toraja | SPPG Sillanan (Kec. Gandangbatu Sillanan) | SMPN 4 Gandangbatu Sillanan | 11 May 2026 launch (654 initial beneficiaries across 11 schools & 1 Posyandu) | https://kareba-toraja.com/anak-sekolah-di-gandangbatu-sillanan-mulai-nikmati-mbg |
| 59 | Kabupaten Tana Toraja | SPPG Sillanan (Kec. Gandangbatu Sillanan) | SMP Advent Mebali | 11 May 2026 launch (654 initial beneficiaries across 11 schools & 1 Posyandu) | https://kareba-toraja.com/anak-sekolah-di-gandangbatu-sillanan-mulai-nikmati-mbg |
| 60 | Kabupaten Tana Toraja | SPPG Sillanan (Kec. Gandangbatu Sillanan) | SMA Advent Mebali | 11 May 2026 launch (654 initial beneficiaries across 11 schools & 1 Posyandu) | https://kareba-toraja.com/anak-sekolah-di-gandangbatu-sillanan-mulai-nikmati-mbg |
| 61 | Kabupaten Tana Toraja | SPPG Sillanan (Kec. Gandangbatu Sillanan) | SMK PGRI Mebali | 11 May 2026 launch (654 initial beneficiaries across 11 schools & 1 Posyandu) | https://kareba-toraja.com/anak-sekolah-di-gandangbatu-sillanan-mulai-nikmati-mbg |
| 62 | Kabupaten Tana Toraja | SPPG Batupapan 1 Makale (Yayasan Magnolia Champaca) | SMP Negeri 1 Makale | 4 Sep 2026 BGN temporary suspend following poisoning report | https://kareba-toraja.com/buntut-ratusan-siswa-diduga-keracunan-mbg-gmki-minta-bgn-cabut-kemitraan-yayasan-magnolia-champaca |
| 63 | Kabupaten Tana Toraja | SPPG Batupapan 1 Makale (Yayasan Magnolia Champaca) | SMP Negeri 2 Makale | 4 Sep 2026 BGN temporary suspend following poisoning report | https://kareba-toraja.com/buntut-ratusan-siswa-diduga-keracunan-mbg-gmki-minta-bgn-cabut-kemitraan-yayasan-magnolia-champaca |
| 64 | Kota Parepare | SPPG Kota Parepare (Jl. Bau Massepe, Kel. Lumpue) | TK Iskandar | 28 Jul 2025 Polsek Bacukiki patrol (3,488 portions/day) | https://insidennews.com/2025/07/28/dukung-program-makanan-bergizi-nasional-polsek-bacukiki-gelar-patroli-dialogis-di-posko-sppg-parepare |
| 65 | Kota Parepare | SPPG Kota Parepare (Jl. Bau Massepe, Kel. Lumpue) | SDN 28 Parepare | 28 Jul 2025 Polsek Bacukiki patrol (article writes 'SDN 28') | https://insidennews.com/2025/07/28/dukung-program-makanan-bergizi-nasional-polsek-bacukiki-gelar-patroli-dialogis-di-posko-sppg-parepare |
| 66 | Kota Parepare | SPPG Kota Parepare (Jl. Bau Massepe, Kel. Lumpue) | SMPN 5 Parepare | 28 Jul 2025 Polsek Bacukiki patrol (article writes 'SMPN 5') | https://insidennews.com/2025/07/28/dukung-program-makanan-bergizi-nasional-polsek-bacukiki-gelar-patroli-dialogis-di-posko-sppg-parepare |
| 67 | Kota Parepare | SPPG Kota Parepare (Jl. Bau Massepe, Kel. Lumpue) | SMAN 2 Parepare | 28 Jul 2025 Polsek Bacukiki patrol (article writes 'SMAN 2') | https://insidennews.com/2025/07/28/dukung-program-makanan-bergizi-nasional-polsek-bacukiki-gelar-patroli-dialogis-di-posko-sppg-parepare |
| 68 | Kota Parepare | SPPG Kota Parepare (Jl. Bau Massepe, Kel. Lumpue) | MAN 2 Parepare | 28 Jul 2025 Polsek Bacukiki patrol (3,488 portions/day) | https://insidennews.com/2025/07/28/dukung-program-makanan-bergizi-nasional-polsek-bacukiki-gelar-patroli-dialogis-di-posko-sppg-parepare |
| 69 | Kabupaten Bulukumba | SPPG Polres Bulukumba (Polsek Bulukumpa, Kel. Jawi-Jawi) | TK Pertiwi Bulukumpa | 19 Jan 2026 launch (953 portions week 1, target 2,253 students) | https://www.sulselsatu.com/2026/01/19/mertopolitan/aksi-kreatif-petugas-sppg-polres-bulukumba-antar-makan-bergizi-gratis-pakai-kostum-superhero.html |
| 70 | Kabupaten Bulukumba | SPPG Polres Bulukumba (Polsek Bulukumpa, Kel. Jawi-Jawi) | SMPN 14 Bulukumpa | 19 Jan 2026 launch (953 portions week 1, target 2,253 students) | https://www.sulselsatu.com/2026/01/19/mertopolitan/aksi-kreatif-petugas-sppg-polres-bulukumba-antar-makan-bergizi-gratis-pakai-kostum-superhero.html |
| 71 | Kabupaten Sidenreng Rappang | SPPG Watang Pulu (Desa Ciro-Ciroe) | SD Negeri 1 Arawa | 24 Feb 2025 kick-off visit (3,234 students across Kec. Watang Pulu) | https://pedomanrakyat.com/pemkab-sidrap-kick-off-program-mbg-sasar-sebanyak-3234-siswa-di-hari-pertama |
| 72 | Kota Makassar | SPPG Yasika Center (Kompleks Griya Ranggong, Manggala) | SMP Negeri 17 Makassar | 1,100 packages; 6 Jan 2025 day-1 launch (12 schools across 3 districts) | https://makassartoday.com/2025/01/06/hari-pertama-makan-bergizi-gratis-sasar-12-sekolah-di-makassar/ |
| 73 | Kota Makassar | SPPG Yasika Center (Kompleks Griya Ranggong, Manggala) | SMA Negeri 10 Makassar | 300 packages; 6 Jan 2025 day-1 launch | https://makassartoday.com/2025/01/06/hari-pertama-makan-bergizi-gratis-sasar-12-sekolah-di-makassar/ |
| 74 | Kota Makassar | SPPG Yasika Center (Kompleks Griya Ranggong, Manggala) | SD Inpres Kassi-Kassi | 400 packages; 6 Jan 2025 day-1 launch | https://makassartoday.com/2025/01/06/hari-pertama-makan-bergizi-gratis-sasar-12-sekolah-di-makassar/ |
| 75 | Kota Makassar | SPPG Yasika Center (Kompleks Griya Ranggong, Manggala) | SD Negeri Parinring | 400 packages; 6 Jan 2025 day-1 launch | https://makassartoday.com/2025/01/06/hari-pertama-makan-bergizi-gratis-sasar-12-sekolah-di-makassar/ |
| 76 | Kota Makassar | SPPG Yasika Center (Kompleks Griya Ranggong, Manggala) | SD Negeri Cendrawasih | 340 packages; 6 Jan 2025 day-1 launch | https://makassartoday.com/2025/01/06/hari-pertama-makan-bergizi-gratis-sasar-12-sekolah-di-makassar/ |
| 77 | Kota Makassar | SPPG Yasika Center (Kompleks Griya Ranggong, Manggala) | SD Inpres Sambung Jawa II | 292 packages; 6 Jan 2025 day-1 launch | https://makassartoday.com/2025/01/06/hari-pertama-makan-bergizi-gratis-sasar-12-sekolah-di-makassar/ |
| 78 | Kota Makassar | SPPG Yasika Center (Kompleks Griya Ranggong, Manggala) | SMP Negeri 1 Makassar | 1,417 packages; 6 Jan 2025 day-1 launch | https://makassartoday.com/2025/01/06/hari-pertama-makan-bergizi-gratis-sasar-12-sekolah-di-makassar/ |
| 79 | Kota Makassar | SPPG Yasika Center (Kompleks Griya Ranggong, Manggala) | SMA Negeri 3 Makassar | 6 Jan 2025 day-1 launch | https://makassartoday.com/2025/01/06/hari-pertama-makan-bergizi-gratis-sasar-12-sekolah-di-makassar/ |
| 80 | Kota Makassar | SPPG Yasika Center (Kompleks Griya Ranggong, Manggala) | KB-TKIT Wihdatul Ummah | 52 packages; 6 Jan 2025 day-1 launch | https://makassartoday.com/2025/01/06/hari-pertama-makan-bergizi-gratis-sasar-12-sekolah-di-makassar/ |
| 81 | Kota Makassar | SPPG Yasika Center (Kompleks Griya Ranggong, Manggala) | SD Inpres Tamajene | 293 packages; 6 Jan 2025 day-1 launch | https://makassartoday.com/2025/01/06/hari-pertama-makan-bergizi-gratis-sasar-12-sekolah-di-makassar/ |
| 82 | Kota Makassar | SPPG Yasika Center (Kompleks Griya Ranggong, Manggala) | SD Inpres Tamamaung IV | 286 packages; 6 Jan 2025 day-1 launch | https://makassartoday.com/2025/01/06/hari-pertama-makan-bergizi-gratis-sasar-12-sekolah-di-makassar/ |
| 83 | Kota Makassar | SPPG Yasika Center (Kompleks Griya Ranggong, Manggala) | SMP Negeri 23 Makassar | 976 packages; 6 Jan 2025 day-1 launch | https://makassartoday.com/2025/01/06/hari-pertama-makan-bergizi-gratis-sasar-12-sekolah-di-makassar/ |
| 84 | Kota Makassar | SPPG Rappocini 2 (Yayasan Prabu Jaya Berkarya Nusantara) | SMP Negeri 3 Makassar | 2 Jun 2025 Mayor inspection (max 3,500 beneficiaries across 2 schools) | https://pedomanrakyat.com/munafri-dapur-mbg-penuhi-standar-gizi-nasional-dan-dukung-pemberdayaan-lokal/ |
| 85 | Kota Makassar | SPPG Rappocini 2 (Yayasan Prabu Jaya Berkarya Nusantara) | SMA Negeri 2 Makassar | 2 Jun 2025 Mayor inspection (max 3,500 beneficiaries across 2 schools) | https://pedomanrakyat.com/munafri-dapur-mbg-penuhi-standar-gizi-nasional-dan-dukung-pemberdayaan-lokal/ |
| 86 | Kabupaten Toraja Utara | SPPG Limbong Toraja Utara | SMPN 1 Rantepao | 26 Mar 2026 milk distribution clarification | https://kareba-toraja.com/siswa-di-toraja-utara-terima-susu-tak-layak-konsumsi-sppg-limbong-toraja-utara-akui-ada-kesalahan-distribusi/ |
| 87 | Kabupaten Bone | SPPG Macege | SMAN 1 Watampone | 22 Jan 2026 menu clarification report | https://www.bonepos.com/2026/01/22/pengelola-sppg-bantah-sajikan-menu-mbg-basi-di-sman-1-bone |
| 88 | Kabupaten Jeneponto | SPPG Yayasan Naranu Bangun Bangsa (Binamu) | SMP Negeri 1 Binamu | 8 Jan 2025 launch (3,195 portions/day across PAUD–SMA/SMK + pregnant mothers); Principal Basri confirmed delivery | https://www.sulselsatu.com/2025/01/08/berita-utama/siswa-smp-negeri-1-binamu-jeneponto-antusias-terima-program-makan-siang-gratis-dari-presiden.html |
