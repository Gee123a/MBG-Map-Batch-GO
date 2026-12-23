# MBG-Map-Batch-GO

Aplikasi Flutter untuk mengoptimalkan rute pengantaran dan jadwal memasak mundur (*backward cooking schedule*) pada program **Makan Bergizi Gratis (MBG)** agar makanan tiba tepat waktu dengan risiko penurunan kualitas/keamanan pangan serendah mungkin.

Proyek ini dikembangkan untuk **ALP Artificial Intelligence 2026** dan terkait dengan **SDG 3** (Good Health and Well-Being) dan **SDG 2** (Zero Hunger).

## Fitur Utama
- **Pengelompokan & Optimasi Rute:** Membagi daftar sekolah ke armada kendaraan menggunakan **k-means** sebagai inisialisasi, lalu dioptimalkan dengan **Simulated Annealing (SA)**.
- **Jadwal Masak Mundur:** Menghitung waktu selesai masak, mulai masak, dan keberangkatan tiap rute berdasarkan waktu tempuh dan jam makan sekolah.
- **Penilaian Risiko Pangan (Bayesian Network):** Memperkirakan probabilitas risiko (`low` / `medium` / `high` / `unsafe`) berdasarkan umur makanan, suhu penyimpanan (`hot`, `warm`, `ambient`), dan jenis menu (`normal`, `eggOrCoconutMilk`).
- **Perbandingan Baseline (B1–B3):** Membandingkan metode utama terhadap:
  - **B1 (Greedy):** Nearest-neighbour tanpa optimasi gabungan.
  - **B2 (SA Rute Saja):** SA yang hanya meminimalkan jarak tempuh.
  - **B3 (Rute lalu Jadwal):** SA rute dengan penalti muatan, lalu jadwal masak mundur dihitung terpisah.
- **Visualisasi Peta:** Menampilkan depot (SPPG), sekolah, dan rute kendaraan di peta (`flutter_map`) dengan dukungan polyline jalan raya opsional dari OSRM (`OsrmRouteService`).

## Metode AI & Fungsi Biaya
Fungsi biaya (`lib/risk/cost_function.dart`) mengevaluasi setiap solusi rute dengan rumus:

```
cost = 100000 * (unsafePortions / totalPortions)
     + 20000  * (highRiskPortions / totalPortions)
     + 5000   * (overloadPortions / totalPortions)
     + totalDistanceKm
```

Konstanta utama (lihat [docs/ARCHITECTURE.md](docs/ARCHITECTURE.md) untuk daftar lengkap):
- Faktor kemacetan (`kTrafficJamFactor`): `1.5×` waktu tempuh normal.
- Batas umur makanan (`maxFoodAgeMin`): `240` menit (4 jam).
- Buffer kedatangan (`arrivalLeadTimeMin`): `10` menit sebelum jam makan.
- Konfigurasi SA saat ini (`AnnealingConfig`): `startTemperature = 50.0`, `endTemperature = 0.05`, `iterations = 20000`.

## Cara Menjalankan

### Prasyarat
- Flutter SDK (Dart SDK `^3.13.7`)
- Emulator Android/iOS, perangkat fisik, atau target web/desktop yang didukung Flutter

### Instalasi & Menjalankan Aplikasi
```bash
flutter pub get
flutter run
```

### Menjalankan Analisis & Pengujian
```bash
flutter analyze
flutter test
```

### (Opsional) Mengambil Matriks Waktu Tempuh OpenRouteService
Data sekolah bawaan berada di `assets/data/schools.json` dan matriks waktu tempuh di `assets/data/travel_matrix.json`. Untuk mengganti perkiraan garis lurus dengan matriks jalan raya asli dari OpenRouteService, jalankan `scripts/fetch_ors_matrix.py` menggunakan API key milik sendiri:

```bash
python3 scripts/fetch_ors_matrix.py
```

Jangan pernah menyimpan API key atau file `.env` ke dalam repository.

## Struktur Direktori
```text
lib/
  main.dart                 # Entry point aplikasi
  data/                     # Model School, TravelMatrix, loader, k-means, ScenarioConfig
  scheduling/               # SimulatedAnnealing & backward cooking schedule
  risk/                     # PortionRiskBn & MbgCostFunction
  baselines/                # B1 Greedy, B2 SA rute saja, B3 rute lalu jadwal
  map/                      # MbgMapView & OsrmRouteService (polyline + cache + fallback)
  app/                      # Shell, layar aplikasi, dan ScenarioRunner
assets/data/                # schools.json & travel_matrix.json
scripts/                    # fetch_ors_matrix.py
docs/                       # PRD, ARCHITECTURE, DESIGN, EVALUATION, FINDINGS, TECH_STACK
test/                       # Unit & widget tests
```

## Batasan Saat Ini
- **Matriks waktu tempuh:** Jika matriks OpenRouteService belum diambil ulang, data default dan skenario sintetis menggunakan perkiraan `TravelMatrix.fromHaversine` (`roadFactor = 1.3`, `avgSpeedKmh = 25.0`).
- **OSRM untuk tampilan rute:** `OsrmRouteService` memakai server publik `router.project-osrm.org` dengan timeout 4 detik, cache di memori, dan otomatis fallback ke garis lurus jika offline atau gagal.
- **CPT Bayesian Network:** Tabel probabilitas bersyarat (CPT) pada `PortionRiskBn` disusun berdasarkan asumsi tim dan literatur referensi, bukan kalibrasi data laboratorium langsung.
- **Model kapasitas kendaraan:** Saat ini `ScenarioConfig` memakai kapasitas seragam (`vehicleCount` dan `vehicleCapacity`) untuk semua kendaraan.
- **Input sekolah & evaluasi akhir:** Form tambah/ubah sekolah kustom, perbaikan gerakan *swap* di SA, penyesuaian baseline B1 sesuai proposal, serta pembaruan hasil evaluasi multi-seed (H1–H4) sedang dikerjakan pada branch perbaikan ALP.
- **Kinerja perangkat (H4):** Waktu hitung optimasi perlu diukur langsung pada perangkat HP fisik sebelum demo.

## Dokumentasi Lainnya
- [docs/PRD.md](docs/PRD.md) — Kebutuhan produk
- [docs/ARCHITECTURE.md](docs/ARCHITECTURE.md) — Arsitektur & kontrak modul
- [docs/DESIGN.md](docs/DESIGN.md) — Panduan desain UI
- [docs/EVALUATION.md](docs/EVALUATION.md) — Hasil evaluasi & analisis hipotesis
- [docs/FINDINGS.md](docs/FINDINGS.md) — Catatan riset & standar operasional MBG
