# Evaluasi 24 Skenario & Uji Hipotesis H1–H4

Evaluasi dijalankan pada branch `main` (setelah integrasi commit `1d9c7a7`) menggunakan skrip reprodusibel [evaluate_scenarios.dart](../tool/evaluate_scenarios.dart) (`flutter test tool/evaluate_scenarios.dart`).

## 1. Desain Evaluasi

Sebanyak **24 skenario** dijalankan untuk membandingkan 5 varian metode:
- **Utama (multi-start)**: implementasi `ScenarioRunner` (SA dengan `buildRoutesCost` dari 3 titik awal: k-means, B1, dan B3).
- **Utama-KM (independen)**: SA dengan `buildRoutesCost` dari titik awal k-means saja (tanpa seeding dari B1/B3, untuk uji komparasi independen).
- **B1**: Greedy Nearest-Neighbour (`B1GreedyBaseline`).
- **B2**: SA jarak saja (`B2SaDistanceBaseline`).
- **B3**: Rute lalu jadwal dua tahap (`B3RouteThenScheduleBaseline`, jarak + penalti overload `5000 × overload/total`).

Komposisi 24 skenario:
1. **4 skenario dataset nyata SPPG Jemur Wonosari (6 sekolah)** (`R1`–`R4`): variasi kondisi normal, macet + menu telur/santan, 2 kendaraan + suhu ruang, dan kapasitas 1800.
2. **15 skenario sintetis standar** (`S10`/`S15`/`S20` pada 5 seed acak: `11, 22, 33, 42, 77`, radius 6 km, jam sajian default `[11:00, 11:30, 12:00]`): kombinasi kapasitas 1100/1500, lalu lintas normal/macet, menu normal/telur-santan, dan suhu hangat/ruang.
3. **5 skenario stres** (`Stress15`/`Stress20` pada seed `42, 77, 99`): rentang jam sajian lebih lebar (`09:00–13:00` atau `09:00–13:30`), macet, menu telur/santan, dan suhu ruang untuk menekan batas umur makanan (> 180 / > 240 menit).

## 2. Hasil Per Skenario

Format kolom metrik: `jarak (km) / overload (porsi) / tidak aman (porsi) / risiko tinggi (porsi)` (plus `kendaraan terpakai` dan `waktu (ms)` untuk Utama).

