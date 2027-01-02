# Evaluasi 24 Skenario & Uji Hipotesis H1–H4

> **Status: final untuk kode dan matriks di `wes` `817c1ba`, 2 Januari 2027.** H4 belum diukur di ponsel. Jalankan ulang dengan `flutter test tool/evaluate_scenarios.dart` (sekitar 30 detik). Dua kali dijalankan, semua angka sama persis kecuali waktu hitung.

## 1. Desain Evaluasi

Setiap skenario dijalankan dengan **5 seed SA** (1–5), lalu dirata-rata. SA memakai suhu awal 500, suhu akhir 0,05, 20.000 iterasi, serta gerakan tukar dan pindah dengan peluang 50:50.

| Kode | Metode |
|---|---|
| **SA** | Metode utama. Mulai dari k-means saja, tidak memakai rute B1 atau B3, supaya perbandingannya independen |
| **SA tanpa BN** | Sama seperti SA, tetapi penalti risiko Bayesian Network dikeluarkan dari biaya (untuk H3) |
| **B1** | Greedy, sekolah terdekat. Semua rute selesai dimasak sebelum rute pertama dimuat |
| **B2** | SA dengan biaya jarak saja. Aturan masaknya sama dengan B1 |
| **B3** | SA dengan biaya jarak dan muatan, lalu jadwal masak mundur |
| **B2 jadwal** | Uji tambahan: rute B2 dengan jadwal masak mundur |
| **B1 / B2 sekaligus** | Uji tambahan: bunyi harfiah proposal, semua masakan matang bersamaan tanpa batas kecepatan dapur |

Skenario:

1. **4 skenario 6 sekolah (R1–R4)**: lokasi SPPG Jemur Wonosari, porsi per sekolah estimasi. Waktu tempuh dari jalur terpendek antara OpenRouteService dan OSRM untuk tiap pasangan lokasi.
2. **15 skenario sintetis standar**: 10, 15, dan 20 sekolah pada 5 seed data, waktu tempuh perkiraan Haversine.
3. **5 skenario stres**: sintetis, dengan jam makan yang lebih renggang, macet, menu berisiko, dan suhu ruang.

> **Aturan dapur adalah asumsi tim dan dipilih setelah melihat hasil awal.** SA, B1, B2, B3, dan B2 jadwal memakai satu dapur yang memasak rute bergantian dengan kecepatan 1.000 porsi/jam. Angka ini tidak ada di proposal. Karena aturan ini memperbesar selisih SA dengan B1 dan B2, hasil versi harfiah proposal wajib dilaporkan bersama hasil utama. Versi harfiah tidak dibatasi kecepatan dapur, sedangkan SA dibatasi.

## 2. Porsi Aman (%), Rata-rata 5 Seed SA

