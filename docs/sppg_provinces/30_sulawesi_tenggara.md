# Province #30: Sulawesi Tenggara — SPPG ↔ named school pairs

- **Unique `(SPPG, school)` pairs:** **194** (target ≥ 100: **met** — sourced directly from the official Sulawesi Tenggara Dikbud MBG data portal `data.mbgdikbudsultra.id` across 16 / 17 regencies and cities)
- **Regencies / cities covered:** **16 / 17** with verified named `(SPPG, school)` pairs (**17 / 17** accounted for with live HTTP 200 operational evidence below)
- **Kitchens:** **153** (normalized deduplicated count across portal shorthand variants; see caveats)
- **Verification:** Every cited URL returned HTTP 200 and was read directly in Python (no `wpr.py` / `probe.py`, no snippet-only rows, no guessed kitchen-to-school attribution).

## Caveats

- **(†) 0 rows:** none. Every row was verified directly against live HTTP 200 HTML tables on `data.mbgdikbudsultra.id`.
- **(‡) 8 rows:** source `SPPG` cell contains a foundation-only name (`YAYASAN ...`), administrative label (`Kel. ...`, `Kec. ...`, `Kecamatan ...`), or typo (`SPPD` instead of `SPPG`) rather than a standard `SPPG <name>` label. Exact source labels are preserved in the Notes column.
  - Kabupaten Konawe: `Kel. anggaberi kec. Anggaberi kab. Konawe` → `SLBN 2 KONAWE`
  - Kabupaten Kolaka: `SPPD KOLAKA pOMALAA DAWI-DAWI` → `SMAS MUHAMMADIYAH DAWI-DAWI`
  - Kabupaten Kolaka: `YAYASAN PELITA GENERASI NUSANTARA` → `SMK NEGERI 1 KOLAKA`
  - Kabupaten Bombana: `KECAMATAN RAROWATU UTARA` → `SMK NEGERI 01 BOMBANA`
  - Kabupaten Muna: `KEC. WAMPONIKI` → `SLBS ANUGRAH MATAHARI MUNA`
  - Kabupaten Muna: `YAYASAN PEDULI NURTURE NUSANTARA` → `SMKN 3MUNA`
  - Kabupaten Muna: `YAYASAN FAMI ESUL BARAKATI (#OPYSVY)` → `SMKS BINA BANGSA PARIGI`
  - Kabupaten Muna: `YAYASAN LAWOROGU` → `SMKS TEKNOLOGI MALIGANO`
