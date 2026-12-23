# Naskah Demo & Bank Tanya Jawab — MBG-Map-Batch-GO (ALP AI 2026)

Panduan latihan singkat untuk memenuhi rubrik **App Demo** dan **Understanding** (jawab detail tanpa bantuan, target 60 detik per pertanyaan).

---

## 1. Naskah Demo Langsung (5–7 Menit)

1. **Pembukaan & Masalah (30–45 detik):**
   - Dapur MBG (studi kasus **SPPG Jemur Wonosari**, 6 sekolah nyata, **1.920 porsi**) wajib memastikan makanan tiba tepat waktu (`<= serveTime - 10` menit) dan berumur `<= 240` menit sejak selesai dimasak (Juknis BGN hal. 47).
   - Tanpa optimasi gabungan rute + jadwal masak mundur, makanan bisa matang terlalu awal sehingga risiko penurunan kualitas pangan naik.

2. **Tampilan Awal Peta Satu Layar (`MapFirstWorkspace`, 60 detik):**
   - Tunjukkan peta penuh (depot SPPG + pin sekolah + rute berwarna `K1..Kn`) dan bilah parameter mengambang di atas.
   - Jelaskan armada default **`3 × 800`** (2.400 porsi, cukup untuk 1.920 porsi nyata).
   - **Trik demo *problem-solution match*:** ubah cepat ke **`2 × 800`** lalu tekan **`Terapkan & Hitung`** → aplikasi langsung menampilkan **1 peringatan kapasitas** (`1600 < 1920 porsi, kurang 320 porsi`) dan muatan merah di kartu kendaraan. Kembalikan ke `3 × 800` (atau `2 × 1100 Jumbo`).

3. **Interaksi Peta & Timeline Jadwal (45 detik):**
   - Ketuk salah satu marker sekolah → sheet setengah menampilkan **`selected-school-card`** (nama, kendaraan `#urut`, porsi, tiba, sajian, status).
   - Coba filter **`K1` → `K2` → `Semua`** untuk fokus ke satu pengemudi.
   - Tunjukkan timeline **Jadwal Masak & Antar** (mulai masak → selesai → berangkat → tiba, umur makanan, pil status).

4. **Skenario Risiko Tinggi (60 detik):**
   - Buka editor parameter → pilih **`Macet` (`1.5×`)** + **`Telur/Santan`** + **`Suhu ruang`** → tekan **`Terapkan & Hitung`**.
   - Tunjukkan perubahan jam mulai masak (bergeser lebih awal) dan metrik keamanan/risiko porsi.

5. **Input Dapur & Sekolah Kustom (45–60 detik):**
   - Tambah 1 sekolah baru (input nama, `lat`/`lng` manual di sekitar Surabaya Selatan, porsi, jam makan) → **`Simpan`** → **`Terapkan & Hitung`** → rute dan jadwal langsung memuat sekolah baru.

6. **Perbandingan Metode B1–B3 & Uji Skala (60 detik):**
   - Gulir ke tabel **`ComparisonTable` (B1–B3)** → jelaskan kenapa **Metode Utama Terpadu** dibandingkan terhadap B1 (Greedy, matang bersamaan), B2 (SA jarak saja), dan B3 (Rute lalu Jadwal).
   - Ganti dataset ke **`Sintetis (20 sekolah)`** → tunjukkan label jujur **`Data sintetis`** tetap muncul.

7. **Penutup — Batasan Jujur (30 detik):**
   - Sebutkan secara terbuka: (a) matriks fallback Haversine jika ORS belum/gagal diambil, (b) CPT Bayesian Network adalah *prior* asumsi tim (bukan uji lab), (c) multi-start SA memakai seed B1/B3, (d) single-rit & asumsi insulasi box Gran Max perlu verifikasi lapangan.

---

## 2. Bank Tanya Jawab 60 Detik (Rubrik Understanding)

**Aturan latihan (20 menit untuk 3 orang):**
- Tanya secara lisan → jawab **maksimal 60 detik tanpa membuka kode**.
- Setiap anggota wajib menjawab **3 pertanyaan modul sendiri + 2 pertanyaan lintas modul teman**.
- Jawaban yang masih ragu langsung dicatat di cheat-sheet bagian 3 di bawah.

### Ivan (`lib/data/`, B1, Evaluasi)
1. **Kenapa k-means dipakai sebelum Simulated Annealing?**
   - K-means mengelompokkan sekolah berdasarkan koordinat agar titik awal SA sudah masuk akal secara geografis, sehingga pencarian lebih stabil. (File: `lib/data/` + `lib/app/scenario_run.dart`.)
2. **Apa beda data nyata dan data sintetis di aplikasi?**
   - Data nyata berisi 6 sekolah SPPG Jemur Wonosari (1.920 porsi). Data sintetis (10/15/20 sekolah, radius 6 km, seed tetap `42`) dibuat generator untuk uji skala dan selalu diberi label `Data sintetis`.
3. **Apa beda Haversine dan OpenRouteService (ORS)?**
   - Haversine menghitung jarak garis lurus × faktor jalan `1.3` pada kecepatan rata-rata `25 km/jam` (selalu jalan offline). ORS mengambil waktu tempuh dan jarak jalan raya asli lewat `scripts/fetch_ors_matrix.py` (butuh API key lokal & internet).
