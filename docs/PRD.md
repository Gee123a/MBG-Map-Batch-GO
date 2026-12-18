# PRD — MBG-Map-Batch-GO

Describes the product **as built** (dan target integrasi penuh per modul). Update it in the same commit as the code.

## 1. Premise / vision
MBG-Map-Batch-GO adalah aplikasi Flutter tanpa server untuk menyusun klaster sekolah (k-means), rute kendaraan & jadwal masak mundur (Simulated Annealing: suhu `50.0 → 0.05`, `20.000` iterasi), serta estimasi risiko porsi (Bayesian Network) pada kasus dapur MBG (6 sekolah nyata SPPG Jemur Wonosari + skenario sintetis 10/15/20 sekolah dalam radius 6 km).

## 2. Core loop / main flow
Nama 3 layar (**Input**, **Peta**, **Hasil**) adalah usulan tim (proposal menyebut navigasi 3 layar, form input, dan tabel hasil):
1. **Layar Input**: pilih data sekolah (nyata 6 sekolah atau sintetis 10/15/20 sekolah), atur **jumlah & kapasitas kendaraan**, **kondisi jalan** (normal `1.0×` / macet `1.5×`), **jenis menu** (normal / bertelur atau bersantan), **suhu** (panas / hangat / suhu ruang), dan **metode** → tekan **Jalankan**.
2. **Layar Peta**: tampilkan `MbgMapView` (`flutter_map`) dengan penanda dapur SPPG, pin sekolah, dan rute berwarna + badge nomor urut per kendaraan (disertai label `data sintetis` jika memakai generator).
3. **Layar Hasil**: tampilkan tabel perbandingan metode (biaya, porsi tidak aman, risiko tinggi, kelebihan muatan, jarak km, % aman) serta jadwal masak mundur per kendaraan (mulai masak → selesai masak → berangkat → tiba, jam sajian, umur makanan, status).

## 3. Features (as built across branches)
| Feature | Where in code | Notes |
|---|---|---|
| Navigasi 3 layar & Form Input (`AppShell`, `InputScreen`, `ScenarioRunner`) | `lib/app/`, `lib/main.dart` | Terhubung ke B1, B2, B3; opsi metode utama masih nonaktif menunggu integrasi akhir. |
| Data sekolah, matriks JSON, generator sintetis, k-means | `lib/data/`, `assets/data/` | 6 sekolah nyata SPPG Jemur Wonosari + generator 10/15/20 radius 6 km (`is_synthetic: true`). Matriks saat ini memakai fallback Haversine karena ORS down. |
| Peta OSM, marker dapur/sekolah, polyline rute & badge | `lib/map/` | `MbgMapView` dengan `flutter_map` v8 + atribusi OSM. |
| Bayesian Network risiko porsi & fungsi biaya eksak | `lib/risk/` | BN (umur makanan, menu bertelur/bersantan, suhu; CPT asumsi tim) + rumus biaya eksak proposal. |
| Simulated Annealing & jadwal masak mundur | `lib/scheduling/` | SA `50.0 → 0.05`, `20.000` iterasi; batas aman tiba `≤ serveTime - 10` dan umur `≤ 240` menit. |
| Pembanding B1, B2, B3 & adaptor `buildRoutesCost` | `lib/baselines/` | B1 (`ivan`), B2 (`nik`), B3 (`wes`); update B3 sesuai keputusan `plan.md` step 37 sedang berjalan. |

## 4. Key choices for the user
- **Data nyata (6 sekolah) vs Sintetis (10/15/20 sekolah)**: melihat performa pada kasus SPPG Jemur Wonosari atau uji skala lebih besar (berlabel sintetis).
- **Normal (`1.0×`) vs Macet (`1.5×`)**: menggeser jam berangkat & mulai masak lebih awal serta memengaruhi umur makanan dan risiko.
- **Kapasitas kendaraan & jumlah kendaraan**: memicu pemecahan rute atau penalti `overloadPortions` jika kapasitas total < total porsi.
- **Jenis menu (normal vs telur/santan) & suhu**: mengubah probabilitas risiko tinggi pada Bayesian Network dan penalti biaya.
- **Metode (B1 / B2 / B3 / Metode utama)**: membandingkan metrik biaya, keamanan porsi, dan jarak antar metode secara langsung.

## 5. End states / success criteria (uji hipotesis, bukan janji)
- Aplikasi berjalan di Android & iOS, serta lolos `flutter analyze` dan `flutter test`.
- Evaluasi menjalankan **minimal 20 skenario acak** (beberapa seed) pada skala 10/15/20 sekolah sintetis (radius 6 km) + 6 sekolah nyata SPPG Jemur Wonosari untuk **menguji hipotesis H1–H4** secara objektif terhadap B1, B2, dan B3 (baik terbukti maupun tidak terbukti dicatat apa adanya).