- **Excluded non-kitchen rows (2 rows):** `data.mbgdikbudsultra.id` contains two entries where a person's name was entered in the `SPPG` column instead of a kitchen name; excluded from the pairs table:
  - Kota Kendari: `Fadil Irawan sejagad M` → `SMAS SEJAHTERA KENDARI` (https://data.mbgdikbudsultra.id/kota-kendari/)
  - Kota Baubau: `Randi Ikhwanul Rahman, S.Tr.Pi.` → `SLBS TAT TWAM ASI` (https://data.mbgdikbudsultra.id/kota-baubau/)
- **Kabupaten Konawe Utara (0 named pairs, 17/17 operational evidence):** the official portal page (`https://data.mbgdikbudsultra.id/kabupaten-konawe-utara/`) lists 4 schools with blank `SPPG` fields. Verified live HTTP 200 operational evidence exists for `SPPG Polres Konawe Utara` (Desa Hialu Utama, Kec. Wiwirano; Sidokkes food-safety inspection on 5 Aug 2026: https://kabarsultra.id/dukung-program-mbg-sidokkes-polres-konawe-utara-lakukan-pemeriksaan-keamanan-makanan-sebelum-distribusi/).
- **Portal note:** `data.mbgdikbudsultra.id` is the official Sulawesi Tenggara Education Office (Dikbud Sultra) MBG bank-data portal, publishing TablePress tables per regency/city (predominantly SMA/SMK/SLB and selected SD/SMP/TK). Student counts reflect the portal's `Total Siswa` column; exact original `SPPG` strings are preserved in Notes wherever normalized. No `lat`/`lng` geocoding is included.

## Summary by regency / city

| Regency / City | Pairs | Kitchens |
|---|---:|---:|
| Kota Kendari | 13 | 11 |
| Kota Baubau | 12 | 11 |
| Kabupaten Konawe | 13 | 9 |
| Kabupaten Konawe Selatan | 7 | 7 |
| Kabupaten Konawe Utara | 0 | 0 |
| Kabupaten Konawe Kepulauan | 1 | 1 |
| Kabupaten Kolaka | 9 | 8 |
| Kabupaten Kolaka Timur | 4 | 4 |
| Kabupaten Kolaka Utara | 8 | 7 |
| Kabupaten Bombana | 18 | 15 |
| Kabupaten Muna | 52 | 38 |
| Kabupaten Muna Barat | 8 | 5 |
| Kabupaten Buton | 5 | 4 |
| Kabupaten Buton Selatan | 12 | 10 |
| Kabupaten Buton Tengah | 14 | 12 |
| Kabupaten Buton Utara | 7 | 4 |
| Kabupaten Wakatobi | 11 | 7 |
| **Total** | **194** | **153** |

## Pairs

| # | Regency / City | SPPG Name | School Served | Notes (kecamatan / level / students / source label) | Source URL |
|---:|---|---|---|---|---|
| 1 | Kota Kendari | SPPG ALOLAMA | SDN 30 KENDARI | Kec. MANDONGA; SD; 755 students; source label: "ALOLAMA" | https://data.mbgdikbudsultra.id/kota-kendari/ |
| 2 | Kota Kendari | SPPG WAWANGGU 2 | SLB AKSARA CENTRE | Kec. KADIA; SLB; 36 students; source label: "WAWANGGU 2" | https://data.mbgdikbudsultra.id/kota-kendari/ |
| 3 | Kota Kendari | SPPG LEPO-LEPO 3 | SLBN 1 KENDARI | Kec. BARUGA; SLB; 78 students | https://data.mbgdikbudsultra.id/kota-kendari/ |
| 4 | Kota Kendari | SPPG Kendari Kadia bende 2 Ummusshabri | SLBN 2 Kendari | Kec. Kadia; SLB; 197 students | https://data.mbgdikbudsultra.id/kota-kendari/ |
| 5 | Kota Kendari | SPPG UMMUSHABRI | SLBS BF MANDARA KENDARI | Kec. KADIA; SLB; 126 students | https://data.mbgdikbudsultra.id/kota-kendari/ |
| 6 | Kota Kendari | SPPG Rahandouna 2 | SLBS KUSUMA BANGSA | Kec. Poasia; SLB; 32 students; source label: "Rahandouna 2" | https://data.mbgdikbudsultra.id/kota-kendari/ |
| 7 | Kota Kendari | SPPG KOTA KENDARI BARAT LAHUNDAPE 1 | SMA KARTIKA XX-2 KENDARI | Kec. KENDARI BARAT; SMA; 245 students | https://data.mbgdikbudsultra.id/kota-kendari/ |
| 8 | Kota Kendari | SPPG MANDONGA ALOLAMA | SMA OIKUMENE KENDARI | Kec. MANDONGA; SMA; 44 students | https://data.mbgdikbudsultra.id/kota-kendari/ |
| 9 | Kota Kendari | SPPG Anaiwoi | SMK Negeri 3 Kendari | Kec. Kadia; SMK; 727 students | https://data.mbgdikbudsultra.id/kota-kendari/ |
| 10 | Kota Kendari | SPPG KOTA KENDARI POASIA ANDUONOHU 1 | SMKN 4 KENDARI | Kec. Poasia; SMK; 1,134 students | https://data.mbgdikbudsultra.id/kota-kendari/ |
| 11 | Kota Kendari | SPPG Lepo - Lepo 3 | SMKN 5 Kendari | Kec. Baruga; SMK; 350 students; source label: "Lepo - Lepo 3" | https://data.mbgdikbudsultra.id/kota-kendari/ |
| 12 | Kota Kendari | SPPG KOTA KENDARI BARAT TIPULU | SMKN 7 KENDARI | Kec. KENDARI BARAT; SMK; 478 students | https://data.mbgdikbudsultra.id/kota-kendari/ |
| 13 | Kota Kendari | SPPG alolama | Smp kesehatan | Kec. Mandonga; SMP; 179 students; source label: "Sppg alolama" | https://data.mbgdikbudsultra.id/kota-kendari/ |
| 14 | Kota Baubau | SPPG Lea-Lea | SLBN 2 BAUBAU | Kec. LEA-LEA; SLB; 20 students | https://data.mbgdikbudsultra.id/kota-baubau/ |
| 15 | Kota Baubau | SPPG Kota Baubau Wolio Wangkanapi | SMA Negeri 1 Baubau | Kec. Wolio; SMA; 1,378 students | https://data.mbgdikbudsultra.id/kota-baubau/ |
| 16 | Kota Baubau | SPPG BETOAMBARI 1 1 | SMAN 3 BAUBAU | Kec. BETOAMBARI; SMA; 257 students | https://data.mbgdikbudsultra.id/kota-baubau/ |
| 17 | Kota Baubau | SPPG BAUBAU SORAWOLIO KAISABU BARU | SMKN 5 BAUBAU | Kec. SORAWOLIO; SMK; 100 students | https://data.mbgdikbudsultra.id/kota-baubau/ |
| 18 | Kota Baubau | SPPG 003 WOLIO | SLBS MURHUM | Kec. WOLIO; SLB; 18 students | https://data.mbgdikbudsultra.id/kota-baubau/ |
| 19 | Kota Baubau | SPPG BATARAGURU WOLIO 002 | SLBN 1 BAUBAU | Kec. KEC. BETOAMBARI; SLB; 79 students | https://data.mbgdikbudsultra.id/kota-baubau/ |
| 20 | Kota Baubau | SPPG LEA-LEA | SMA NEGERI 5 BAUBAU | Kec. BUNGI; SMA; 769 students | https://data.mbgdikbudsultra.id/kota-baubau/ |
| 21 | Kota Baubau | SPPG Baubau Bukit Wolio Indah | SMA Negeri 7 Baubau | Kec. Wolio; SMA; 297 students; source label: "Baubau Bukit Wolio Indah" | https://data.mbgdikbudsultra.id/kota-baubau/ |
| 22 | Kota Baubau | SPPG MURHUM TANGANAPADA 004 | SMKN 1 BAUBAU | Kec. MURHUM; SMK; 1,190 students | https://data.mbgdikbudsultra.id/kota-baubau/ |
| 23 | Kota Baubau | SPPG BAUBAU BETOAMBARI 01 | SMKN 2 Baubau | Kec. Betoambari; SMK; 902 students | https://data.mbgdikbudsultra.id/kota-baubau/ |
| 24 | Kota Baubau | SPPG MURHUM LAMANGGA 02 | SMKN 3 BAUBAU | Kec. MURHUM; SMK; 784 students; source label: "MURHUM LAMANGGA 02" | https://data.mbgdikbudsultra.id/kota-baubau/ |
| 25 | Kota Baubau | SPPG BAUBAU BUNGI WALIABUKU | SMKN 6 BAUBAU | Kec. BUNGI; SMK; 128 students | https://data.mbgdikbudsultra.id/kota-baubau/ |
| 26 | Kabupaten Konawe | SPPG LALOSABILA | SLB INALAHI | Kec. WAWOTOBI; 24 students; source label: "LALOSABILA" | https://data.mbgdikbudsultra.id/kabupaten-konawe/ |
| 27 | Kabupaten Konawe | SPPG LALOSABILA | SLBN 1 KONAWE | Kec. WAWOTOBI; 40 students; source label: "LALOSABILA" | https://data.mbgdikbudsultra.id/kabupaten-konawe/ |
| 28 | Kabupaten Konawe | SPPG Kel. anggaberi kec. Anggaberi kab. Konawe | SLBN 2 KONAWE | Kec. Anggaberi; 30 students; source label: "Kel. anggaberi kec. Anggaberi kab. Konawe"; (‡) | https://data.mbgdikbudsultra.id/kabupaten-konawe/ |
| 29 | Kabupaten Konawe | SPPG Konawe Anggaberi Anggaberi | SLBS ADIGUNA | Kec. ANGGABERI; 88 students | https://data.mbgdikbudsultra.id/kabupaten-konawe/ |
| 30 | Kabupaten Konawe | SPPG LALOSABILA | SLBS CAHAYA NUSANTARA | Kec. WAWOTOBI; 13 students; source label: "LALOSABILA" | https://data.mbgdikbudsultra.id/kabupaten-konawe/ |
| 31 | Kabupaten Konawe | SPPG Kec.Besulutu | SMA Negeri 1 Besulutu | Kec. Besulutu; 247 students | https://data.mbgdikbudsultra.id/kabupaten-konawe/ |
| 32 | Kabupaten Konawe | SPPG PADANGGUNI | SMA Negeri 1 Padangguni | Kec. Padangguni; 136 students | https://data.mbgdikbudsultra.id/kabupaten-konawe/ |
| 33 | Kabupaten Konawe | SPPG LALOSABILA 1 | SMAN 1 WAWOTOBI | Kec. WAWOTOBI; 1,047 students | https://data.mbgdikbudsultra.id/kabupaten-konawe/ |
| 34 | Kabupaten Konawe | SPPG Wonggeduku | SMK BASTREN MIFTAHUL HUDA | Kec. WONGGEDUKU; 26 students | https://data.mbgdikbudsultra.id/kabupaten-konawe/ |
| 35 | Kabupaten Konawe | SPPG KONAWE UNAAHA UNAAHA 2 | SMKN 2 KONAWE | Kec. Tongauna; 394 students | https://data.mbgdikbudsultra.id/kabupaten-konawe/ |
| 36 | Kabupaten Konawe | SPPG KONAWE ONEMBUTE SILEA | SMKN 3 KONAWE | Kec. ONEMBUTE; 41 students | https://data.mbgdikbudsultra.id/kabupaten-konawe/ |
| 37 | Kabupaten Konawe | SPPG WONGGEDUKU | SMKN 4 KONAWE | Kec. WONGGEDUKU; 223 students | https://data.mbgdikbudsultra.id/kabupaten-konawe/ |
| 38 | Kabupaten Konawe | SPPG LALOSABILA 01 | SMKNPP 5 KONAWE | Kec. WAWOTOBI; 106 students | https://data.mbgdikbudsultra.id/kabupaten-konawe/ |
| 39 | Kabupaten Konawe Selatan | SPPG KONAWE SELATAN PALANGGA WAWONGGURA | SLBS CHINTA SALSABILA | Kec. PALANGGA; 32 students | https://data.mbgdikbudsultra.id/kabupaten-konawe-selatan/ |
| 40 | Kabupaten Konawe Selatan | SPPG KONAWE SELATAN WOLASI | SMAN 13 KONAWE SELATAN | Kec. WOLASI; 277 students | https://data.mbgdikbudsultra.id/kabupaten-konawe-selatan/ |
| 41 | Kabupaten Konawe Selatan | SPPG DESA LANDIPO | SMK NEGERI 8 KONAWE SELATAN | Kec. MORAMO; 112 students | https://data.mbgdikbudsultra.id/kabupaten-konawe-selatan/ |
| 42 | Kabupaten Konawe Selatan | SPPG KONAWE SELATAN PALANGGA SELATAN KOEONO | SMKN 1 KONAWE SELATAN | Kec. PALANGGA SELATAN; 131 students | https://data.mbgdikbudsultra.id/kabupaten-konawe-selatan/ |
| 43 | Kabupaten Konawe Selatan | SPPG KONAWE SELATAN MORAMO LAMBOO | SMKN 6 KONAWE SELATAN | Kec. MORAMO; 136 students | https://data.mbgdikbudsultra.id/kabupaten-konawe-selatan/ |
| 44 | Kabupaten Konawe Selatan | SPPG Tinanggea Asingi | TK DHARMA WANITA | Kec. Tinanggea; 57 students | https://data.mbgdikbudsultra.id/kabupaten-konawe-selatan/ |
| 45 | Kabupaten Konawe Selatan | SPPG ANDOOLO BARAT DAN PIC SEKOLAH | TK Laloonaha | Kec. Andoolo Barat; 22 students | https://data.mbgdikbudsultra.id/kabupaten-konawe-selatan/ |
| 46 | Kabupaten Konawe Kepulauan | SPPG KONAWE KEPULAUAN WAWONII SELATAN | SMKN 2 KONAWE KEPULAUAN | Kec. Wawonii Selatan; 50 students | https://data.mbgdikbudsultra.id/kabupaten-konawe-kepulauan/ |
| 47 | Kabupaten Kolaka | SPPG KOLAKA BALANDETE | SMA NEGERI 1 KOLAKA | Kec. KOLAKA; SMA; 1,275 students | https://data.mbgdikbudsultra.id/kabupaten-kolaka/ |
| 48 | Kabupaten Kolaka | SPPG KOLAKA POMALAA DAWI-DAWI | SMA Negeri 1 Pomalaa | Kec. Kolaka; SMA; 608 students; source label: "KOLAKA POMALAA DAWI-DAWI" | https://data.mbgdikbudsultra.id/kabupaten-kolaka/ |
| 49 | Kabupaten Kolaka | SPPG WATUBANGGA 1 | SMA NEGERI 1 WATUBANGGA | Kec. WATUBANGGA; SMA; 544 students | https://data.mbgdikbudsultra.id/kabupaten-kolaka/ |
| 50 | Kabupaten Kolaka | SPPG WOLO 2 | SMAN 1 WOLO | Kec. WOLO; SMA; 330 students | https://data.mbgdikbudsultra.id/kabupaten-kolaka/ |
| 51 | Kabupaten Kolaka | SPPG KOLAKA WUNDULAKO KOWIOHA | SMAS IT NUR SYAMZAM | Kec. Wundulako; SMA; 121 students | https://data.mbgdikbudsultra.id/kabupaten-kolaka/ |
| 52 | Kabupaten Kolaka | SPPG KOLAKA pOMALAA DAWI-DAWI | SMAS MUHAMMADIYAH DAWI-DAWI | Kec. Pomalaa; SMA; 72 students; source label: "SPPD KOLAKA pOMALAA DAWI-DAWI"; (‡) | https://data.mbgdikbudsultra.id/kabupaten-kolaka/ |
| 53 | Kabupaten Kolaka | YAYASAN PELITA GENERASI NUSANTARA | SMK NEGERI 1 KOLAKA | Kec. kolaka; SMK; 760 students; (‡) | https://data.mbgdikbudsultra.id/kabupaten-kolaka/ |
| 54 | Kabupaten Kolaka | SPPG IWOIMENDAA | SMKN 11 KOLAKA | Kec. IWOIMENDAA; SMK; 154 students | https://data.mbgdikbudsultra.id/kabupaten-kolaka/ |
| 55 | Kabupaten Kolaka | SPPG KOLAKA WATUBANGGA GUNUNGSARI | SMKN 12Kolaka | Kec. Watubangga; SMK; 222 students | https://data.mbgdikbudsultra.id/kabupaten-kolaka/ |
| 56 | Kabupaten Kolaka Timur | SPPG Kolaka Timur Ladongi | SMA Negeri 2 Ladongi | Kec. Ladongi; SMA; 122 students | https://data.mbgdikbudsultra.id/kabupaten-kolaka-timur/ |
| 57 | Kabupaten Kolaka Timur | SPPG WELALA | SMAN 1 LADONGI | Kec. LADONGI; SMA; 786 students | https://data.mbgdikbudsultra.id/kabupaten-kolaka-timur/ |
| 58 | Kabupaten Kolaka Timur | SPPG Mowewe | SMAN 1 Mowewe | Kec. Mowewe; SMA; 341 students | https://data.mbgdikbudsultra.id/kabupaten-kolaka-timur/ |
| 59 | Kabupaten Kolaka Timur | SPPG WOIHA TIRAWUTA | SMKN 2 KOLAKA TIMUR | Kec. Tirawuta; SMK; 411 students | https://data.mbgdikbudsultra.id/kabupaten-kolaka-timur/ |
| 60 | Kabupaten Kolaka Utara | SPPG BATUPUTIH | SMA NEGERI 1 BATUPUTIH | Kec. Batu Putih; SMA; 472 students | https://data.mbgdikbudsultra.id/kabupaten-kolaka-utara/ |
| 61 | Kabupaten Kolaka Utara | SPPG SARAMBU | SMA NEGERI 1 POREHU | Kec. POREHU; SMA; 138 students | https://data.mbgdikbudsultra.id/kabupaten-kolaka-utara/ |
| 62 | Kabupaten Kolaka Utara | SPPG KATOI | SMAS H AGUSSALIM KATOI | Kec. KATOI; SMA; 66 students | https://data.mbgdikbudsultra.id/kabupaten-kolaka-utara/ |
| 63 | Kabupaten Kolaka Utara | SPPG Pakue Tenga | SMAS Muhammadiyah Pakue | Kec. Pakue Tengah; SMA; 45 students | https://data.mbgdikbudsultra.id/kabupaten-kolaka-utara/ |
| 64 | Kabupaten Kolaka Utara | SPPG PATOWONUA POLRES KOLAKA UTARA | SMK NEGERI 3 KOLAKA UTARA | Kec. LASUSUA; SMK; 456 students; source label: "PATOWONUA POLRES KOLAKA UTARA" | https://data.mbgdikbudsultra.id/kabupaten-kolaka-utara/ |
| 65 | Kabupaten Kolaka Utara | SPPG KATOI | SMKN 1 KOLAKA UTARA | Kec. Katoi; SMK; 137 students | https://data.mbgdikbudsultra.id/kabupaten-kolaka-utara/ |
| 66 | Kabupaten Kolaka Utara | SPPG ULU WAWO | SMKN 2 KOLAKA UTARA | Kec. WAWO; SMK; 166 students | https://data.mbgdikbudsultra.id/kabupaten-kolaka-utara/ |
| 67 | Kabupaten Kolaka Utara | SPPG WATUNOHU | SMKN 4 Kolaka Utara | Kec. Watunohu; SMK; 336 students | https://data.mbgdikbudsultra.id/kabupaten-kolaka-utara/ |
| 68 | Kabupaten Bombana | SPPG Rumbia | SMA NEGERI 03 BOMBANA | Kec. RUMBIA; 965 students; source label: "Rumbia" | https://data.mbgdikbudsultra.id/kabupaten-bombana/ |
| 69 | Kabupaten Bombana | SPPG Poleang Timur | SMA NEGERI 04 BOMBANA | Kec. Poleang Timur; 403 students; source label: "Poleang Timur" | https://data.mbgdikbudsultra.id/kabupaten-bombana/ |
| 70 | Kabupaten Bombana | SPPG POLEANG SELATAN | SMA NEGERI 07 BOMBANA | Kec. POLEANG SELATAN; 251 students | https://data.mbgdikbudsultra.id/kabupaten-bombana/ |
| 71 | Kabupaten Bombana | SPPG BOMBANA POLEANG UTARA TOBURI | SMA NEGERI 10 BOMBANA | Kec. POLEANG UTARA; 352 students | https://data.mbgdikbudsultra.id/kabupaten-bombana/ |
| 72 | Kabupaten Bombana | SPPG Lantari Jaya | SMA NEGERI 12 BOMBANA | Kec. LANTARI JAYA; 413 students | https://data.mbgdikbudsultra.id/kabupaten-bombana/ |
| 73 | Kabupaten Bombana | SPPG Bombana Poleang Barat Rakadua | SMA NEGERI O6 BOMBANA | Kec. POLEANG BARAT; 267 students | https://data.mbgdikbudsultra.id/kabupaten-bombana/ |
| 74 | Kabupaten Bombana | SPPG Dongkala Kabaena Timur | SMA Negerr 05 Bombana | Kec. Kabaena Timur; 359 students | https://data.mbgdikbudsultra.id/kabupaten-bombana/ |
| 75 | Kabupaten Bombana | SPPG Bombana Rumbia Tengah Lauru | SMA SWASTA ISLAM TERPADU ALWAHDAH BOMBANA | Kec. RUMBIA TENGAH; 73 students | https://data.mbgdikbudsultra.id/kabupaten-bombana/ |
| 76 | Kabupaten Bombana | SPPG Bombana Poleang Kastarib | SMAN 01 BOMBANA | Kec. Poleang; 345 students | https://data.mbgdikbudsultra.id/kabupaten-bombana/ |
| 77 | Kabupaten Bombana | SPPG Bombana Kabaena Barat Baliara | SMAN 02 Bombana | Kec. Kabaena Barat; 398 students; source label: "SPPG Bombana, Kabaena Barat, Baliara" | https://data.mbgdikbudsultra.id/kabupaten-bombana/ |
| 78 | Kabupaten Bombana | SPPG BOMBANA RAROWATU TAUBONTO | SMAN 11 BOMBANA | Kec. RAROWATU; 205 students; source label: "BOMBANA RAROWATU TAUBONTO" | https://data.mbgdikbudsultra.id/kabupaten-bombana/ |
| 79 | Kabupaten Bombana | SPPG Bombana Maraoleo Tajuncu | Sman 13 bombana | Kec. Mataoleo; 207 students | https://data.mbgdikbudsultra.id/kabupaten-bombana/ |
| 80 | Kabupaten Bombana | SPPG BOMBANA POLEANG UTARA TOBURI | SMAN 15 BOMBANA | Kec. POLEANG UTARA; 85 students | https://data.mbgdikbudsultra.id/kabupaten-bombana/ |
| 81 | Kabupaten Bombana | SPPG KECAMATAN RAROWATU UTARA | SMK NEGERI 01 BOMBANA | Kec. RAROWATU UTARA; 218 students; source label: "KECAMATAN RAROWATU UTARA"; (‡) | https://data.mbgdikbudsultra.id/kabupaten-bombana/ |
| 82 | Kabupaten Bombana | SPPG Bombana Rumbia Tengah Lauru | SMK Negeri 02 Bombana | Kec. Rumbia Tengah; 267 students; source label: "Bombana Rumbia Tengah Lauru" | https://data.mbgdikbudsultra.id/kabupaten-bombana/ |
| 83 | Kabupaten Bombana | SPPG Bombana Poleang Kasabolo | SMK Negeri 03 Bombana | Kec. Poleang; 259 students | https://data.mbgdikbudsultra.id/kabupaten-bombana/ |
| 84 | Kabupaten Bombana | SPPG KABAENA BARAT | SMK NEGERI 04 BOMBANA | Kec. KABAENA BARAT; 139 students | https://data.mbgdikbudsultra.id/kabupaten-bombana/ |
| 85 | Kabupaten Bombana | SPPG PoLeang Timur | SMK Negeri 05 Bombana | Kec. Poleang Timur; 90 students | https://data.mbgdikbudsultra.id/kabupaten-bombana/ |
| 86 | Kabupaten Muna | SPPG OE WAUNGKA | SEKOLAH MENENGAH KEJURUAN SWASTA WARUMBEI KABUPATEN MUNA | Kec. TONGKUNO SELATAN; 30 students | https://data.mbgdikbudsultra.id/kabupaten-muna/ |
| 87 | Kabupaten Muna | SPPG Sidodadi | SLB Permata Bunda | Kec. Batalaiworu; 33 students | https://data.mbgdikbudsultra.id/kabupaten-muna/ |
| 88 | Kabupaten Muna | MBG DESA LASUNAPA | SLB SAMATA KASIH | Kec. DURUKA; 29 students | https://data.mbgdikbudsultra.id/kabupaten-muna/ |
| 89 | Kabupaten Muna | SPPG MUNA WATOPUTE WALI | SLBN 1 MUNA | Kec. WATOPUTE; 19 students; source label: "SPPG MUNA, WATOPUTE WALI" | https://data.mbgdikbudsultra.id/kabupaten-muna/ |
| 90 | Kabupaten Muna | SPPG Muna Katobu Raha II | SLBS ABCD INSAN MANDIRI | Kec. KATOBU; 20 students | https://data.mbgdikbudsultra.id/kabupaten-muna/ |
| 91 | Kabupaten Muna | SPPG WATOPUTE | SLBS ABCD WATOPUTE | Kec. WATOPUTE; 47 students; source label: "WATOPUTE" | https://data.mbgdikbudsultra.id/kabupaten-muna/ |
| 92 | Kabupaten Muna | SPPG KABAWO | SLBS AMAL BHAKTI KABAWO | Kec. KABAWO; 21 students | https://data.mbgdikbudsultra.id/kabupaten-muna/ |
| 93 | Kabupaten Muna | SPPG KEC. WAMPONIKI | SLBS ANUGRAH MATAHARI MUNA | Kec. katobu; 26 students; source label: "KEC. WAMPONIKI"; (‡) | https://data.mbgdikbudsultra.id/kabupaten-muna/ |
| 94 | Kabupaten Muna | SPPG MUNA NAPABALANO NAPABALANO | SLBS PSDM TAMPO | Kec. NAPABALANO; 14 students | https://data.mbgdikbudsultra.id/kabupaten-muna/ |
| 95 | Kabupaten Muna | SPPG Muna Batalaiworu Wakorambu | SLBS QISWAH AN-NAFI | Kec. Batalaiworu; 24 students | https://data.mbgdikbudsultra.id/kabupaten-muna/ |
| 96 | Kabupaten Muna | SPPG Muna Batalaiworu Sidodadi | SLBS SEHATI | Kec. Batalaiworu; 28 students; source label: "Muna Batalaiworu Sidodadi" | https://data.mbgdikbudsultra.id/kabupaten-muna/ |
| 97 | Kabupaten Muna | SPPG NAPABALANO | SLBS TAMPO | Kec. NAPABALANO; 13 students | https://data.mbgdikbudsultra.id/kabupaten-muna/ |
| 98 | Kabupaten Muna | SPPG MUNA WATOPUTE WALI | SLBS THIMONINIGHO | Kec. WATOPUTE; 20 students | https://data.mbgdikbudsultra.id/kabupaten-muna/ |
| 99 | Kabupaten Muna | SPPG Muna Bone Oelongko | SMA Negeri 1 Bone | Kec. Bone; 328 students; source label: "Muna Bone Oelongko" | https://data.mbgdikbudsultra.id/kabupaten-muna/ |
| 100 | Kabupaten Muna | SPPG MUNA KABANGKA WAKOBALU AGUNG | SMA NEGERI 1 KABANGKA | Kec. KABANGKA; 368 students | https://data.mbgdikbudsultra.id/kabupaten-muna/ |
| 101 | Kabupaten Muna | SPPG MUNA KABAWO KONTUMERE | SMA NEGERI 1 KABAWO | Kec. KABAWO; 633 students | https://data.mbgdikbudsultra.id/kabupaten-muna/ |
| 102 | Kabupaten Muna | SPPG Muna Maligano | SMA negeri 1 maligano | Kec. Maligano; 300 students | https://data.mbgdikbudsultra.id/kabupaten-muna/ |
| 103 | Kabupaten Muna | SPPG MUNA MAROBO | SMA NEGERI 1 MAROBO | Kec. MAROBO; 163 students | https://data.mbgdikbudsultra.id/kabupaten-muna/ |
| 104 | Kabupaten Muna | SPPG Napabalano | Sma Negeri 1 Napabalano | Kec. Napabalano; 664 students | https://data.mbgdikbudsultra.id/kabupaten-muna/ |
| 105 | Kabupaten Muna | SPPG LATAMPU | SMA NEGERI 1 PARIGI | Kec. PARIGI; 334 students | https://data.mbgdikbudsultra.id/kabupaten-muna/ |
| 106 | Kabupaten Muna | SPPG WAKORUMBA SELATAN | SMA NEGERI 1 PASIR PUTIH | Kec. PASIR PUTIH; 340 students | https://data.mbgdikbudsultra.id/kabupaten-muna/ |
| 107 | Kabupaten Muna | SPPG Muna Batalaiworu Sidodadi | SMA Negeri 1 Raha | Kec. Batalaiworu; 1,264 students; source label: "Muna Batalaiworu Sidodadi" | https://data.mbgdikbudsultra.id/kabupaten-muna/ |
| 108 | Kabupaten Muna | SPPG Lahontohe | SMA Negeri 1 Tongkuno | Kec. Tongkuno; 500 students; source label: "Lahontohe" | https://data.mbgdikbudsultra.id/kabupaten-muna/ |
| 109 | Kabupaten Muna | SPPG MUNA WAKORUMBA SELATAN PURE | SMA NEGERI 1 WAKORUMBA SELATAN | Kec. Wakorumba Selatan; 220 students | https://data.mbgdikbudsultra.id/kabupaten-muna/ |
| 110 | Kabupaten Muna | SPPG Muna Watopute Wali | SMA Negeri 1 Watopute | Kec. Watopute; 337 students; source label: "Muna Watopute Wali" | https://data.mbgdikbudsultra.id/kabupaten-muna/ |
| 111 | Kabupaten Muna | SPPG WAKORAMBU | SMA NEGERI 4 RAHA | Kec. LASALEPA; 108 students; source label: "WAKORAMBU" | https://data.mbgdikbudsultra.id/kabupaten-muna/ |
| 112 | Kabupaten Muna | SPPG Muna Lohia Waara | SMA Negeri1 Loghia | Kec. Lohia; 476 students; source label: "Muna Lohia Waara" | https://data.mbgdikbudsultra.id/kabupaten-muna/ |
| 113 | Kabupaten Muna | SPPG MUNA DURUKA LASUNAPA | SMA SWASTA MUNA BAKTI | Kec. DURUKA; 106 students | https://data.mbgdikbudsultra.id/kabupaten-muna/ |
| 114 | Kabupaten Muna | SPPG MUNA KONTU KOWUNA KAFO FOO | SMAN 1 KONTUKOWUNA | Kec. KONTU KOWUNA; 147 students | https://data.mbgdikbudsultra.id/kabupaten-muna/ |
| 115 | Kabupaten Muna | SPPG MUNA KONTUNAGA MADODO | SMAN 1 KONTUNAGA | Kec. KONTUNAGA; 301 students; source label: "MUNA, KONTUNAGA MADODO" | https://data.mbgdikbudsultra.id/kabupaten-muna/ |
| 116 | Kabupaten Muna | SPPG Muna Tongkuno Selatan Watondo | SMAN 1 TONGKUNO SELATAN | Kec. Tongkuno Selatan; 91 students | https://data.mbgdikbudsultra.id/kabupaten-muna/ |
| 117 | Kabupaten Muna | SPPG Muna Watopute Wali | SMAN 2 Watopute | Kec. Watopute; 155 students | https://data.mbgdikbudsultra.id/kabupaten-muna/ |
| 118 | Kabupaten Muna | SPPG ANAK CERDAS BUMI ANOA KABUPATEN MUNA KECAMATAN NAPABALANO DESA PENTIRO | SMAN 3 RAHA | Kec. NAPABALANO; 83 students | https://data.mbgdikbudsultra.id/kabupaten-muna/ |
| 119 | Kabupaten Muna | MBG KELAPA RAHA 2 | SMAS IBNU ABBAS | Kec. KATOBU; 86 students | https://data.mbgdikbudsultra.id/kabupaten-muna/ |
| 120 | Kabupaten Muna | SPPG Muna Katobu Wamponiki | SMAS Muhammadiyah Raha | Kec. Katobu; 46 students | https://data.mbgdikbudsultra.id/kabupaten-muna/ |
| 121 | Kabupaten Muna | SPPG Muna Batalaiworu Wakorambu | SMAS NURUN NAHDLATAIN RAHA IBS | Kec. Batalaiworu; 46 students | https://data.mbgdikbudsultra.id/kabupaten-muna/ |
| 122 | Kabupaten Muna | SPPG KELURAHAN NAPABALANO | SMAS TAMPO | Kec. NAPABALANO; 57 students | https://data.mbgdikbudsultra.id/kabupaten-muna/ |
| 123 | Kabupaten Muna | SPPG DAPUR SUTOMO | SMAS USWATUN BAHARI | Kec. Duruka; 100 students | https://data.mbgdikbudsultra.id/kabupaten-muna/ |
| 124 | Kabupaten Muna | SPPG MUNA KABANGKA WAKOBALU AGUNG | SMK NEGERI 4 MUNA | Kec. Kabangka; 179 students | https://data.mbgdikbudsultra.id/kabupaten-muna/ |
| 125 | Kabupaten Muna | SPPG Muna Kontunaga Madodo | SMK NEGERI 7 MUNA | Kec. KONTUNAGA; 105 students; source label: "Muna Kontunaga Madodo" | https://data.mbgdikbudsultra.id/kabupaten-muna/ |
| 126 | Kabupaten Muna | SPPG WATOPUTE | SMK TUNAS BANGSA | Kec. Watopute; 74 students | https://data.mbgdikbudsultra.id/kabupaten-muna/ |
| 127 | Kabupaten Muna | SPPG Muna Katobu Wamponiki | SMKN 1 MUNA | Kec. KATOBU; 628 students; source label: "Sppg Muna Katobu Wamponiki" | https://data.mbgdikbudsultra.id/kabupaten-muna/ |
| 128 | Kabupaten Muna | SPPG MUNA KATOBU WATONEA | SMKN 2 MUNA | Kec. KATOBU; 535 students | https://data.mbgdikbudsultra.id/kabupaten-muna/ |
| 129 | Kabupaten Muna | YAYASAN PEDULI NURTURE NUSANTARA | SMKN 3MUNA | Kec. BATALAIWORU; 374 students; (‡) | https://data.mbgdikbudsultra.id/kabupaten-muna/ |
| 130 | Kabupaten Muna | SPPG MUNA TONGKUNO LAMORENDE | SMKN 6 MUNA | Kec. TONGKUNO; 534 students | https://data.mbgdikbudsultra.id/kabupaten-muna/ |
| 131 | Kabupaten Muna | YAYASAN FAMI ESUL BARAKATI (#OPYSVY) | SMKS BINA BANGSA PARIGI | Kec. KECAMATAN PARIGI; 23 students; (‡) | https://data.mbgdikbudsultra.id/kabupaten-muna/ |
| 132 | Kabupaten Muna | SPPG Muna Batalaiworu Sidodadi | SMKS KAMBAWUNA RAHA | Kec. LASALEPA; 39 students; source label: "Muna Batalaiworu Sidodadi" | https://data.mbgdikbudsultra.id/kabupaten-muna/ |
| 133 | Kabupaten Muna | SPPG Muna Watopute Wali | SMKS KAMBERA KAKUNI | Kec. Watopute; 17 students; source label: "Sppg Muna Watopute Wali" | https://data.mbgdikbudsultra.id/kabupaten-muna/ |
| 134 | Kabupaten Muna | SPPG Muna Batalaiworu Sidodadi | SMKS KARYA PERSADA | Kec. BATALAIWORU; 76 students | https://data.mbgdikbudsultra.id/kabupaten-muna/ |
| 135 | Kabupaten Muna | SPPG LAMORENDE | SMKS MANGUNTARA AL-FATTAH | Kec. TONGKUNO; 75 students | https://data.mbgdikbudsultra.id/kabupaten-muna/ |
| 136 | Kabupaten Muna | SPPG NAPABALANO | SMKS PELAYARAN KARYA PERSADA NAPABALANO | Kec. NAPABALANO; 90 students | https://data.mbgdikbudsultra.id/kabupaten-muna/ |
| 137 | Kabupaten Muna | YAYASAN LAWOROGU | SMKS TEKNOLOGI MALIGANO | Kec. KECAMATAN MALIGANO; 165 students; (‡) | https://data.mbgdikbudsultra.id/kabupaten-muna/ |
| 138 | Kabupaten Muna Barat | SPPG MUNA BARAT TIWORO KEPULAUAN WAUMERE | SLB NEGERI 1 MUNA BARAT | Kec. TIWORO KEPULAUAN; SLB; 36 students; source label: "MUNA BARAT TIWORO KEPULAUAN WAUMERE" | https://data.mbgdikbudsultra.id/kabupaten-muna-barat/ |
| 139 | Kabupaten Muna Barat | SPPG MUNA BARAT KUSAMBI-LAKAWOGHE | SLB SWASTA AL-KHAIRIYAH | Kec. Kusambi; SLB; 15 students | https://data.mbgdikbudsultra.id/kabupaten-muna-barat/ |
| 140 | Kabupaten Muna Barat | SPPG MUNA BARAT NAPANO KUSAMBI | SLBS TANGKUMAHO | Kec. NAPANO LUSANBI; SLB; 13 students; source label: "MUNA BARAT NAPANO KUSAMBI" | https://data.mbgdikbudsultra.id/kabupaten-muna-barat/ |
| 141 | Kabupaten Muna Barat | SPPG MUNA BARAT BARANGKA | SMAN 1 BARANGKA | Kec. BARANGKA; SMA; 342 students | https://data.mbgdikbudsultra.id/kabupaten-muna-barat/ |
| 142 | Kabupaten Muna Barat | SPPG Muna Barat Tiworo Kepulauan Waumere | SMAN 1 Tikep | Kec. Tikep; SMA; 563 students; source label: "Muna Barat Tiworo Kepulauan Waumere" | https://data.mbgdikbudsultra.id/kabupaten-muna-barat/ |
| 143 | Kabupaten Muna Barat | SPPG Muna Barat Wadaga Lasosodo | SMAN 1 WADAGA | Kec. WADAGA; SMA; 176 students | https://data.mbgdikbudsultra.id/kabupaten-muna-barat/ |
| 144 | Kabupaten Muna Barat | SPPG Muna Barat Kusambi Lakawoghe | SMAN 2 Kusambi | Kec. Kusambi; SMA; 158 students; source label: "Muna Barat Kusambi Lakawoghe" | https://data.mbgdikbudsultra.id/kabupaten-muna-barat/ |
| 145 | Kabupaten Muna Barat | SPPG Muna Barat Wadaga Lasosodo | SMKN 3 MUNA BARAT | Kec. WADAGA; SMK; 130 students | https://data.mbgdikbudsultra.id/kabupaten-muna-barat/ |
| 146 | Kabupaten Buton | SPPG LASALIMU SELATAN | SMA N 1 LASALIMU SELATAN | Kec. LASALIMU SELATAN; SMA; 291 students | https://data.mbgdikbudsultra.id/kabupaten-buton/ |
| 147 | Kabupaten Buton | SPPG GUNUNG JAYA SIOTAPINA | SMA NEGERI 2 SIOTAPINA | Kec. SIOTAPINA; SMA; 114 students | https://data.mbgdikbudsultra.id/kabupaten-buton/ |
| 148 | Kabupaten Buton | SPPG AWAINULU | SMA NEGERI 4 PASARWAJO | Kec. PASARWAJO; SMA; 181 students; source label: "AWAINULU" | https://data.mbgdikbudsultra.id/kabupaten-buton/ |
| 149 | Kabupaten Buton | SPPG POLRI POLRES BUTON | Smkn 2 buton | Kec. Pasarwajo; SMK; 343 students | https://data.mbgdikbudsultra.id/kabupaten-buton/ |
| 150 | Kabupaten Buton | SPPG GUNUNG JAYA SIOTAPINA | SMKN 8 BUTON | Kec. Siotapina; SMK; 82 students | https://data.mbgdikbudsultra.id/kabupaten-buton/ |
| 151 | Kabupaten Buton Selatan | SPPG BUTON SELATAN KADATUA MARAWALI | SMA NEGERI 1 KADATUA | Kec. KADATUA; 274 students | https://data.mbgdikbudsultra.id/kabupaten-buton-selatan/ |
| 152 | Kabupaten Buton Selatan | SPPG Buto Selatan Sampolawa Gunung Sejuk | SMA NEGERI 2 SAMPOLAWA | Kec. SAMPOLAWA; 148 students | https://data.mbgdikbudsultra.id/kabupaten-buton-selatan/ |
| 153 | Kabupaten Buton Selatan | SPPG Buton Selatan Lapandewa Gaya Baru | SMA Negeri 3 Lapandewa | Kec. Lapandewa; 240 students | https://data.mbgdikbudsultra.id/kabupaten-buton-selatan/ |
| 154 | Kabupaten Buton Selatan | SPPG BUTON SELATAN SAMPOLAWATODOMBULU | SMA NEGERI 4 SAMPOLAWA | Kec. SAMPOLAWA; 207 students | https://data.mbgdikbudsultra.id/kabupaten-buton-selatan/ |
| 155 | Kabupaten Buton Selatan | SPPG Gunung Sejuk | SMA NEGERI 5 SAMPOLAWA | Kec. SAMPOLAWA; 171 students | https://data.mbgdikbudsultra.id/kabupaten-buton-selatan/ |
| 156 | Kabupaten Buton Selatan | Dapur BATAUGA 01 Buton Selatan | SMAN 1 BATAUGA | Kec. BATAUGA; 515 students | https://data.mbgdikbudsultra.id/kabupaten-buton-selatan/ |
| 157 | Kabupaten Buton Selatan | SPPG Buton Selatan Sampolawa Todombulu | SMAN 1 SAMPOLAWA | Kec. SAMPOLAWA; 260 students; source label: "Buton Selatan, Sampolawa, Todombulu" | https://data.mbgdikbudsultra.id/kabupaten-buton-selatan/ |
| 158 | Kabupaten Buton Selatan | SPPG Buton Selatan Batauga Laompo | SMAN 3 Batauga | Kec. Batauga; 100 students; source label: "Buton Selatan Batauga Laompo" | https://data.mbgdikbudsultra.id/kabupaten-buton-selatan/ |
| 159 | Kabupaten Buton Selatan | SPPG BUTON SELATAN DAMPILWABGUNUNG SEJUK | SMAN 3 Sampolawa | Kec. Sampolawa; 178 students | https://data.mbgdikbudsultra.id/kabupaten-buton-selatan/ |
| 160 | Kabupaten Buton Selatan | SPPG BUTON SELATAN | SMAN 6 SAMPOLAWA | Kec. SAMPOLAWA; 76 students | https://data.mbgdikbudsultra.id/kabupaten-buton-selatan/ |
| 161 | Kabupaten Buton Selatan | SPPG Buton Selatan Batauga Laompo | SMK AL SAFITRI | Kec. Batauga; 146 students | https://data.mbgdikbudsultra.id/kabupaten-buton-selatan/ |
| 162 | Kabupaten Buton Selatan | SPPG Buton Selatan Sampolawa Todombulu | SMK Negeri 3 Buton Selatan | Kec. Sampolawa; 87 students; source label: "Buton Selatan Sampolawa Todombulu" | https://data.mbgdikbudsultra.id/kabupaten-buton-selatan/ |
| 163 | Kabupaten Buton Tengah | SPPG Buton Tengah Mawasangka-Tanailandu | SLBS NURUL FALAH | Kec. MAWASANGKA; 14 students; source label: "Buton Tengah Mawasangka-Tanailandu" | https://data.mbgdikbudsultra.id/kabupaten-buton-tengah/ |
| 164 | Kabupaten Buton Tengah | SPPG BUTON TENGAH TALAGA RAYA TALAGA SATU | SMA NEGERI 1 TALAGA RAYA | Kec. TALAGA RAYA; 316 students | https://data.mbgdikbudsultra.id/kabupaten-buton-tengah/ |
| 165 | Kabupaten Buton Tengah | SPPG LAKORUA KEC. MAWASANGKA TENGAH | SMA NEGERI 2 MAWASANGKA TENGAH | Kec. MAWASANGKA TENGAH; 171 students; source label: "LAKORUA, KEC. MAWASANGKA TENGAH" | https://data.mbgdikbudsultra.id/kabupaten-buton-tengah/ |
| 166 | Kabupaten Buton Tengah | SPPG BUTON TENGAH LAKUDO | SMA NEGERI 3 LAKUDO | Kec. LAKUDO; 134 students; source label: "BUTON TENGAH LAKUDO" | https://data.mbgdikbudsultra.id/kabupaten-buton-tengah/ |
| 167 | Kabupaten Buton Tengah | SPPG Lakudo Buton Tengah | SMA Negeri 4 Lakudo | Kec. Kec. Lakudo; 239 students | https://data.mbgdikbudsultra.id/kabupaten-buton-tengah/ |
| 168 | Kabupaten Buton Tengah | SPPG BUTON TENGAH LAKUDO MATAWINE | SMAN 1 LAKUDO | Kec. LAKUDO; 206 students | https://data.mbgdikbudsultra.id/kabupaten-buton-tengah/ |
| 169 | Kabupaten Buton Tengah | SPPG Buton Tengah Gu Rahia | SMAN 2 GU | Kec. Gu; 110 students | https://data.mbgdikbudsultra.id/kabupaten-buton-tengah/ |
| 170 | Kabupaten Buton Tengah | SPPG Wajo Gu | SMAN 2 Lakudo | Kec. Lakudo; 374 students | https://data.mbgdikbudsultra.id/kabupaten-buton-tengah/ |
| 171 | Kabupaten Buton Tengah | SPPG MAWASANGKA 3 | SMAN 2 MAWASANGKA | Kec. MAWASANGKA; 253 students; source label: "MAWASANGKA 3" | https://data.mbgdikbudsultra.id/kabupaten-buton-tengah/ |
| 172 | Kabupaten Buton Tengah | SPPG Polres Buteng Sangia WAMBULU Tolandona | SMAN1 Sangia Wambulu | Kec. Sangia Wanbulu; 104 students; source label: "Polres Buteng Sangia WAMBULU Tolandona" | https://data.mbgdikbudsultra.id/kabupaten-buton-tengah/ |
| 173 | Kabupaten Buton Tengah | SPPG Buton Tengah Mawasangka Tanailandu | SMKN 1 BUTON TENGAH | Kec. Mawasangka; 248 students | https://data.mbgdikbudsultra.id/kabupaten-buton-tengah/ |
| 174 | Kabupaten Buton Tengah | SPPG Buton Tengah Mawasangka Tengah Lanto | SMKN 2 BUTON TENGAH | Kec. MAWASANGKA TENGAH; 94 students | https://data.mbgdikbudsultra.id/kabupaten-buton-tengah/ |
| 175 | Kabupaten Buton Tengah | SPPG Buton Tengah Talaga Raya Talaga Satu | SMKN 3 Buton Tengah | Kec. Talaga Raya; 220 students | https://data.mbgdikbudsultra.id/kabupaten-buton-tengah/ |
| 176 | Kabupaten Buton Tengah | Dapur Lanto | SMKS PESRA AL-AMIN MAWASANGKA | Kec. Kec. Mawasangka Tengah; 58 students | https://data.mbgdikbudsultra.id/kabupaten-buton-tengah/ |
| 177 | Kabupaten Buton Utara | SPPG LAKONEA | SLBN 1 BUTON UTARA | Kec. KULISUSU; 37 students; source label: "LAKONEA" | https://data.mbgdikbudsultra.id/kabupaten-buton-utara/ |
| 178 | Kabupaten Buton Utara | SPPG LEMOEA | SLBS LANGKOLU | Kec. KULISUSU; 19 students | https://data.mbgdikbudsultra.id/kabupaten-buton-utara/ |
| 179 | Kabupaten Buton Utara | SPPG LAKONEA | SMA NEGERI 3 KULISUSU | Kec. KULISUSU; 177 students | https://data.mbgdikbudsultra.id/kabupaten-buton-utara/ |
| 180 | Kabupaten Buton Utara | SPPG LELAMO | SMAN 1 KULISUSU UTARA | Kec. KULISUSU UTARA; 228 students | https://data.mbgdikbudsultra.id/kabupaten-buton-utara/ |
| 181 | Kabupaten Buton Utara | SPPG Kulisusu Lemo Ea | SMAN 2 KULISUSU | Kec. KULISUSU; 330 students | https://data.mbgdikbudsultra.id/kabupaten-buton-utara/ |
| 182 | Kabupaten Buton Utara | SPPG Lelamo | SMAN 2 KULISUSU UTARA | Kec. KULISUSU UTARA; 107 students; source label: "Lelamo" | https://data.mbgdikbudsultra.id/kabupaten-buton-utara/ |
| 183 | Kabupaten Buton Utara | SPPG LELAMO | SMK Negeri 1 Buton Utara | Kec. Kulisusu Utara; 111 students | https://data.mbgdikbudsultra.id/kabupaten-buton-utara/ |
| 184 | Kabupaten Wakatobi | SPPG Wakatobi Wangi Wangi Selatan Mandati II | SLBN 1 Wakatobi | Kec. Wangi-Wangi Selatan; SLB; 34 students; source label: "Wakatobi Wangi Wangi Selatan Mandati II" | https://data.mbgdikbudsultra.id/kabupaten-wakatobi/ |
| 185 | Kabupaten Wakatobi | SPPG WAKATOBI WANGI-WANGI PONGO II | SMA NEGERI 1 WANGI-WANGI | Kec. WANGI-WANGI; SMA; 841 students | https://data.mbgdikbudsultra.id/kabupaten-wakatobi/ |
| 186 | Kabupaten Wakatobi | SPPG Wandoka Selatan | SMA NEGERI 6 WANGI-WANGI | Kec. WANGI-WANGI; SMA; 164 students | https://data.mbgdikbudsultra.id/kabupaten-wakatobi/ |
| 187 | Kabupaten Wakatobi | SPPG WAKATOBI KALEDUPA LEWUTO | SMAN 1 Kaledupa | Kec. Kaledupa; SMA; 320 students | https://data.mbgdikbudsultra.id/kabupaten-wakatobi/ |
| 188 | Kabupaten Wakatobi | SPPG TIMU Yayasan Pendidikan Ibnu Wa Wali | SMAN 2 TOMIA | Kec. TOMIA TIMUR; SMA; 289 students | https://data.mbgdikbudsultra.id/kabupaten-wakatobi/ |
| 189 | Kabupaten Wakatobi | SPPG WAKATOBI WANGI-WANGI SELATAN | SMAN 4 WANGI-WANGI | Kec. Wangi-Wangi Selatan; SMA; 206 students; source label: "SPPG WAKATOBI, WANGI-WANGI SELATAN" | https://data.mbgdikbudsultra.id/kabupaten-wakatobi/ |
| 190 | Kabupaten Wakatobi | SPPG PONGO | SMAN 5 WANGI WANGI | Kec. WANGI WANGI; SMA; 213 students | https://data.mbgdikbudsultra.id/kabupaten-wakatobi/ |
| 191 | Kabupaten Wakatobi | SPPG WANGI-WANGI PONGO II | SMAS PLUS BABUSSALAM | Kec. Wangi-Wangi Selatan; SMA; 39 students | https://data.mbgdikbudsultra.id/kabupaten-wakatobi/ |
| 192 | Kabupaten Wakatobi | SPPG Wakatobi Wangi-Wangi Selatan Mandati II | SMK Fortuna Wakatobi | Kec. Kecamatan Wangi-Wangi Selatan; SMK; 27 students; source label: "Wakatobi Wangi-Wangi Selatan Mandati II" | https://data.mbgdikbudsultra.id/kabupaten-wakatobi/ |
| 193 | Kabupaten Wakatobi | SPPG Wandoka Selatan | SMKN 1 Wakatobi | Kec. Wangi-Wangi; SMK; 129 students | https://data.mbgdikbudsultra.id/kabupaten-wakatobi/ |
| 194 | Kabupaten Wakatobi | SPPG Wandoka Selatan | SMKS UNGGULAN WAKATOBI | Kec. WANGI-WANGI; SMK; 30 students; source label: "Wandoka Selatan" | https://data.mbgdikbudsultra.id/kabupaten-wakatobi/ |