| # | Skenario | SA | B1 | B2 | B3 | B2 jadwal | B1 sekaligus | B2 sekaligus |
|---|---|---:|---:|---:|---:|---:|---:|---:|
| 1 | R1-Normal | 100.0 | 100.0 | 100.0 | 100.0 | 100.0 | 100.0 | 100.0 |
| 2 | R2-Macet-Telur | 100.0 | 100.0 | 100.0 | 100.0 | 100.0 | 100.0 | 100.0 |
| 3 | R3-2Kend-Ambient | 100.0 | 100.0 | 100.0 | 100.0 | 100.0 | 100.0 | 100.0 |
| 4 | R4-Kap1800 | 100.0 | 100.0 | 100.0 | 100.0 | 100.0 | 100.0 | 100.0 |
| 5 | S10-seed11 | 100.0 | 78.2 | 94.0 | 100.0 | 100.0 | 100.0 | 100.0 |
| 6 | S15-seed11 | 100.0 | 51.0 | 61.0 | 89.8 | 100.0 | 100.0 | 100.0 |
| 7 | S20-seed11 | 100.0 | 64.9 | 67.9 | 76.3 | 73.2 | 100.0 | 100.0 |
| 8 | S10-seed22 | 100.0 | 100.0 | 93.1 | 100.0 | 93.1 | 100.0 | 100.0 |
| 9 | S15-seed22 | 100.0 | 63.3 | 93.3 | 98.8 | 100.0 | 100.0 | 100.0 |
| 10 | S20-seed22 | 100.0 | 57.9 | 61.6 | 71.5 | 78.1 | 100.0 | 96.8 |
| 11 | S10-seed33 | 100.0 | 100.0 | 100.0 | 100.0 | 100.0 | 100.0 | 100.0 |
| 12 | S15-seed33 | 100.0 | 93.4 | 85.6 | 96.6 | 97.9 | 100.0 | 100.0 |
| 13 | S20-seed33 | 100.0 | 55.8 | 83.7 | 76.9 | 82.8 | 100.0 | 100.0 |
| 14 | S10-seed42 | 100.0 | 82.2 | 100.0 | 100.0 | 100.0 | 100.0 | 100.0 |
| 15 | S15-seed42 | 100.0 | 74.6 | 86.6 | 100.0 | 100.0 | 100.0 | 100.0 |
| 16 | S20-seed42 | 100.0 | 55.3 | 58.7 | 79.2 | 81.8 | 100.0 | 100.0 |
| 17 | S10-seed77 | 100.0 | 100.0 | 100.0 | 100.0 | 100.0 | 100.0 | 100.0 |
| 18 | S15-seed77 | 100.0 | 84.2 | 83.6 | 96.7 | 97.8 | 100.0 | 100.0 |
| 19 | S20-seed77 | 100.0 | 59.7 | 70.9 | 78.5 | 90.9 | 100.0 | 100.0 |
| 20 | Stress15-s42 | 100.0 | 18.5 | 30.7 | 62.4 | 58.5 | 18.5 | 47.6 |
| 21 | Stress15-s77 | 100.0 | 34.8 | 34.8 | 56.7 | 38.4 | 34.8 | 34.8 |
| 22 | Stress20-s42 | 100.0 | 12.1 | 25.1 | 49.1 | 46.9 | 16.6 | 41.2 |
| 23 | Stress20-s77 | 100.0 | 31.3 | 28.8 | 46.3 | 50.6 | 44.3 | 44.3 |
| 24 | Stress20-s99 | 71.6 | 26.0 | 23.0 | 31.3 | 51.4 | 44.6 | 44.6 |

## 3. Porsi Berisiko Tinggi, Jarak, Kelebihan Muatan, dan Waktu Hitung

| # | Skenario | Total porsi | Risiko SA | Risiko SA tanpa BN | km SA | km B3 | Lebih muatan SA | Lebih muatan B3 | ms SA terlama |
|---|---|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | R1-Normal | 1920 | 0 | 0 | 8.0 | 8.0 | 0 | 0 | 32 |
| 2 | R2-Macet-Telur | 1920 | 0 | 0 | 8.0 | 8.0 | 0 | 0 | 32 |
| 3 | R3-2Kend-Ambient | 1920 | 0 | 850 | 6.9 | 8.2 | 130 | 0 | 29 |
| 4 | R4-Kap1800 | 1920 | 0 | 0 | 5.2 | 5.2 | 0 | 0 | 31 |
| 5 | S10-seed11 | 2965 | 93 | 1439 | 45.2 | 37.0 | 51 | 0 | 49 |
| 6 | S15-seed11 | 4302 | 1440 | 1975 | 53.3 | 38.2 | 1051 | 1002 | 69 |
| 7 | S20-seed11 | 5957 | 2666 | 3549 | 76.0 | 46.4 | 2657 | 2657 | 87 |
| 8 | S10-seed22 | 2677 | 0 | 0 | 29.2 | 28.8 | 0 | 0 | 48 |
| 9 | S15-seed22 | 3864 | 0 | 0 | 45.9 | 46.2 | 0 | 0 | 71 |
| 10 | S20-seed22 | 5028 | 0 | 0 | 59.7 | 53.7 | 1728 | 1728 | 85 |
| 11 | S10-seed33 | 2197 | 0 | 915 | 37.7 | 29.6 | 0 | 0 | 48 |
| 12 | S15-seed33 | 3457 | 975 | 2022 | 63.4 | 34.7 | 34 | 0 | 68 |
| 13 | S20-seed33 | 4935 | 1999 | 3203 | 76.3 | 44.9 | 1719 | 1635 | 180 |
| 14 | S10-seed42 | 2461 | 0 | 0 | 27.4 | 27.4 | 0 | 0 | 55 |
| 15 | S15-seed42 | 3400 | 0 | 0 | 45.9 | 46.9 | 100 | 100 | 82 |
| 16 | S20-seed42 | 4529 | 0 | 0 | 50.6 | 44.7 | 1229 | 1229 | 100 |
| 17 | S10-seed77 | 2592 | 0 | 635 | 39.4 | 33.8 | 0 | 0 | 49 |
| 18 | S15-seed77 | 3728 | 1191 | 2160 | 63.1 | 47.2 | 0 | 0 | 70 |
| 19 | S20-seed77 | 5190 | 2229 | 3261 | 75.6 | 50.8 | 1890 | 1890 | 107 |
| 20 | Stress15-s42 | 3400 | 107 | 2108 | 64.9 | 44.2 | 582 | 0 | 69 |
| 21 | Stress15-s77 | 3728 | 1209 | 1209 | 62.6 | 51.5 | 629 | 128 | 66 |
| 22 | Stress20-s42 | 4529 | 427 | 1505 | 70.4 | 48.3 | 782 | 329 | 91 |
| 23 | Stress20-s77 | 5190 | 2915 | 4157 | 98.6 | 50.8 | 1890 | 1890 | 94 |
| 24 | Stress20-s99 | 5752 | 4972 | 5319 | 86.6 | 52.7 | 1352 | 1352 | 90 |

