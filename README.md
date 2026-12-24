# MBG-Map-Batch-GO

Aplikasi Flutter untuk mengoptimalkan rute pengantaran dan jadwal memasak mundur (*backward cooking schedule*) pada program **Makan Bergizi Gratis (MBG)** agar makanan tiba tepat waktu dengan risiko penurunan kualitas/keamanan pangan serendah mungkin.

Proyek ini dikembangkan untuk **ALP Artificial Intelligence 2026** dan terkait dengan **SDG 3** (Good Health and Well-Being) dan **SDG 2** (Zero Hunger).

## Fitur Utama
- **Pengelompokan & Optimasi Rute:** Membagi daftar sekolah ke armada kendaraan menggunakan **k-means** sebagai inisialisasi, lalu dioptimalkan dengan **Simulated Annealing (SA)**.
- **Jadwal Masak Mundur:** Menghitung waktu selesai masak, mulai masak, dan keberangkatan tiap rute berdasarkan waktu tempuh dan jam makan sekolah.
- **Penilaian Risiko Pangan (Bayesian Network):** Memperkirakan probabilitas risiko (`low` / `medium` / `high`) melalui node tersembunyi pertumbuhan bakteri berdasarkan umur makanan, suhu penyimpanan (`hot`, `warm`, `ambient`), dan jenis menu (`normal`, `eggOrCoconutMilk`). Status `unsafe` bukan kelas probabilitas BN, melainkan aturan deterministik di fungsi biaya (umur `> 240` menit atau tiba kurang dari `10` menit sebelum jam makan).
- **Perbandingan Baseline (B1–B3):** Membandingkan metode utama terhadap:
  - **B1 (Greedy):** Nearest-neighbour di mana **semua rute memasak bersamaan** mengikuti rute paling mendesak (tanpa optimasi gabungan).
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
- Konfigurasi SA (`AnnealingConfig` pada branch perbaikan ALP `86f7e0f`): `startTemperature = 500.0`, `endTemperature = 0.05`, `iterations = 20000`, termasuk gerakan tetangga **tukar dua sekolah (*swap*)**.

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
- **Model armada, batas Juknis, & single-rit:** Saat ini `ScenarioConfig` memakai kapasitas seragam dan 1 rit per kendaraan. **Default aplikasi `3 × 800`** dipilih agar 1.920 porsi nyata layak saat demo, **melebihi batas Juknis BGN hal. 76** (maksimal **2 kendaraan roda-4** per SPPG). Untuk mendemokan peringatan kapasitas di bawah batas Juknis, ubah armada ke **`2 × 800`** (`1.600 < 1.920`, kurang 320 porsi). Asumsi box Gran Max standar mengacu spesifikasi box aluminium tanpa baris insulasi di Juknis BGN hal. 177–178 (perlu konfirmasi karoseri/lapangan).
- **Kinerja perangkat (H4) & data final:** Waktu hitung optimasi perlu diukur langsung pada perangkat HP fisik sebelum demo, dan angka evaluasi di `docs/EVALUATION.md` harus diperbarui setelah SA baru (`swap` + `T0 = 500`) selesai dijalankan.

## Referensi Jurnal (Rubrik Reference ≥ 5 Jurnal)
Disalin dari PDF proposal ALP tim (**tidak ada jurnal khusus Bayesian Network di proposal**, jadi struktur BN dijelaskan sebagai model probabilistik asumsi tim berbasis prinsip keamanan pangan):

| # | Penulis & Tahun | Judul Jurnal / Artikel | Topik yang Didukung |
|---|---|---|---|
| 1 | Hsu, C.-I., Hung, S.-F., & Li, H.-C. (2007) | Vehicle routing problem with time-windows for perishable food delivery. *Journal of Food Engineering, 80*(2), 465–475. | Mutu pangan turun karena waktu dan suhu |
| 2 | Moons, S., Ramaekers, K., Caris, A., & Arda, Y. (2017) | Integrating production scheduling and vehicle routing decisions at the operational decision level: A review and discussion. *Computers & Industrial Engineering, 104*, 224–245. | Jadwal masak + rute |
| 3 | Utama, D. M., Dewi, S. K., Wahid, A., & Santoso, I. (2020) | The vehicle routing problem for perishable goods: A systematic review. *Cogent Engineering, 7*(1), 1816148. https://doi.org/10.1080/23311916.2020.1816148 | Metaheuristik / SA |
| 4 | Wang, W., & Jiang, L. (2022) | Two-stage solution for meal delivery routing optimization on time-sensitive customer satisfaction. *Journal of Advanced Transportation, 2022*, 9711074. https://doi.org/10.1155/2022/9711074 | Kelompokkan dulu, lalu rute (k-means) |
| 5 | Syahputra, I., dkk. (2026) | Optimasi distribusi makan bergizi gratis berbasis vehicle routing problem with time windows (VRPTW). *Management of Information System Journal, 4*(3), 266–273. | Distribusi MBG, dasar B2 |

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
