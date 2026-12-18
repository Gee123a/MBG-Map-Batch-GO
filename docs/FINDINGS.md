# Temuan Validasi Regulasi, Data Lapangan, dan Asumsi Model

Tanggal: 18 Desember 2026  
Konteks: Verifikasi asumsi teknis `MBG-Map-Batch-GO` terhadap regulasi resmi (Kemenkes, BPOM, BGN) dan pemberitaan operasional SPPG Jemur Wonosari, Surabaya.

---

## 1. Parameter yang Tervalidasi Sumber Resmi / Liputan Kredibel

| Parameter di Aplikasi | Dasar / Sumber | Catatan Verifikasi |
|---|---|---|
| **Batas umur makanan 240 menit (4 jam) sejak matang** (`CookingTimes.maxFoodAgeMin = 240`) | **Permenkes No. 2 Tahun 2023** (BPK RI) & kebijakan **BGN *Rules of 4 Hours*** (Kompas, Antara, rujukan SE Kepala BGN No. 16 Tahun 2026) | Tervalidasi primer di lampiran Permenkes 2/2023: pangan matang mudah rusak wajib habis dalam 4 jam atau dipanaskan ulang ≥ 75°C. Kebijakan BGN menghitung 4 jam sejak selesai dimasak dan mewajibkan label waktu aman. *(Catatan jujur: PDF teks primer SE BGN No. 16/2026 belum dibuka langsung.)* |
| **Suhu aman (> 60°C) vs zona bahaya (5–60°C) & menu santan/telur** (`PortionRiskBn`) | Pedoman higiene sanitasi pangan **Kemenkes RI** (Permenkes 2/2023) & **BPOM** | *Hot holding* > 60°C dan *danger zone* 5–60°C sesuai regulasi. Olahan telur dan santan termasuk pangan cepat rusak (*perishable*) berisiko tinggi bila berada di suhu ruang > 4 jam. |
| **Lokasi SPPG Jemur Wonosari & daftar 6 sekolah** (`assets/data/schools.json`) | Liputan **Jawa Pos** & **`kemenkopangan.go.id`** | Alamat dapur (Jl. Jemur Andayani XV No. 12, Surabaya) serta sekolah penerima (antara lain SD Taquma, SMPN 13 Surabaya, SMAN 10 Surabaya, PAUD/KB sekitar) cocok dengan dataset nyata yang dipakai aplikasi. |
| **Radius layanan ~6 km, waktu tempuh ~30 menit, dan pengantaran kloter** | Rujukan **SK Juknis Banper BGN No. 63/2025** (salinan Scribd) & pemberitaan (**Radar Malang**) | Cakupan radius 6 km dan pengantaran bertahap sesuai jenjang pendidikan (PAUD/TK/SD kelas rendah pagi, SD atas/SMP/SMA siang) selaras dengan desain skenario aplikasi. |

---

## 2. Asumsi Tim & Gap Lapangan (Perlu Konfirmasi SPPG)

1. **Total porsi harian tidak sinkron:** Dataset `schools.json` mencatat **1.920 porsi** (6 sekolah), sedangkan wawancara kepala SPPG Jemur Wonosari di *Jawa Pos* menyebut produksi mencapai **~3.364 anak / > 4.000 paket per hari** (termasuk kelompok non-sekolah/posyandu).
2. **Single-rit vs multi-rit:** Model optimasi saat ini mengasumsikan **1 kendaraan = 1 rute sekali jalan** (`single-trip`). Di praktik BGN, kendaraan sering melakukan **multi-rit** (mengantar kloter PAUD/SD pagi lalu kembali memuat kloter SMP/SMA siang).
3. **Durasi masak (`60` menit), muat (`15` menit), dan margin tiba (`10` menit):** Nilai default di `CookingTimes` adalah asumsi parameter tim; SOP publik BGN hanya mengatur jendela waktu dini hari (sekitar 02.00–05.00 WIB) tanpa angka baku menit per batch.
4. **Probabilitas CPT Bayesian Network (`PortionRiskBn`):** Struktur variabelnya (umur makanan, suhu, jenis menu) valid secara ilmiah, tetapi angka probabilitas di tabel CPT adalah *prior* asumsi tim (bukan hasil uji lab mikrobiologi).
5. **Matriks waktu tempuh (`assets/data/travel_matrix.json`):** Masih memakai fallback **Haversine × 1.3** (`haversine_fallback_ors_down`) karena OpenRouteService sempat down saat pengambilan data, bukan waktu tempuh jalan aktual (kecuali polyline tampilan peta yang memakai Live OSRM).

---

## 3. Implikasi untuk Presentasi & Pengembangan Lanjutan

- **Bahasa klaim di UI & presentasi ALP:** Gunakan frasa *"sesuai kebijakan 4 jam BGN dan Permenkes 2/2023"* untuk batas 240 menit dan risiko suhu/menu, serta nyatakan secara transparan bahwa `60m/15m`, `1 rit`, dan `CPT BN` adalah asumsi parameter model studi kasus.
- **Syarat sebelum adopsi nyata di SPPG / BGN:** Lakukan wawancara 30 menit dengan pengelola dapur SPPG Jemur Wonosari untuk mengonfirmasi porsi riil per sekolah, durasi masak/muat aktual, pola multi-rit, dan alur kerja harian sebelum membangun fitur CRUD sekolah, tracking driver, atau log kepatuhan resmi.

---

## Sumber Rujukan yang Diperiksa

- Permenkes RI Nomor 2 Tahun 2023 (BPK RI): <https://peraturan.bpk.go.id/Download/301587/Permenkes%20Nomor%202%20Tahun%202023.pdf>
- Kompas (Agu 2026), *BGN Terapkan Rules of 4 Hours, MBG Harus Dimakan Maksimal 4 Jam Usai Matang*: <https://nasional.kompas.com/read/2026/08/11/11480071/bgn-terapkan-rules-of-4-hours-mbg-harus-dimakan-maksimal-4-jam-usai-matang>
- Antara Jogja, *BGN Memberlakukan Batas Waktu Konsumsi MBG Maksimal 4 Jam Setelah Matang*: <https://jogja.antaranews.com/berita/847461/bgn-memberlakukan-batas-waktu-konsumsi-mbg-maksimal-4-jam-setelah-matang>
- Jawa Pos, *Dapur yang Tak Pernah Tidur: Cerita SPPG Jemur Wonosari Surabaya Meracik Ribuan Menu MBG Setiap Hari*: <https://www.jawapos.com/features/2512180279/dapur-yang-tak-pernah-tidur-cerita-sppg-jemur-wonosari-surabaya-meracik-ribuan-menu-mbg-setiap-hari>
- Salinan SK Nomor 63 Tahun 2025 tentang Juknis Banper Program MBG (Scribd): <https://id.scribd.com/document/911142329/SK-Nomor-63-Tahun-2025-Tentang-Juknis-Banper-Program-MBG>
- Radar Malang, *Target Pembangunan SPPG dari BGN*: <https://radarmalang.jawapos.com/kabupaten-malang/816924609/target-pembangunan-satuan-pelayanan-pemenuhan-gizi-sppg-dari-badan-gizi-nasional-bgn-di-kabupaten-malang-masih-kurang-89-titik-sppg>
