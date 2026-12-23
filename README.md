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
- **Visualisasi Peta Satu Layar (`MapFirstWorkspace`):** Layar utama `AppShell` menampilkan peta penuh (`flutter_map`, `showLegend: false`, atribusi OSM tetap tampil), bilah parameter mengambang, filter kendaraan (`Semua / K1..Kn`), dan *bottom sheet* 3 tingkat (*peek*, *half*, *full*) berisi ringkasan operasional, kartu detail sekolah (`selected-school-card`), timeline jadwal masak & antar, editor parameter, serta tabel perbandingan B1–B3. Target default armada adalah **`3 × 800`** (layak untuk 1.920 porsi nyata); pilih **`2 × 800`** untuk mendemokan peringatan kekurangan kapasitas (`1.600 < 1.920`, kurang 320 porsi).
- **Polyline Jalan (OSRM):** Mendukung polyline mengikuti jalan dari `OsrmRouteService` dengan cache di memori dan otomatis fallback ke garis lurus jika offline atau gagal.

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
- **CPT Bayesian Network:** Tabel probabilitas bersyarat (CPT) pada `PortionRiskBn` disusun berdasarkan asumsi tim dan prinsip regulasi pangan, bukan kalibrasi data laboratorium langsung.
- **Independensi perbandingan SA vs B1/B3:** Pada `ScenarioRunner`, SA multi-start memakai titik awal dari k-means serta rute B1/B3, sehingga hasil SA tidak pernah lebih buruk dari B1/B3 namun perbandingan bukan sepenuhnya independen.
- **Model armada & single-rit:** Saat ini `ScenarioConfig` memakai kapasitas seragam dan 1 rit per kendaraan; asumsi box Gran Max standar mengacu spesifikasi box aluminium tanpa baris insulasi di Juknis BGN hal. 177–178 (perlu konfirmasi karoseri/lapangan).
- **Kinerja perangkat (H4) & data final:** Waktu hitung optimasi perlu diukur langsung pada perangkat HP fisik sebelum demo, dan angka evaluasi di `docs/EVALUATION.md` harus diperbarui setelah SA baru (`swap` + `T0 = 500`) selesai dijalankan.

## Referensi Jurnal (Rubrik Reference ≥ 5 Jurnal)
> **Perhatian:** Judul, penulis, tahun, dan DOI **wajib ditempel persis dari Google Doc proposal tim** sebelum dikumpulkan (jangan mengarang sitasi).

| # | Penulis & Tahun | Judul Jurnal / Artikel | Topik yang Didukung |
|---|---|---|---|
| 1 | *[isi dari Google Doc]* | *[isi dari Google Doc]* | Simulated Annealing / optimasi rute (VRP) |
| 2 | *[isi dari Google Doc]* | *[isi dari Google Doc]* | K-means clustering / pengelompokan lokasi |
| 3 | *[isi dari Google Doc]* | *[isi dari Google Doc]* | Bayesian Network / penilaian risiko pangan |
| 4 | *[isi dari Google Doc]* | *[isi dari Google Doc]* | Keamanan pangan / *hot holding* & batas 4 jam |
| 5 | *[isi dari Google Doc]* | *[isi dari Google Doc]* | Logistik makanan / program makan sekolah |

Rujukan regulasi & operasional yang sudah diverifikasi di [docs/FINDINGS.md](docs/FINDINGS.md):
- Juknis BGN Penyelenggaraan MBG (PDF primer, hal. 47 batas 4 jam, hal. 76 batas armada, hal. 176–178 spesifikasi box).
- Siaran Pers BGN — SOP Pendinginan Makanan SPPG (`015/05/00/SOP.15/09/2026`).
- Permenkes RI Nomor 2 Tahun 2023 *(catatan: angka suhu dikutip dari ringkasan pencarian, belum dibaca penuh dari PDF)*.

## Dokumentasi Lainnya
- [docs/PRD.md](docs/PRD.md) — Kebutuhan produk
- [docs/ARCHITECTURE.md](docs/ARCHITECTURE.md) — Arsitektur & kontrak modul
- [docs/DESIGN.md](docs/DESIGN.md) — Panduan desain UI
- [docs/SCHOOL_FORM_SPEC.md](docs/SCHOOL_FORM_SPEC.md) — Spesifikasi form dapur & sekolah
- [docs/EVALUATION.md](docs/EVALUATION.md) — Hasil evaluasi & analisis hipotesis
- [docs/DEMO_AND_QA.md](docs/DEMO_AND_QA.md) — Naskah demo & bank tanya jawab 3 anggota
- [docs/FINDINGS.md](docs/FINDINGS.md) — Catatan riset & standar operasional MBG
