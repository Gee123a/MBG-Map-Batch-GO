# Naskah Demo & Bank Tanya Jawab — MBG-Map-Batch-GO (ALP AI 2026)

Panduan latihan singkat untuk memenuhi rubrik **App Demo** dan **Understanding** (jawab detail tanpa bantuan, target 60 detik per pertanyaan).

---

## 1. Naskah Demo Langsung (5–7 Menit)

1. **Pembukaan & Masalah (30–45 detik):**
   - Dapur MBG (studi kasus **SPPG Jemur Wonosari**, 6 sekolah nyata, **1.920 porsi**) wajib memastikan makanan tiba tepat waktu (`<= serveTime - 10` menit) dan berumur `<= 240` menit sejak selesai dimasak (Juknis BGN hal. 47).
   - Tanpa optimasi gabungan rute + jadwal masak mundur, makanan bisa matang terlalu awal sehingga risiko penurunan kualitas pangan naik.

2. **Tampilan Awal Peta Satu Layar (`MapFirstWorkspace`, 60 detik):**
   - Tunjukkan peta penuh (depot SPPG + pin sekolah + rute berwarna `K1..Kn`) dan bilah parameter mengambang di atas.
   - Jelaskan armada default **`3 × 800`** (2.400 porsi, cukup untuk 1.920 porsi nyata — sebutkan jujur bahwa ini melebihi batas Juknis hal. 76 maks. 2 kendaraan roda-4 per SPPG).
   - **Trik demo *problem-solution match*:** ubah cepat ke **`2 × 800`** (sesuai batas 2 roda-4 Juknis) lalu tekan **`Terapkan & Hitung`** → aplikasi langsung menampilkan **1 peringatan kapasitas** (`1600 < 1920 porsi, kurang 320 porsi`) dan muatan merah di kartu kendaraan. Kembalikan ke `3 × 800` (atau `2 × 1100 Jumbo`).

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
   - Gulir ke tabel **`ComparisonTable` (B1–B3)** → jelaskan kenapa **Metode Utama Terpadu** dibandingkan terhadap B1 (Greedy, kini ikut antre dapur sebelum rute pertama berangkat), B2 (SA jarak saja), dan B3 (Rute lalu Jadwal).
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
4. **Bagaimana aturan memasak B1 dan B2 di evaluasi terbaru (`wes` `1ed1473` / `f3d18fb`)?**
   - **Sekarang (hasil utama):** B1 dan B2 ikut memakai **antrean satu dapur (`1.000` porsi/jam — asumsi tim, bukan dari proposal)** dan memasak rute bergantian **sebelum rute pertama dimuat** (`CookingPlan.allBeforeFirstRoute`).
   - **Uji tambahan (sesuai teks literal proposal):** versi *"semua masakan matang bersamaan"* tetap dilaporkan sebagai perbandingan tambahan.
   - **Catatan jujur:** aturan ini diubah **setelah melihat hasil awal** agar semua metode memakai batas kapasitas dapur yang sama; karena itu **kedua hasil wajib dilaporkan**. *(Angka sementara sebelum matriks ORS final: antre → SA 17/7/0 vs B1 & B2, 14/10/0 vs B3; versi proposal → 5/19/0 vs B1, 6/18/0 vs B2).*
5. ***(Lintas modul)*** Bagaimana `MbgCostFunction` memprioritaskan keamanan pangan dibanding jarak?
   - Bobot penalti `100.000` untuk rasio porsi tidak aman dan `20.000` untuk risiko tinggi jauh mendominasi penalti muatan (`5.000`) dan jarak tempuh (km).
6. ***(Bonus)*** Kenapa H1 tidak terbukti di semua 24 skenario? *(angka sementara — matriks Haversine)*
   - Penyebab utamanya adalah **selisih jam makan yang sempit**: di 19 skenario yang seri, jam makan hanya berjarak 1–2 jam sehingga umur makanan hampir selalu di bawah 240 menit (termasuk R3 macet + telur + suhu ruang yang tetap seri 100%). Lima skenario yang unggul memiliki rentang jam makan lebar (`09.00–13.30`), tempat pembagian rute dan jadwal masak baru berpengaruh.

