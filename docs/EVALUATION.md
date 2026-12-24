# Evaluasi 24 Skenario & Uji Hipotesis H1–H4

> **Status: SEMENTARA (SA lama & tabel jarak lama).** Angka tabel pada dokumen ini berasal dari commit `57fb58d` dengan **SA lama** (`startTemperature = 50.0`, `endTemperature = 0.05`, `iterations = 20000`, tanpa gerakan tukar/swap). Jalankan ulang dengan `flutter test tool/evaluate_scenarios.dart` setelah matriks ORS final disetujui. *(Pada `wes` `1ed1473`–`f3d18fb`, aturan antrean dapur `1.000` porsi/jam dan `CookingPlan.allBeforeFirstRoute` sudah diterapkan — angka final akan diperbarui setelah evaluasi ulang.)*

## 1. Desain Evaluasi

Sebanyak **24 skenario** dijalankan masing-masing dengan **5 seed SA** (`[1, 2, 3, 4, 5]`):
- **SA (utama independen)**: Simulated Annealing dengan `buildRoutesCost` dari titik awal **k-means saja** (tidak di-seed dari B1 atau B3 agar perbandingan adil dan independen).
- **SA tanpa BN**: sama seperti SA, tetapi penalti risiko tinggi dari Bayesian Network dikeluarkan dari fungsi biaya (untuk menguji **H3**).
- **B1 (Greedy)**: *nearest-neighbour*. Pada `wes` `1ed1473`, B1 ikut memakai **antrean satu dapur (`1.000` porsi/jam — asumsi tim, tidak ada di proposal)** dan memasak rute bergantian **sebelum rute pertama dimuat** (`CookingPlan.allBeforeFirstRoute`). Versi literal proposal (*"semua masakan matang bersamaan"*) tetap dijalankan sebagai **uji tambahan**; aturan ini diubah **setelah melihat hasil awal** agar semua metode memakai batas dapur yang sama, sehingga **kedua versi wajib dilaporkan**.
- **B2 (SA jarak saja)**: SA dengan objektif jarak tempuh saja. Sama seperti B1, hasil utama evaluasi memakai **antrean satu dapur `1.000` porsi/jam** sebelum rute pertama dimuat, dengan versi literal proposal (*matang bersamaan*) sebagai **uji tambahan**. *(Aturan B2 di aplikasi masih menunggu izin Nicholas untuk disamakan dengan evaluasi.)*
- **B2 jadwal (pembanding transparan)**: rute B2 yang sama, tetapi dievaluasi dengan jadwal masak mundur per rute untuk memastikan selisih kinerja tidak semata-mata berasal dari penjadwalan.
- **B3 (Rute → Jadwal)**: SA rute dengan penalti muatan terlebih dahulu, baru kemudian jadwal masak mundur dihitung terpisah.

Komposisi 24 skenario:
1. **4 skenario dataset nyata (6 sekolah)**: `R1`–`R4`.
2. **15 skenario sintetis standar**: `S10`/`S15`/`S20` pada 5 seed dataset (`11, 22, 33, 42, 77`).
3. **5 skenario stres**: `Stress15-s42`, `Stress15-s77`, `Stress20-s42`, `Stress20-s77`, `Stress20-s99`.

> **Catatan metodologi:** Jika matriks OpenRouteService belum diambil ulang, data waktu tempuh masih menggunakan perkiraan Haversine (`roadFactor = 1.3`, `avgSpeedKmh = 25.0`).

## 2. Porsi Aman (%), Rata-rata 5 Seed SA

