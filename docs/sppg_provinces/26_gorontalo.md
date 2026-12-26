# Province #26: Gorontalo — SPPG ↔ named school pairs

- **Unique `(SPPG, school)` pairs:** **16** (target ≥ 100: **not met** — Gorontalo is a small province with 6 regencies/cities, and most local/official HTTP 200 reports either omit the supplying SPPG name or publish aggregate school/student counts only)
- **Regencies / cities covered:** **4 / 6** with verified named `(SPPG, school)` pairs (**6 / 6** accounted for with live HTTP 200 operational evidence below)
- **Kitchens:** **9**
- **Verification:** Every cited URL returned HTTP 200 and was read directly in Python (no `wpr.py` / `probe.py`, no snippet-only rows, no guessed kitchen-to-school attribution).

## Caveats

- **(†) 0 rows:** none. Every row was verified directly against live HTTP 200 page text.
- **(‡) 2 rows:** the source implies the link rather than stating it in an active daily-distribution sentence (`SDN 6 Kabila` quoted as `"SDN 6"` in a late-delivery video report for `SPPG Dutohe Barat`; `SDN 04 Patilanggio` as grand-opening venue for `SPPG Patilanggio`).
- **Kota Gorontalo (0 named-SPPG rows — unnamed-kitchen HTTP 200 evidence):** Phase-1 MBG launched on **6 Jan 2025** across **14 named schools** totaling **2,882 students and 118 pregnant women** (`PAUD Al-Hijra`, `PAUD Al-Islah`, `TK Al-Hijra`, `TK Qurata Ayun`, `TK Kartika`, `TK Adhyaksa`/`Adhiyaksa`, `TK Al-Islah`, `SDN 74 Kota Tengah`, `SDN 77 Kota Tengah`, `SDN 78 Kota Tengah`, `SD Al-Islah`, `SMPN 3 Kota Gorontalo`, `SMPN 8 Kota Gorontalo`, `SMK Tridharma Kota Gorontalo`). Because none of the HTTP 200 sources name which specific SPPG supplies those 14 schools, they are excluded from the pairs table rather than attributed by guess:
  - https://rri.co.id/gorontalo/info-pemda/1238422/daftar-sekolah-penerima-makan-bergizi-gratis-di-kota-gorontalo (note: RRI text contains a typo printing `6/1/2024`; the `"SPPG Wumialo"` mention in the page is a `Baca juga` cross-link, not attribution)
  - https://dailypost.id/news/program-makan-bergizi-gratis-resmi-dimulai-14-sekolah-di-gorontalo-jadi-percontohan/
  - https://gorontalopost.co.id/2025/01/07/makan-bergizi-gratis-di-gorontalo-diawali-14-sekolah-jangkau-2-882-siswa/
  - https://ombudsman.go.id/perwakilan/news/r/pwkmedia--ombudsman-gorontalo-pantau-program-mbg-di-sekolah (monitoring at `SDN 77` and `SMPN 8 Kota Gorontalo`, 529 present students)
