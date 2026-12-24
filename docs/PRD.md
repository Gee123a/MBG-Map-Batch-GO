# PRD — MBG-Map-Batch-GO

Describes the product **as built** (dan target integrasi penuh per modul). Update it in the same commit as the code.

## 1. Premise / vision
MBG-Map-Batch-GO adalah aplikasi Flutter tanpa server untuk menyusun klaster sekolah (k-means), rute kendaraan & jadwal masak mundur dengan antrean satu dapur `applyKitchenQueue` / `CookingPlan` (`1.000` porsi/jam, asumsi tim; Simulated Annealing: suhu `500.0 → 0.05`, `20.000` iterasi, gerakan *swap*), serta estimasi risiko porsi (Bayesian Network) pada kasus dapur MBG (6 sekolah nyata SPPG Jemur Wonosari + skenario sintetis 10/15/20 sekolah dalam radius 6 km).

## 2. Core loop / main flow
Di branch `ux-audit/map-first-ui` (`MapFirstWorkspace`, menggantikan alur tab 1–2–3 di `AppShell`), seluruh alur berjalan dalam **satu kanvas peta (`Peta Satu Layar`)**:
1. **Kanvas Peta + Bilah Atas**: `MbgMapView` (`flutter_map`, `showLegend: false`, atribusi OSM tetap tampil) dengan penanda dapur SPPG, pin sekolah, dan rute berwarna. Di atasnya mengambang **bilah parameter** (default Gran Max **`3 × 800`**, `6 Sekolah`, `Panas`, `Lancar`) dan pil filter **`Semua / K1..Kn`**.
2. **Bottom Sheet 3 Tingkat (`DraggableScrollableSheet`)**:
   - *Peek (`0.25`)*: `% Aman`, armada terpakai (mis. `2/2 Armada`), jam mulai masak paling awal, jarak matriks, label `Data sintetis` bila sintetis, serta **satu banner peringatan kapasitas** gabungan jika kapasitas kurang atau ada kelebihan muatan.
   - *Setengah (`0.56`)*: kartu detail sekolah (`selected-school-card`) saat marker diketuk (`onSchoolTap`), diikuti timeline **Jadwal Masak & Antar** per kendaraan `K1..Kn` (mulai masak → selesai → berangkat → tiba, jam sajian, umur makanan, pil status).
   - *Penuh (`0.90`)*: editor **Ubah Parameter & Armada Gran Max** (stepper `- / +`, preset `800 Standar` / `1100 Jumbo`, bar kapasitas langsung, validasi inline `AutovalidateMode.onUserInteraction`, dropdown `Data sekolah` & `Metode`, chip `Suhu`/`Menu`/`Jalan`, tombol `Terapkan & Hitung`) serta tabel **Perbandingan Metode (B1–B3)**.

*(Tiga layar lama sudah dihapus di `625f299`; `ComparisonTable` dipindahkan ke `lib/app/screens/result_parts.dart`.)*

## 3. Features (as built across branches)
| Feature | Where in code | Notes |
|---|---|---|
| Peta Satu Layar (`AppShell`, `MapFirstWorkspace`, `school_form_sheets.dart`, `result_parts.dart`, `ScenarioRunner`) | `lib/app/`, `lib/main.dart` | Sudah digabung di `wes` (`4c22e9e`, 122/122 tes lulus): `Metode utama (terpadu)` aktif, default Gran Max `3 × 800` (ubah ke `2 × 800` untuk demo peringatan kekurangan 320 porsi), form dapur & sekolah + dialog konfirmasi timpa data, `showLegend: false`. |
| Data sekolah, matriks JSON, generator sintetis, k-means | `lib/data/`, `assets/data/` | 6 sekolah nyata SPPG Jemur Wonosari + generator 10/15/20 radius 6 km (`is_synthetic: true`). Matriks saat ini memakai fallback Haversine karena ORS down. |
| Peta OSM, marker dapur/sekolah, polyline rute & badge | `lib/map/` | `MbgMapView` dengan `flutter_map` v8, live OSRM fallback ke garis lurus, atribusi OSM. |
| Bayesian Network risiko porsi & fungsi biaya eksak | `lib/risk/` | BN (umur makanan, menu bertelur/bersantan, suhu; CPT asumsi tim) + rumus biaya eksak proposal. |
| Simulated Annealing & jadwal masak mundur | `lib/scheduling/` | SA `500.0 → 0.05`, `20.000` iterasi, *swap*; `applyKitchenQueue` & `CookingPlan` (antrean 1 dapur `1.000` porsi/jam, asumsi tim); batas aman tiba `≤ serveTime - 10` dan umur `≤ 240` menit. |
| Pembanding B1, B2, B3 & adaptor `buildRoutesCost` | `lib/baselines/` | B1 (`ivan`), B2 (`nik`), B3 (`wes`); sudah terhubung ke `ScenarioRunner` dan tabel `ComparisonTable`. |

## 4. Key choices for the user
- **Data nyata (6 sekolah) vs Sintetis (10/15/20 sekolah)**: melihat performa pada kasus SPPG Jemur Wonosari atau uji skala lebih besar (berlabel sintetis).
- **Normal (`1.0×`) vs Macet (`1.5×`)**: menggeser jam berangkat & mulai masak lebih awal serta memengaruhi umur makanan dan risiko.
- **Armada Gran Max (`3 × 800` default, preset `800 Standar` / `1100 Jumbo`, stepper `- / +`)**: bar kapasitas langsung menunjukkan kecukupan porsi sebelum diterapkan; validasi inline mencegah input `0`/kosong menjalankan solver. *(Pilih `2 × 800` untuk demo peringatan kapasitas sesuai batas 2 roda-4 Juknis hal. 76.)*
- **Jenis menu (normal vs telur/santan) & suhu**: mengubah probabilitas risiko tinggi pada Bayesian Network dan penalti biaya.
- **Metode (`Metode utama (terpadu)` / B1 / B2 / B3)**: membandingkan metrik biaya, keamanan porsi, dan jarak antar metode secara langsung.

## 5. End states / success criteria (uji hipotesis, bukan janji)
- Aplikasi berjalan di Android & iOS, serta lolos `flutter analyze` dan `flutter test`.
- Evaluasi menjalankan **minimal 20 skenario acak** (beberapa seed) pada skala 10/15/20 sekolah sintetis (radius 6 km) + 6 sekolah nyata SPPG Jemur Wonosari untuk **menguji hipotesis H1–H4** secara objektif terhadap B1, B2, dan B3 (baik terbukti maupun tidak terbukti dicatat apa adanya).