| # | Skenario | SA | B1 | B2 | B2 jadwal | B3 |
|---|---|---:|---:|---:|---:|---:|
| 1 | R1-Normal | 100.0 | 100.0 | 100.0 | 100.0 | 100.0 |
| 2 | R2-Macet-Telur | 100.0 | 100.0 | 100.0 | 100.0 | 100.0 |
| 3 | R3-2Kend-Ambient | 100.0 | 100.0 | 100.0 | 100.0 | 100.0 |
| 4 | R4-Kap1800 | 100.0 | 100.0 | 100.0 | 100.0 | 100.0 |
| 5 | S10-seed11 | 100.0 | 100.0 | 100.0 | 100.0 | 100.0 |
| 6 | S15-seed11 | 100.0 | 100.0 | 100.0 | 100.0 | 100.0 |
| 7 | S20-seed11 | 100.0 | 100.0 | 100.0 | 100.0 | 100.0 |
| 8 | S10-seed22 | 100.0 | 100.0 | 100.0 | 100.0 | 100.0 |
| 9 | S15-seed22 | 100.0 | 100.0 | 100.0 | 100.0 | 100.0 |
| 10 | S20-seed22 | 100.0 | 100.0 | 96.8 | 96.8 | 100.0 |
| 11 | S10-seed33 | 100.0 | 100.0 | 100.0 | 100.0 | 100.0 |
| 12 | S15-seed33 | 100.0 | 100.0 | 100.0 | 100.0 | 100.0 |
| 13 | S20-seed33 | 100.0 | 100.0 | 100.0 | 100.0 | 100.0 |
| 14 | S10-seed42 | 100.0 | 100.0 | 100.0 | 100.0 | 100.0 |
| 15 | S15-seed42 | 100.0 | 100.0 | 100.0 | 100.0 | 100.0 |
| 16 | S20-seed42 | 100.0 | 100.0 | 100.0 | 100.0 | 100.0 |
| 17 | S10-seed77 | 100.0 | 100.0 | 100.0 | 100.0 | 100.0 |
| 18 | S15-seed77 | 100.0 | 100.0 | 100.0 | 100.0 | 100.0 |
| 19 | S20-seed77 | 100.0 | 100.0 | 100.0 | 100.0 | 100.0 |
| 20 | Stress15-s42 | 100.0 | 18.5 | 47.6 | 58.6 | 67.4 |
| 21 | Stress15-s77 | 67.6 | 34.8 | 34.8 | 47.4 | 40.6 |
| 22 | Stress20-s42 | 100.0 | 16.6 | 41.2 | 63.9 | 60.5 |
| 23 | Stress20-s77 | 100.0 | 44.3 | 44.3 | 61.4 | 63.3 |
| 24 | Stress20-s99 | 71.6 | 44.6 | 50.0 | 54.0 | 59.5 |

## 3. Porsi Berisiko Tinggi, Jarak, Kelebihan Muatan, dan Waktu Hitung

| # | Skenario | Total porsi | Risiko SA | Risiko SA tanpa BN | km SA | km B3 | Lebih muatan SA | Lebih muatan B3 | ms SA terlama |
|---|---|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | R1-Normal | 1920 | 0 | 0 | 4.4 | 4.4 | 0 | 0 | 28 |
| 2 | R2-Macet-Telur | 1920 | 0 | 0 | 4.4 | 4.4 | 0 | 0 | 30 |
| 3 | R3-2Kend-Ambient | 1920 | 0 | 406 | 4.1 | 4.8 | 130 | 0 | 26 |
| 4 | R4-Kap1800 | 1920 | 0 | 0 | 3.0 | 3.0 | 0 | 0 | 28 |
| 5 | S10-seed11 | 2965 | 0 | 258 | 45.8 | 42.0 | 0 | 0 | 43 |
| 6 | S15-seed11 | 4302 | 0 | 790 | 47.6 | 36.9 | 1002 | 1002 | 63 |
| 7 | S20-seed11 | 5957 | 0 | 1441 | 48.5 | 45.5 | 2657 | 2657 | 82 |
| 8 | S10-seed22 | 2677 | 0 | 0 | 28.8 | 28.8 | 0 | 0 | 44 |
| 9 | S15-seed22 | 3864 | 0 | 0 | 46.7 | 46.0 | 0 | 0 | 65 |
| 10 | S20-seed22 | 5028 | 0 | 0 | 52.3 | 52.6 | 1728 | 1728 | 82 |
| 11 | S10-seed33 | 2197 | 0 | 0 | 29.1 | 29.1 | 0 | 0 | 43 |
| 12 | S15-seed33 | 3457 | 0 | 890 | 44.9 | 32.6 | 0 | 0 | 62 |
| 13 | S20-seed33 | 4935 | 0 | 495 | 44.9 | 44.7 | 1635 | 1635 | 84 |
| 14 | S10-seed42 | 2461 | 0 | 0 | 27.4 | 27.4 | 0 | 0 | 43 |
| 15 | S15-seed42 | 3400 | 0 | 0 | 69.6 | 69.6 | 102 | 102 | 67 |
| 16 | S20-seed42 | 4529 | 0 | 0 | 43.7 | 41.5 | 1229 | 1229 | 81 |
| 17 | S10-seed77 | 2592 | 0 | 0 | 33.8 | 33.8 | 0 | 0 | 43 |
| 18 | S15-seed77 | 3728 | 0 | 725 | 55.4 | 47.4 | 0 | 0 | 63 |
| 19 | S20-seed77 | 5190 | 0 | 549 | 59.4 | 52.9 | 1890 | 1890 | 91 |
| 20 | Stress15-s42 | 3400 | 267 | 1803 | 61.4 | 59.2 | 582 | 0 | 62 |
| 21 | Stress15-s77 | 3728 | 2429 | 1453 | 66.4 | 64.1 | 128 | 128 | 60 |
| 22 | Stress20-s42 | 4529 | 693 | 2793 | 66.0 | 59.8 | 984 | 329 | 80 |
| 23 | Stress20-s77 | 5190 | 1312 | 2814 | 89.3 | 52.9 | 1890 | 1890 | 80 |
| 24 | Stress20-s99 | 5752 | 3186 | 3186 | 53.8 | 54.7 | 1352 | 1352 | 78 |