- **Kabupaten Boalemo (0 named-SPPG rows — aggregate & unnamed-kitchen HTTP 200 evidence):** Three active kitchens are documented: `SPPG Desa Piloliyanga` (2,973 beneficiaries, monitored 14 Oct 2025), `SPPG Desa Hungayonaa` (3,001 students, monitored 14 Oct 2025), and `SPPG Kecamatan Paguyaman` (3,000–4,000 portions/day capacity). In Kec. Tilamuta alone, 5,995 portions are distributed across 45 schools in 6 villages. Three named schools are confirmed as MBG recipients — `SDN 1 Tilamuta` (https://dinkes.gorontaloprov.go.id/guru-dan-siswa-sdn-1-tilamuta-apresiasi-program-makan-bergizi-gratis-menu-diharapkan-lebih-bervariasi/), `MTsN 1 Boalemo`, and `SDN 08 Tilamuta` (https://terasindo.id/program-makan-bergizi-gratis-mulai-jalan-di-boalemo-wabup-ingatkan-kritik-tak-dibawa-ke-medsos/) — but excluded from the pairs table because the reports do not specify which of Tilamuta's two kitchens (`Piloliyanga` vs. `Hungayonaa`) supplies each school. Also confirmed: https://dinkes.gorontaloprov.go.id/monitoring-dinas-kesehatan-beri-dampak-positif-dapur-sppg-boalemo-kini-lebih-bersih-dan-terstandar/ and https://dulohupa.id/mbg-di-boalemo-dievaluasi-lahmuddin-soroti-kualitas-makanan-dan-keamanan-pangan/.
- **Kabupaten Gorontalo (6 pairs, 2 kitchens):** `SPPG Hutuo` serves 17 schools (4 TK, 10 SDN, 2 SMP, 1 SMK; 3,120 beneficiaries), with 2 named in the monitoring report (`SDN 5 Hutuo`, `SMKN 1 Limboto`). `SPPG Hepuhulawa` lists all 4 schools with exact portion counts (1,001 total). Additionally, `SPPG 3T Desa Dulamayo Selatan` (Kec. Telaga Puncak) opened on 2 Oct 2026 targeting ~446 initial portions across unnamed TK/SD/SMP/SMA/B3 (https://berita.gorontaloprov.go.id/2026/10/02/sppg-3t-hadir-di-gorontalo-dulamayo-selatan-jadi-percontohan/).
- **Kabupaten Bone Bolango (6 pairs, 3 kitchens):** Additional HTTP 200 kitchen records without named schools include `SPPG Talulobutu Selatan` (Kec. Tapa, launched 4 Sep 2025, 3,400 target; https://berita.bonebolangokab.go.id/resmi-diluncurkan-sppg-pertama-di-bone-bolango-siap-layani-3-400-anak-didik/) and `SPPG Kelurahan Tumbihe` (Kec. Kabila, pre-op inspection 21 Jan 2026, planned 12 TK/PAUD/SD / 941 beneficiaries awaiting clean water; https://dprd.gorontaloprov.go.id/komisi-ii-dprd-provinsi-gorontalo-tinjau-kesiapan-dapur-sppg-mbg-di-bone-bolango/).
- **Kabupaten Pohuwato (3 pairs, 3 kitchens):** Additional active kitchens without named schools include `SPPG Marisa Utara` (Yayasan Nurul Ilmi, 1,858 portions, 13 Nov 2026 sidak noting IPAL issues and 17 kg/day leftover rice; https://go-pena.id/readmore/sidak-sppg-di-pohuwato-idah-syahidah-soroti-ipal-hingga-sisa-makanan-17-kilogram and https://habari.id/sisa-nasi-17-kg-sehari-wagub-idah-minta-sppg-di-marisa-evaluasi-menu-mbg/) and `SPPG Randangan` (Desa Motolohu, ~1,800 students, monitored 6 May 2026; https://bercak.id/layani-1-800-pelajar-sppg-randangan-dipantau-langsung-bupati-saipul/).
- **Kabupaten Gorontalo Utara (1 pair, 1 kitchen):** Additional HTTP 200 records include `SPPG Kwandang Leboto` (1,712 students across 26 unnamed schools + 1 SLB + 508 3B across 5 villages, 3 Nov 2026; https://gorontalo.antaranews.com/berita/433623/pengelola-sppg-gorontalo-utara-tingkatkan-mutu-pelayanan-mbg) and Feb 2025 RRI report noting only 1 active SPPG in Kec. Kwandang at that time (https://rri.co.id/gorontalo/makan-bergizi-gratis/1331896/program-mbg-di-gorut-baru-di-kecamatan-kwandang). `hulondalo.id` returned HTTP 403/404.
- **Province-wide compliance note:** BGN temporarily closed 16 (later reported as 25 in `hibata.id`) SPPGs across Gorontalo lacking adequate IPAL or SLHS (https://go-pena.id/readmore/bgn-tutup-16-sppg-di-gorontalo-wagub-idah-tidak-penuhi-standar-terutama-ipal-yang-layak-dan-slhs).
- **Other notes:** `lat`/`lng` are not geocoded.

## Summary by regency / city

| Regency / City | Pairs | Kitchens |
|---|---:|---:|
| Kota Gorontalo | 0 | 0 |
| Kabupaten Gorontalo | 6 | 2 |
| Kabupaten Bone Bolango | 6 | 3 |
| Kabupaten Boalemo | 0 | 0 |
| Kabupaten Pohuwato | 3 | 3 |
| Kabupaten Gorontalo Utara | 1 | 1 |
| **Total** | **16** | **9** |

## Pairs

| # | Regency / City | SPPG Name | School Served | Notes (portions / date / incident) | Source URL |
|---:|---|---|---|---|---|
| 1 | Kabupaten Gorontalo | SPPG Hutuo (Kec. Limboto) | SDN 5 Hutuo | 280 students; monitored by Gov. Gusnar Ismail on 31 Jul 2025 (part of 17 schools / 3,120 beneficiaries) | https://berita.gorontaloprov.go.id/2025/07/31/siswa-di-kabupaten-gorontalo-nikmati-program-mbg/ |
| 2 | Kabupaten Gorontalo | SPPG Hutuo (Kec. Limboto) | SMK Negeri 1 Limboto | 1,007 students; monitored by Gov. Gusnar Ismail on 31 Jul 2025 (part of 17 schools / 3,120 beneficiaries) | https://berita.gorontaloprov.go.id/2025/07/31/siswa-di-kabupaten-gorontalo-nikmati-program-mbg/ |
| 3 | Kabupaten Gorontalo | SPPG Hepuhulawa (Kec. Limboto) | PAUD Audut Lukmanul Hakim | 179 portions; launched 31 Oct 2025 by Wagub Idah Syahidah (total 1,001 portions across 4 schools) | https://infopublik.id/kategori/nusantara/945029/index.html |
| 4 | Kabupaten Gorontalo | SPPG Hepuhulawa (Kec. Limboto) | SDN 3 Limboto | 175 portions; launched 31 Oct 2025 by Wagub Idah Syahidah (total 1,001 portions across 4 schools) | https://infopublik.id/kategori/nusantara/945029/index.html |
| 5 | Kabupaten Gorontalo | SPPG Hepuhulawa (Kec. Limboto) | SDN 4 Limboto | 130 portions; launched 31 Oct 2025 by Wagub Idah Syahidah (total 1,001 portions across 4 schools) | https://infopublik.id/kategori/nusantara/945029/index.html |
| 6 | Kabupaten Gorontalo | SPPG Hepuhulawa (Kec. Limboto) | SMPN 1 Limboto | 517 portions; launched 31 Oct 2025 by Wagub Idah Syahidah (total 1,001 portions across 4 schools) | https://infopublik.id/kategori/nusantara/945029/index.html |
| 7 | Kabupaten Bone Bolango | SPPG Surya Mentari Muhammadiyah (Bulotalangi Timur) | SDN 1 Bulotalangi Timur | Day-1 distribution monitored by Wagub Idah Syahidah on 9 Feb 2026 | https://gorontalo.antaranews.com/berita/385490/wagub-gorontalo-pantau-distribusi-perdana-mbg-di-bone-bolango |
| 8 | Kabupaten Bone Bolango | SPPG Surya Mentari Muhammadiyah (Bulotalangi Timur) | SDN 2 Bulotalangi Timur | Day-1 distribution monitored by Wagub Idah Syahidah on 9 Feb 2026 | https://gorontalo.antaranews.com/berita/385490/wagub-gorontalo-pantau-distribusi-perdana-mbg-di-bone-bolango |
| 9 | Kabupaten Bone Bolango | SPPG Surya Mentari Muhammadiyah (Bulotalangi Timur) | TK Kartika | Day-1 distribution monitored by Wagub Idah Syahidah on 9 Feb 2026 | https://gorontalo.antaranews.com/berita/385490/wagub-gorontalo-pantau-distribusi-perdana-mbg-di-bone-bolango |
| 10 | Kabupaten Bone Bolango | SPPG Desa Tihu (Kec. Bone Pantai) | SDN 2 Bilungala | Distribution monitored by Wagub Idah Syahidah (2026; part of 999 beneficiaries incl. SD, TK, and 3B) | https://rri.co.id/gorontalo/makan-bergizi-gratis/2138652/wagub-tinjau-sppg-program-mbg-di-bone-pantai |
| 11 | Kabupaten Bone Bolango | SPPG Desa Tihu (Kec. Bone Pantai) | SDN 9 Bone Pantai | Active supplier; Kepala SPPG Alwin Karim responded to principal Nur Ikhlas Muhamad's menu complaint | https://www.antaranews.com/berita/5399162/wagub-gorontalo-minta-sppg-bersikap-profesional-dan-bertanggung-jawab |
| 12 | Kabupaten Bone Bolango | SPPG Dutohe Barat (Kec. Kabila, Yayasan Mentari Gizi Indonesia, TMK7LKU) | SDN 6 Kabila | Late delivery ~16:00 WITA on 8 Apr 2026 due to tempe supplier delay; video quotes "MBG SDN 6 dalam perjalanan" (‡) | https://hibata.id/kabar/duh-mbg-di-bone-bolango-dibagikan-sore-siswa-diminta-kembali-ke-sekolah/ |
| 13 | Kabupaten Pohuwato | SPPG Polri Polres Pohuwato | SMA Negeri 1 Marisa | First Ramadan MBG distribution on 23 Feb 2026 across all classes | https://sman1marisa.sch.id/perdana-sppg-polri-polres-pohuwato-salurkan-makanan-bergizi-gratis-kepada-siswa-sma-negeri-1-marisa/ |
| 14 | Kabupaten Pohuwato | SPPG Kecamatan Duhiadaa | SDN 07 Duhiadaa | MoU signed 3 Nov 2025 & symbolic handover by Bupati Saipul A. Mbuinga (~1,000 beneficiaries) | https://prokopim.pohuwatokab.go.id/berita/bacaberita/4816/program-makan-bergizi-gratis-resmi-dimulai-bupati-saipul-pastikan-kualitas-gizi-anak-terjaga |
| 15 | Kabupaten Pohuwato | SPPG Patilanggio | SDN 04 Patilanggio | Grand opening venue 15 Dec 2025 (period-1 target 937 beneficiaries across SMA/SMP/SD/TK) (‡) | https://prokopim.pohuwatokab.go.id/berita/bacaberita/4909/wabup-iwan-adam-resmikan-grand-opening-sppg-patilanggio-perkuat-program-makan-bergizi-gratis-di-pohuwato |
| 16 | Kabupaten Gorontalo Utara | SPPG Popalo (Kec. Anggrek) | SDN 16 Anggrek | Active daily rotating MBG menu for students in Kec. Anggrek | https://gorutnews.com/sppg-popalo-perkuat-asupan-gizi-siswa-sdn-16-anggrek-lewat-menu-mbg/ |