4. **Kenapa B1 diubah sehingga semua masakan matang bersamaan?**
   - Agar sesuai proposal ALP sebagai baseline dapur konvensional (batch seragam mengikuti rute paling mendesak), sehingga terlihat dampak jadwal masak mundur per kendaraan pada metode utama.
5. ***(Lintas modul)*** Bagaimana `MbgCostFunction` memprioritaskan keamanan pangan dibanding jarak?
   - Bobot penalti `100.000` untuk rasio porsi tidak aman dan `20.000` untuk risiko tinggi jauh mendominasi penalti muatan (`5.000`) dan jarak tempuh (km).

### Wesley (`lib/scheduling/`, `lib/app/`, B3)
1. **Apa perubahan yang dilakukan di Simulated Annealing (SA) dan kenapa?**
   - SA memakai gerakan tetangga (termasuk **swap** dua sekolah antar/dalam rute) dengan suhu awal yang disetel (`T0 = 500` pada cabang perbaikan ALP) dan pendinginan bertahap ke `0.05` agar peluang menerima solusi sementara yang sedikit lebih buruk cukup di awal untuk keluar dari *local optimum*.
2. **Bagaimana jadwal masak mundur (*backward cooking schedule*) bekerja?**
   - Dimulai dari jam sajian paling mendesak dikurangi buffer tiba `10` menit (`arrivalLeadTimeMin`), dikurangi waktu tempuh (× `1.5` saat macet), waktu muat, dan durasi masak — sehingga makanan selesai sedekat mungkin dengan keberangkatan dan umur makanan minimal.
3. **Kenapa B3 berbeda dari B2?**
   - B2 hanya meminimalkan jarak (tanpa kapasitas). B3 dua tahap: tahap 1 SA meminimalkan `jarak km + 5000 × overloadRatio`, lalu tahap 2 menghitung jadwal masak mundur untuk rute yang sudah tetap (tanpa pencarian ulang).
4. **Bagaimana `MapFirstWorkspace` menangani input tidak valid dan kegagalan solver?**
   - Validasi berjalan langsung (`AutovalidateMode.onUserInteraction`) dan memblokir `Terapkan & Hitung` jika jumlah kendaraan/kapasitas tidak valid. Jika solver gagal, editor parameter tetap tampil di bawah tombol `Coba lagi` agar user bisa memperbaiki parameter.
5. ***(Lintas modul)*** Apa saja input node pada Bayesian Network?
   - Umur makanan (`foodAgeMin`), jenis menu (`normal` vs `eggOrCoconutMilk`), dan suhu penyimpanan (`hot`, `warm`, `ambient`).

### Nicholas (`lib/map/`, `lib/risk/`, B2)
1. **Bagaimana `PortionRiskBn` memperkirakan risiko porsi?**
   - Bayesian Network menghitung distribusi probabilitas (`low`, `medium`, `high`, `unsafe`) berdasarkan kombinasi umur makanan, suhu penyimpanan, dan jenis menu yang sensitif (telur/santan).
2. **Sejujurnya, dari mana angka CPT pada Bayesian Network?**
   - Struktur variabel mengikuti prinsip keamanan pangan (danger zone 5–60°C, batas 4 jam, menu cepat basi), tetapi angka probabilitas CPT adalah *prior* asumsi tim — bukan hasil uji laboratorium.
3. **Jelaskan rumus `MbgCostFunction` dan arti tiap bobot.**
   - `cost = 100000*(unsafe/total) + 20000*(highRisk/total) + 5000*(overload/total) + totalDistanceKm`. Urutannya tegas: keamanan pangan > risiko tinggi > kapasitas kendaraan > jarak.
4. **Apa yang terjadi pada peta jika OSRM down atau offline saat demo?**
   - `OsrmRouteService` memiliki timeout `4` detik dan cache di memori; jika gagal/offline/sintetis, polyline otomatis fallback ke garis lurus tanpa menghentikan optimasi atau `TravelMatrix`.
5. ***(Lintas modul)*** Kenapa metode utama tidak pernah kalah dari B1 atau B3 di skrip evaluasi?
   - Karena SA multi-start di `ScenarioRunner` memakai rute k-means **serta** rute awal dari B1 dan B3, lalu memilih biaya terendah. Ini harus disebutkan jujur saat presentasi sebagai catatan desain eksperimen.

---

## 3. Cheat-Sheet 1 Halaman (Pegang Sebelum Demo)

- **Rumus biaya eksak (`lib/risk/cost_function.dart`):**
  `100000 * unsafeRatio + 20000 * highRiskRatio + 5000 * overloadRatio + totalDistanceKm`
- **Konstanta utama:**
  - `kTrafficJamFactor = 1.5`
  - `maxFoodAgeMin = 240` (4 jam, Juknis BGN hal. 47)
  - `arrivalLeadTimeMin = 10` menit sebelum `serveTimeMin`
  - Haversine fallback: `roadFactor = 1.3`, `avgSpeedKmh = 25.0`
  - Gran Max box acuan: `800 Standar` / `1100 Jumbo` *(estimasi sekunder `[S/E]`)*; 6 sekolah nyata = `1.920` porsi.
- **Angka evaluasi final H1–H4:** *[isi ulang dari `docs/EVALUATION.md` setelah Langkah 14 selesai dengan SA baru & matriks terbaru].*
- **5 Jurnal referensi:** *[tempel sitasi persis dari Google Doc proposal di `README.md`].*