## 4. Ringkasan Agregat (24 Skenario × 5 Seed, Sementara — SA Lama)

| Metrik | SA | SA tanpa BN | B1 | B2 | B2 jadwal | B3 |
|---|---:|---:|---:|---:|---:|---:|
| Total porsi tidak aman (rata-rata 5 seed) | 2845 | 1878 | 15054 | 12801 | 9811 | 9347 |
| Total porsi berisiko tinggi (rata-rata 5 seed) | 7887 | 17604 | — | — | — | — |
| Jarak rata-rata (km) | 43.0 | — | — | — | — | 39.1 |
| Waktu terlama satu kali SA | 91 ms (komputer uji, bukan ponsel) | — | — | — | — | — |

## 5. Kesimpulan Uji Hipotesis H1–H4 (Asli Proposal — Sementara, SA Lama)

- **H1 (Porsi aman metode utama lebih banyak dibanding B1 dan B2 di semua skenario): TIDAK TERBUKTI di semua skenario.**
  - SA vs B1: **5 unggul, 19 seri, 0 kalah** (`2845` vs `15054` total porsi tidak aman).
  - SA vs B2 (matang bersamaan): **6 unggul, 18 seri, 0 kalah** (`2845` vs `12801`).
  - SA vs B2 jadwal (pembanding transparan dengan jadwal masak mundur per rute): **6 unggul, 18 seri, 0 kalah** (`2845` vs `9811`).
  - Pada 19 skenario non-stres, hampir seluruh metode sudah mencapai `100.0%` aman (kecuali B2 pada `S20-seed22`: `96.8%`). SA tidak pernah kalah di skenario mana pun.

- **H2 (Metode utama unggul porsi aman dibanding B3 dengan trade-off jarak): TERBUKTI (sementara, SA lama).**
  - SA vs B3: **5 unggul, 19 seri, 0 kalah** (`2845` vs `9347` total porsi tidak aman).
  - Jarak rata-rata SA lebih panjang: **`43.0 km`** dibanding **`39.1 km`** pada B3 (trade-off wajar demi keamanan pangan).

- **H3 (Bayesian Network menurunkan porsi berisiko tinggi dibanding tanpa BN): TERBUKTI di sebagian besar kasus (sementara, SA lama).**
  - Skor per skenario: **11 unggul, 12 seri, 1 kalah** (`Stress15-s77`: `2429` dengan BN vs `1453` tanpa BN).
  - Total porsi berisiko tinggi turun dari **`17604`** (tanpa BN) menjadi **`7887`** (dengan BN), atau sekitar **55%**.

- **H4 (Waktu komputasi layak di ponsel): BELUM DIUKUR DI PONSEL.**
  - Satu kali SA paling lama **`91 ms`** pada komputer uji (Mac, skenario `S20-seed77`). Angka ini **bukan** pengukuran di perangkat ponsel fisik; uji H4 di ponsel harus dijalankan terpisah sebelum demo.

## 6. Kelemahan Penting & Tindak Lanjut (`Stress15-s77`)

- Total porsi **tidak aman** SA dengan Bayesian Network (`2845`) saat ini **lebih buruk** daripada SA tanpa BN (`1878`).
- Selisih tersebut berasal dari **`Stress15-s77`**, tempat SA lama (`startTemperature = 50.0`, hanya gerakan pindah satu sekolah) macet di solusi lokal dengan `67.6%` porsi aman dan `2429` porsi berisiko tinggi (vs `1453` tanpa BN).
- Uji awal di salinan sementara menunjukkan penambahan gerakan tukar (*swap*) dan suhu awal `500` mengatasi masalah ini pada 4 dari 5 seed. Penerapannya menunggu izin Wesley karena berada di `lib/scheduling/`.