### Wesley (`lib/scheduling/`, `lib/app/`, B3)
1. **Apa perubahan yang dilakukan di Simulated Annealing (SA) dan kenapa?**
   - SA memakai gerakan tetangga (termasuk **swap** dua sekolah antar/dalam rute) dengan suhu awal `T0 = 500.0` dan pendinginan bertahap ke `0.05` agar peluang menerima solusi sementara yang sedikit lebih buruk cukup di awal untuk keluar dari *local optimum*.
2. **Bagaimana jadwal masak mundur (*backward cooking schedule*) bekerja?**
   - Dimulai dari jam sajian paling mendesak dikurangi `lateMarginMin = 10` menit, dikurangi waktu tempuh (× `1.5` saat macet), waktu muat, dan durasi masak — sehingga makanan selesai sedekat mungkin dengan keberangkatan dan umur makanan minimal.
3. **Kenapa B3 berbeda dari B2?**
   - B2 hanya meminimalkan jarak (tanpa kapasitas). B3 dua tahap: tahap 1 SA meminimalkan `jarak km + 5000 × overloadRatio`, lalu tahap 2 menghitung jadwal masak mundur untuk rute yang sudah tetap (tanpa pencarian ulang). *(Di aplikasi B2 memakai jadwal mundur, sedangkan di skrip evaluasi dilaporkan dua versi).*
4. **Bagaimana `MapFirstWorkspace` menangani input tidak valid dan kegagalan solver?**
   - Validasi berjalan langsung (`AutovalidateMode.onUserInteraction`) dan memblokir `Terapkan & Hitung` jika jumlah kendaraan/kapasitas tidak valid. Jika solver gagal, editor parameter tetap tampil di bawah tombol `Coba lagi` agar user bisa memperbaiki parameter.
5. ***(Lintas modul)*** Apa saja input node dan node tersembunyi pada Bayesian Network?
   - Input: umur makanan (`foodAgeMin`), suhu penyimpanan (`hot`, `warm`, `ambient`), dan jenis menu (`normal` vs `eggOrCoconutMilk`). Alur DAG: **umur + suhu → pertumbuhan bakteri (node tersembunyi) → (+ menu) → risiko (`low / medium / high`)**.
6. ***(Bonus)*** Kenapa memakai SA, bukan MILP, dan apa arti `e^(−Δ/T)`?
   - Masalah gabungan klaster + rute + jadwal + risiko BN bersifat non-linear dan kombinatorial; MILP lambat di perangkat HP tanpa server, sedangkan SA memberi solusi baik dalam ratusan milidetik. `e^(−Δ/T)` adalah probabilitas menerima solusi lebih buruk (selisih biaya `Δ > 0`): tinggi saat suhu `T` besar (eksplorasi), mendekati nol saat `T` kecil (eksploitasi).
7. ***(Bonus)*** Sebutkan PEAS dan sifat *environment* aplikasi ini.
   - **P**erformance: persentase porsi aman, total jarak, kapasitas, dan waktu hitung (dioptimasi melalui `MbgCostFunction`). **E**nvironment: depot SPPG, sekolah, jalan, kondisi macet, suhu, dan menu. **A**ctuators: pembagian klaster, urutan rute, jam mulai masak. **S**ensors: input form pengguna, matriks waktu tempuh, flag macet/suhu/menu. Sifat sesuai proposal: ***single agent***, ***deterministic* (dalam model)** (waktu tempuh tetap per skenario; ketidakpastian diuji lewat skenario macet), *partially observable* di lapangan, *episodic* (perencanaan harian), *static* saat dihitung, *discrete*.

### Nicholas (`lib/map/`, `lib/risk/`, B2)
1. **Bagaimana `PortionRiskBn` memperkirakan risiko porsi?**
   - Bayesian Network menghitung distribusi probabilitas **3 kelas risiko: `low`, `medium`, `high`** melalui alur DAG: **umur + suhu → pertumbuhan bakteri (node tersembunyi) → (+ menu) → risiko**. Kelas **`unsafe` bukan hasil peluang BN**, melainkan aturan deterministik di `MbgCostFunction`: **umur `> 240` menit ATAU tiba `< 10` menit sebelum `serveTimeMin`** (`arrivalLeadTimeMin`).