| # | Skenario | Dataset | Seed | Utama Cost | Utama-KM Cost | B1 Cost | B2 Cost | B3 Cost | Utama (km / ovl / uns / hi / veh / ms) | B1 (km / ovl / uns / hi) | B2 (km / ovl / uns / hi) | B3 (km / ovl / uns / hi) |
|---|---|---|---|---:|---:|---:|---:|---:|---|---|---|---|
| 1 | R1-Normal | Nyata 6 | 42 | 4.4 | 4.4 | 4.4 | 2138.1 | 4.4 | 4.4 / 0 / 0 / 0 / 2/3 / 102 | 4.4 / 0 / 0 / 0 | 2.7 / 820 / 0 / 0 | 4.4 / 0 / 0 / 0 |
| 2 | R2-Macet-Telur | Nyata 6 | 42 | 4.4 | 4.4 | 4.4 | 2138.1 | 4.4 | 4.4 / 0 / 0 / 0 / 2/3 / 86 | 4.4 / 0 / 0 / 0 | 2.7 / 820 / 0 / 0 | 4.4 / 0 / 0 / 0 |
| 3 | R3-2Kend-Ambient | Nyata 6 | 42 | 342.6 | 342.6 | 3962.8 | 14950.6 | 4692.3 | 4.1 / 130 / 0 / 0 / 2/2 / 79 | 4.4 / 0 / 0 / 380 | 2.7 / 820 / 0 / 1230 | 4.8 / 0 / 0 / 450 |
| 4 | R4-Kap1800 | Nyata 6 | 42 | 3.0 | 3.0 | 4.7 | 315.2 | 3.0 | 3.0 / 0 / 0 / 0 / 2/3 / 84 | 4.7 / 0 / 0 / 0 | 2.7 / 120 / 0 / 0 | 3.0 / 0 / 0 / 0 |
| 5 | S10-seed11 | Sintetis 10 | 11 | 43.4 | 45.0 | 2618.2 | 1115.5 | 5208.8 | 35.0 / 5 / 0 / 0 / 3/3 / 136 | 33.0 / 5 / 0 / 382 | 29.5 / 644 / 0 / 0 | 41.8 / 0 / 0 / 766 |
| 6 | S15-seed11 | Sintetis 15 | 11 | 1209.4 | 1214.3 | 15672.9 | 13093.1 | 4768.9 | 44.8 / 1002 / 0 / 0 / 3/3 / 192 | 62.7 / 1095 / 0 / 3084 | 36.3 / 2102 / 0 / 2283 | 43.2 / 1002 / 0 / 766 |
| 7 | S20-seed11 | Sintetis 20 | 11 | 2276.5 | 2276.5 | 11425.8 | 18756.7 | 4983.6 | 46.4 / 2657 / 0 / 0 / 3/3 / 250 | 54.3 / 2764 / 0 / 2696 | 47.7 / 4430 / 0 / 4465 | 44.0 / 2657 / 0 / 807 |
| 8 | S10-seed22 | Sintetis 10 | 22 | 28.8 | 28.8 | 31.7 | 625.3 | 28.8 | 28.8 / 0 / 0 / 0 / 3/3 / 138 | 31.7 / 0 / 0 / 0 | 29.5 / 319 / 0 / 0 | 28.8 / 0 / 0 / 0 |
| 9 | S15-seed22 | Sintetis 15 | 22 | 44.5 | 44.5 | 59.7 | 1155.7 | 45.8 | 44.5 / 0 / 0 / 0 / 3/3 / 203 | 59.7 / 0 / 0 / 0 | 37.7 / 864 / 0 / 0 | 45.8 / 0 / 0 / 0 |
| 10 | S20-seed22 | Sintetis 20 | 22 | 1769.5 | 1769.5 | 1862.8 | 2222.1 | 1769.7 | 51.2 / 1728 / 0 / 0 / 3/3 / 251 | 62.9 / 1810 / 0 / 0 | 48.2 / 2186 / 0 / 0 | 51.3 / 1728 / 0 / 0 |
| 11 | S10-seed33 | Sintetis 10 | 33 | 29.1 | 29.1 | 42.0 | 29.1 | 29.1 | 29.1 / 0 / 0 / 0 / 3/3 / 134 | 42.0 / 0 / 0 / 0 | 29.1 / 0 / 0 / 0 | 29.1 / 0 / 0 / 0 |
| 12 | S15-seed33 | Sintetis 15 | 33 | 44.0 | 44.0 | 5237.7 | 4290.5 | 5952.4 | 44.0 / 0 / 0 / 0 / 3/3 / 192 | 48.2 / 0 / 0 / 897 | 33.9 / 267 / 0 / 669 | 34.0 / 0 / 0 / 1023 |
| 13 | S20-seed33 | Sintetis 20 | 33 | 1700.2 | 1701.3 | 4121.0 | 12503.3 | 3316.9 | 43.6 / 1635 / 0 / 0 / 3/3 / 254 | 68.3 / 1656 / 0 / 586 | 41.3 / 2868 / 0 / 2358 | 43.4 / 1635 / 0 / 399 |
| 14 | S10-seed42 | Sintetis 10 | 42 | 27.4 | 27.4 | 43.7 | 27.4 | 27.4 | 27.4 / 0 / 0 / 0 / 3/3 / 132 | 43.7 / 0 / 0 / 0 | 27.4 / 0 / 0 / 0 | 27.4 / 0 / 0 / 0 |
| 15 | S15-seed42 | Sintetis 15 | 42 | 214.4 | 217.1 | 345.4 | 1285.0 | 217.1 | 67.4 / 100 / 0 / 0 / 3/3 / 192 | 55.7 / 197 / 0 / 0 | 38.0 / 848 / 0 / 0 | 70.0 / 100 / 0 / 0 |
| 16 | S20-seed42 | Sintetis 20 | 42 | 1398.8 | 1404.6 | 1598.9 | 2747.1 | 1405.0 | 42.0 / 1229 / 0 / 0 / 3/3 / 249 | 47.8 / 1405 / 0 / 0 | 45.6 / 2447 / 0 / 0 | 48.1 / 1229 / 0 / 0 |
| 17 | S10-seed77 | Sintetis 10 | 77 | 33.8 | 34.0 | 5947.4 | 33.8 | 34.0 | 33.8 / 0 / 0 / 0 / 3/3 / 131 | 36.9 / 0 / 0 / 766 | 33.8 / 0 / 0 / 0 | 34.0 / 0 / 0 / 0 |
| 18 | S15-seed77 | Sintetis 15 | 77 | 49.3 | 58.5 | 7418.1 | 2426.9 | 4158.2 | 49.3 / 0 / 0 / 0 / 3/3 / 194 | 57.6 / 0 / 0 / 1372 | 47.7 / 70 / 0 / 426 | 48.7 / 0 / 0 / 766 |
| 19 | S20-seed77 | Sintetis 20 | 77 | 1871.7 | 1879.0 | 13925.9 | 23991.0 | 3054.0 | 50.9 / 1890 / 0 / 0 / 3/3 / 251 | 72.3 / 1996 / 0 / 3096 | 50.7 / 4090 / 0 / 5190 | 50.2 / 1890 / 0 / 307 |
| 20 | Stress15-s42 | Sintetis 15 (Stres) | 42 | 1550.0 | 1550.0 | 55797.0 | 54538.0 | 44774.1 | 64.7 / 582 / 0 / 107 / 3/3 / 194 | 55.8 / 0 / 1351 / 2721 | 38.0 / 748 / 1348 / 2338 | 56.4 / 0 / 1031 / 2447 |
| 21 | Stress15-s77 | Sintetis 15 (Stres) | 77 | 45688.2 | 45688.2 | 50123.3 | 58542.1 | 85393.3 | 55.1 / 128 / 1209 / 2429 / 2/2 / 187 | 50.9 / 178 / 1372 / 2429 | 47.0 / 358 / 1677 / 2429 | 66.0 / 128 / 2429 / 3728 |
| 22 | Stress20-s42 | Sintetis 20 (Stres) | 42 | 1631.5 | 2264.4 | 59041.5 | 82694.1 | 51431.7 | 70.5 / 986 / 0 / 107 / 3/3 / 245 | 53.9 / 487 / 2046 / 3006 | 45.6 / 2147 / 2795 / 4204 | 59.5 / 329 / 1700 / 3051 |
| 23 | Stress20-s77 | Sintetis 20 (Stres) | 77 | 6962.9 | 6962.9 | 46642.7 | 79675.0 | 47304.5 | 86.2 / 1890 / 0 / 1312 / 3/3 / 245 | 72.3 / 1996 / 1576 / 3706 | 50.7 / 4090 / 2890 / 5190 | 50.2 / 1890 / 1780 / 2890 |
| 24 | Stress20-s99 | Sintetis 20 (Stres) | 99 | 40746.2 | 40746.2 | 65638.6 | 78528.2 | 62752.7 | 50.8 / 1352 / 1636 / 3186 / 2/2 / 246 | 59.6 / 1426 / 2765 / 4679 | 51.1 / 3552 / 3186 / 5752 | 54.5 / 1352 / 2754 / 3924 |