## 4. Ringkasan (24 Skenario, Total 87.561 Porsi)

| Metrik | SA | B1 | B2 | B3 | B2 jadwal | B1 sekaligus | B2 sekaligus |
|---|---:|---:|---:|---:|---:|---:|---:|
| Porsi tidak aman | 1.636 | 33.806 | 28.195 | 18.708 | 16.650 | 15.054 | 13.111 |
| Porsi aman (%) | 98,1 | 61,4 | 67,8 | 78,6 | 81,0 | 82,8 | 85,0 |
| SA unggul / seri / kalah (porsi aman) | – | 17 / 7 / 0 | 17 / 7 / 0 | 14 / 10 / 0 | 13 / 11 / 0 | 5 / 19 / 0 | 6 / 18 / 0 |

## 5. Kesimpulan H1–H4 (Bunyi Asli Proposal)

- **H1, porsi aman SA lebih banyak daripada B1 dan B2 di semua skenario: TIDAK TERBUKTI sebagaimana tertulis.** SA unggul di 17 dari 24 skenario dan seri di 7, tidak pernah kalah. Pada skenario yang seri, kedua metode sama-sama mencapai 100%, jadi tidak ada ruang untuk unggul. Terhadap versi harfiah proposal, SA hanya unggul di 5 skenario (B1) dan 6 skenario (B2). Keunggulan itu datang dari 5 skenario stres, ditambah `S20-seed22` untuk B2.
- **H2, porsi aman SA sama atau lebih banyak daripada B3, jarak mungkin lebih panjang: TERBUKTI pada 24 skenario ini.** SA unggul di 14 dan seri di 10. Jarak rata-ratanya 50,0 km, sedangkan B3 37,0 km (sekitar 35% lebih panjang).
- **H3, Bayesian Network mengurangi porsi berisiko tinggi: TERBUKTI pada 24 skenario ini.** Porsi berisiko tinggi lebih sedikit di 14 skenario dan seri di 10. Totalnya turun dari 34.308 menjadi 20.223 (sekitar 41%), sedangkan porsi tidak aman tetap 1.636. Risiko dihitung dengan tabel peluang yang diasumsikan tim, jadi ini bukan bukti penurunan keracunan.
- **H4, sampai 20 sekolah selesai dalam beberapa detik di ponsel: BELUM DIUJI.** Di Mac, satu kali SA paling lama 180 ms. Aplikasi menjalankan SA tiga kali (dari k-means, B1, dan B3), jadi ukur total waktunya di ponsel.

## 6. Keterbatasan

- **Kapasitas dilanggar di sebagian skenario.** Total kelebihan muatan SA 15.824 porsi dan B3 13.940 porsi. Di semua skenario 20 sekolah dan `Stress15-s77`, total porsi memang melebihi kapasitas armada, misalnya 5.957 porsi untuk kapasitas 3.300 di `S20-seed11`. Persentase porsi aman hanya menilai waktu, sehingga porsi yang melebihi muatan tetap bisa dihitung aman. Di skenario lain, misalnya R3 dan `Stress15-s42`, SA menerima kelebihan muatan demi porsi yang lebih aman karena bobotnya lebih kecil.
- **`Stress20-s99` tidak sepenuhnya aman.** SA mencapai 71,6%, tertinggi di antara semua metode, tetapi 1.636 porsi tetap tidak aman.
- **Empat skenario 6 sekolah tidak membedakan porsi aman.** Semua metode mencapai 100%. Bedanya hanya pada risiko, muatan, dan jarak.
- Skenario sintetis, kecepatan dapur, faktor macet 1,5, dan tabel Bayesian Network adalah asumsi. Aplikasi belum diuji di SPPG nyata.