2. **Sejujurnya, dari mana angka CPT pada Bayesian Network?**
   - Struktur variabel mengikuti prinsip keamanan pangan (danger zone 5–60°C, batas 4 jam, menu cepat basi), tetapi angka probabilitas CPT adalah *prior* asumsi tim — bukan hasil uji laboratorium. Proposal juga tidak memuat jurnal khusus Bayesian Network.
3. **Jelaskan rumus `MbgCostFunction` dan arti tiap bobot.**
   - `cost = 100000*(unsafe/total) + 20000*(highRisk/total) + 5000*(overload/total) + totalDistanceKm`. Urutannya tegas: keamanan pangan > risiko tinggi > kapasitas kendaraan > jarak.
4. **Apa yang terjadi pada peta jika OSRM down atau offline saat demo?**
   - `OsrmRouteService` memiliki timeout `4` detik dan cache di memori; jika gagal/offline/sintetis, polyline otomatis fallback ke garis lurus tanpa menghentikan optimasi atau `TravelMatrix`.
5. ***(Lintas modul)*** Apakah evaluasi H1–H4 independen dari B1 dan B3?
   - **Ya.** Skrip evaluasi H1–H4 memulai SA dari **k-means saja** sehingga independen dari B1 dan B3. Multi-start (k-means + rute B1 + rute B3) **hanya dipakai di aplikasi (`ScenarioRunner`)**, dan itu menjamin **biaya total** tidak lebih buruk dari B1/B3 — bukan menjamin porsi aman.
6. ***(Bonus)*** Kenapa dengan BN porsi berisiko tinggi turun (`16.697 → 6.811`), tetapi porsi tidak aman justru lebih tinggi (`2.120` vs `1.636`)? *(sementara — matriks Haversine sampai Langkah 14)*
   - **Bukan *trade-off* sengaja.** Seluruh selisihnya berasal dari satu skenario, **`Stress15-s77`**, di mana **2 dari 5 seed SA terjebak di *local optimum*** (biaya sekitar `45.700`), sementara 3 seed lainnya mencapai biaya sekitar `7.390` dengan `0` porsi tidak aman. Solusi lebih baik sebenarnya ada, namun SA tidak selalu menemukannya pada tiap seed. *(Catatan: wajib diperbarui dengan angka final setelah matriks ORS & SA baru selesai di Langkah 14).*

---

## 3. Cheat-Sheet 1 Halaman (Pegang Sebelum Demo)

- **Rumus biaya eksak (`lib/risk/cost_function.dart`):**
  `100000 * unsafeRatio + 20000 * highRiskRatio + 5000 * overloadRatio + totalDistanceKm`
- **Bayesian Network (`PortionRiskBn`):**
  `umur + suhu → pertumbuhan bakteri → (+ menu) → risiko (low / medium / high)`. `unsafe` = aturan deterministik (`foodAgeMin > 240` **atau** tiba `< 10` menit sebelum `serveTimeMin`).
- **Konstanta utama:**
  - `kTrafficJamFactor = 1.5`
  - `maxFoodAgeMin = 240` (4 jam, Juknis BGN hal. 47)
  - `lateMarginMin = 10` (jadwal masak mundur) & `arrivalLeadTimeMin = 10` (fungsi biaya `lib/risk/cost_function.dart`)
  - SA (`AnnealingConfig`, `86f7e0f`): `T0 = 500.0 → 0.05`, `20.000` iterasi, gerakan *swap* dua sekolah
  - Haversine fallback: `roadFactor = 1.3`, `avgSpeedKmh = 25.0`
  - Gran Max box acuan: `800 Standar` / `1100 Jumbo` *(estimasi sekunder `[S/E]`)*; 6 sekolah nyata = `1.920` porsi.
  - Batas Juknis hal. 76: maks. **2 kendaraan roda-4** per SPPG (default demo `3 × 800` layak secara kapasitas, `2 × 800` untuk demo peringatan kekurangan 320 porsi).
- **Angka evaluasi final H1–H4:** *[sementara masih matriks Haversine; isi ulang dari `docs/EVALUATION.md` setelah Langkah 14 selesai].*
- **5 Jurnal referensi:** sudah tercantum lengkap di `README.md` (Hsu 2007, Moons 2017, Utama 2020, Wang & Jiang 2022, Syahputra 2026 — tanpa jurnal khusus BN).