## 3. Ringkasan Agregat (24 Skenario)

> **Catatan metodologi:**
> - **Bukti utama independen** adalah **`Utama-KM`** (SA dari titik awal k-means saja). Varian **`Utama (multi-start)`** yang dipakai di aplikasi `ScenarioRunner` memulai SA dari rute `B1` dan `B3` selain k-means, sehingga **tidak independen** dan secara konstruksi tidak mungkin kalah dari `B1` atau `B3` (skor `0 kalah` pada `Utama` bukan bukti eksperimen).
> - **Rata-rata biaya** di seluruh 24 skenario sangat didominasi oleh **5 skenario stres** yang memicu penalti porsi tidak aman (`100000 × unsafe/total`), sehingga angka rata-rata harus dibaca bersama skor menang/seri/kalah per skenario.

| Metode | Rata-rata Biaya | Rata-rata Jarak (km) | Total Overload (porsi) | Total Tidak Aman (porsi) | Total Risiko Tinggi (porsi) | Rata-rata Waktu (ms) |
|---|---:|---:|---:|---:|---:|---:|
| **Utama-KM (independen — bukti utama)** | **4514.16** | 42.30 | 15309 | **2845** | **7286** | 60.9 |
| **Utama (multi-start, tidak independen)** | 4486.42 | 40.89 | 15314 | 2845 | 7141 | 182.0 |
| **B1 Greedy** | 14648.77 | 45.31 | 15015 | 9110 | 29800 | 0.1 |
| **B2 SA Jarak** | 19075.92 | **34.15** | 34610 | 11896 | 36534 | 12.0 |
| **B3 Rute→Jadwal** | 13806.67 | 39.30 | **13940** | 9694 | 21324 | 13.3 |

Skor menang / seri / kalah berdasarkan biaya total per skenario (24 skenario), dengan **`Utama-KM` sebagai bukti utama independen**:
- `Utama-KM` vs `B1`: **22 menang, 2 seri, 0 kalah** *(referensi non-independen `Utama`: 22 / 2 / 0)*
- `Utama-KM` vs `B2`: **21 menang, 2 seri, 1 kalah** — kalah tipis 0.2 km pada `S10-seed77` *(referensi `Utama`: 21 / 3 / 0)*
- `Utama-KM` vs `B3`: **16 menang, 8 seri, 0 kalah** *(referensi non-independen `Utama`: 18 / 6 / 0)*

## 4. Kesimpulan Uji Hipotesis H1–H4

- **H1 (Biaya total gabungan metode utama lebih rendah dari B1, B2, B3): TERBUKTI (berdasarkan uji independen `Utama-KM`).**
  Menggunakan varian independen `Utama-KM` sebagai bukti utama, rata-rata biaya **`4514.16`** jauh lebih rendah daripada `B3` (`13806.67`), `B1` (`14648.77`), dan `B2` (`19075.92`), dengan skor menang/seri/kalah **22/2/0 vs B1**, **21/2/1 vs B2**, dan **16/8/0 vs B3** (tanpa bergantung pada seeding dari baseline). Sebagai catatan, rata-rata biaya agregat sangat dipengaruhi 5 skenario stres yang membawa penalti `100000`, namun pola kemenangan `Utama-KM` tetap konsisten per skenario pada skala ≥ 10 sekolah maupun skenario kapasitas ketat (`R3`). Pada dataset nyata 6 sekolah dengan kapasitas cukup (`R1`, `R2`, `R4`), `Utama-KM`, `B1`, dan `B3` seri karena ruang solusi kecil. Varian `Utama` (multi-start, `4486.42`, skor 18/6/0 vs B3) dicatat sebagai implementasi aplikasi yang tidak independen karena di-seed dari `B1` dan `B3`.
- **H2 (Metode utama menurunkan porsi tidak aman dan risiko tinggi BN): TERBUKTI pada skenario berisiko.**
  Pada varian independen `Utama-KM` (identik untuk `unsafePortions` dengan `Utama`), total porsi tidak aman turun **~70.7%** vs B3 (`2845` vs `9694`) dan **~76.1%** vs B2 (`2845` vs `11896`), sementara total porsi risiko tinggi `Utama-KM` turun **~65.8%** vs B3 (`7286` vs `21324`; `Utama` `7141` atau ~66.5%). Catatan penting: pada 19 skenario dengan rentang jam sajian sempit (`11:00–12:00`), `unsafePortions` bernilai `0` untuk semua metode; keunggulan risiko di skenario standar terlihat pada `highRiskPortions` saat menu telur/santan + suhu ruang/hangat + macet, sedangkan `unsafePortions` baru terpicu pada 5 skenario stres dengan rentang jam sajian lebar.
- **H3 (Metode utama mengendalikan pelanggaran kapasitas): TERBUKTI SEBAGIAN.**
  `Utama-KM` (`15309`) dan `Utama` (`15314`) memangkas total overload **55.8%** dibanding `B2` (`34610`) dan menyamai `B3` pada hampir seluruh skenario non-stres. Namun, total overload-nya sedikit lebih tinggi daripada `B3` (`13940`) dan `B1` (`15015`) karena pada skenario stres (`Stress15-s42`, `Stress20-s42`, `R3`) fungsi biaya eksak sengaja menukar sedikit penalti overload (`5000 × overload/total`) untuk menghindari penalti porsi tidak aman (`100000 × unsafe/total`) atau risiko tinggi (`20000 × highRisk/total`) yang bobotnya jauh lebih besar.
- **H4 (Efisiensi jarak tempuh & waktu komputasi): TIDAK SEPENUHNYA TERBUKTI (trade-off wajar).**
  `Utama-KM` (`42.30 km`) dan `Utama` (`40.89 km`) lebih pendek dibanding `B1` (`45.31 km`), tetapi lebih panjang dibanding `B3` (`39.30 km`) dan `B2` (`34.15 km`) karena rute disesuaikan agar waktu simpan makanan aman dan kapasitas terpenuhi. Waktu komputasi rata-rata `Utama-KM` (`60.9 ms`) dan `Utama` multi-start (`182.0 ms`) lebih lambat daripada B1/B2/B3 (`0.1–13.3 ms`), namun masih di bawah 260 ms pada skala 20 sekolah sehingga tetap responsif untuk thread UI saat ini.
