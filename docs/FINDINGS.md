# Temuan Validasi Regulasi, Data Lapangan, dan Asumsi Model

Tanggal: 18 Desember 2026  
Konteks: Verifikasi asumsi teknis `MBG-Map-Batch-GO` terhadap regulasi resmi (Kemenkes, BPOM, BGN) dan pemberitaan operasional SPPG Jemur Wonosari, Surabaya, pada tiga pilar operasional (memasak, transportasi, dan komunikasi SPPG–sekolah).

---

## 1. Tervalidasi Sumber Primer

| Aspek / Parameter | Sumber Primer | Ringkasan Ketentuan |
|---|---|---|
| **Batas umur makanan 240 menit (4 jam) & suhu > 60°C / ≥ 75°C** | **Permenkes RI No. 2 Tahun 2023** (BPK RI) | Pangan matang yang mudah rusak wajib dikonsumsi dalam 4 jam atau dipanaskan ulang minimal **75°C**; penyimpanan panas (*hot holding*) pada suhu **> 60°C** (*danger zone* 5–60°C). |
| **Tahap Pendinginan (*Resting*) sebelum pemorsian** | **Siaran Pers Resmi BGN (`bgn.go.id`) — SOP No. 015/05/00/SOP.15/09/2026** (berlaku 4 Sep 2026) | Makanan matang didinginkan di ruang khusus bersuhu maksimal **20°C** selama maksimal **1 jam**; suhu inti dan waktu awal dicatat, lalu dicatat ulang sebelum pemorsian. *(Catatan: SOP 015 hanya mengatur pendinginan, bukan batas 4 jam, packing, atau suhu masak 75°C).* |

---

## 2. Didukung Berita Kredibel / Salinan Dokumen (Belum Dibaca dari PDF Juknis Primer)

| Aspek | Sumber Sekunder | Temuan |
|---|---|---|
| **Kebijakan 4 jam BGN sejak matang** | Kompas, Antara (Agu 2026) | BGN menerapkan *Rules of 4 Hours* terhitung sejak makanan selesai dimasak, disertai kewajiban label waktu aman konsumsi. *(Teks primer SE Kepala BGN No. 16/2026 belum dibuka langsung).* |
| **Radius ~6 km, ~30 menit, & kuota 2.500–3.000 porsi/SPPG** | Salinan SK 63/2025 (Scribd), Radar Malang, pemberitaan Kepkep BGN 244/2025 | Cakupan radius 6 km / ~30 menit tempuh dan standar 2.500–3.000 porsi/SPPG (naik ke 3.000 bila juru masak bersertifikat BNSP) selaras dengan skala simulasi aplikasi. |
| **SPPG Jemur Wonosari & 6 sekolah** | Liputan *Jawa Pos* & `kemenkopangan.go.id` | Lokasi (Jl. Jemur Andayani XV No. 12, Surabaya) dan sekolah sekitar (SD Taquma, SMPN 13, SMAN 10, PAUD/KB) cocok dengan `assets/data/schools.json`. |
| **Transportasi (mobil boks & kapasitas ~1.000–1.300 ompreng)** | Media & karoseri boks MBG (*mobil123*, testimoni driver) | Armada wajib mobil boks tertutup khusus makanan matang; kapasitas pickup boks ~1.000–1.050 ompreng (hingga ~1.200–1.300 pada boks lebih besar) mendekati default `vehicleCapacity = 1100`. |
| **Komunikasi & serah terima (PIC, BAST, penarikan ompreng)** | Liputan daerah & contoh dokumen BAST/MoU | Koordinasi harian di lapangan umumnya memakai WA/PIC sekolah dan BAST serah terima/penarikan ompreng, namun belum ada prosedur baku yang terverifikasi dari juknis resmi. |

---

## 3. Asumsi Tim & Gap terhadap Kondisi Lapangan

1. **Tahap pendinginan (*resting* ≤ 60 menit) belum dimodelkan:** `CookingTimes` saat ini hanya memiliki `cookDurationMin = 60` dan `loadingMin = 15`, belum memasukkan jendela pendinginan SOP 015/2026 sebelum pemorsian.
2. **Durasi masak (`60` mnt), muat (`15` mnt), dan margin tiba (`10` mnt):** Tetap asumsi parameter tim; tidak ada angka menit baku yang ditemukan di sumber primer yang terbaca.
3. **Single-rit (`1` kendaraan = `1` rute) vs multi-rit:** Praktik SPPG di lapangan sering memakai multi-rit antar kloter (PAUD/SD pagi lalu SMP/SMA siang); model optimasi sekarang baru mendukung 1 rit per kendaraan.
4. **Total porsi harian tidak sinkron:** `schools.json` mencatat **1.920 porsi** (6 sekolah), sedangkan wawancara kepala SPPG Jemur Wonosari di *Jawa Pos* menyebut produksi **~3.364 anak / > 4.000 paket/hari** (termasuk kelompok non-sekolah/posyandu).
5. **Probabilitas CPT Bayesian Network (`PortionRiskBn`):** Struktur variabel (umur, suhu, menu santan/telur) sesuai prinsip Kemenkes/BPOM, tetapi angka probabilitas CPT adalah *prior* asumsi tim (bukan hasil uji lab).
6. **Matriks waktu tempuh (`travel_matrix.json`):** Masih memakai fallback **Haversine × 1.3** (`haversine_fallback_ors_down`), bukan waktu tempuh jalan aktual.

---

## 4. Tindak Lanjut yang Disarankan

- **Validasi Juknis PDF Primer:** Dokumen juknis BGN (`cdn-web.bgn.go.id/juknis/01KFZQGR85YKY1HRMNDK4RRM1P.pdf`) sudah ditemukan dan dapat diekstrak jika perlu memverifikasi aturan jumlah kendaraan, kapasitas, durasi, serta SOP serah terima secara langsung.
- **Konfirmasi Lapangan SPPG:** Wawancara 30 menit dengan pengelola SPPG Jemur Wonosari tetap diperlukan sebelum pengembangan fitur produksi (multi-rit, tahap resting, input sekolah dinamis, BAST/penarikan ompreng).

---

## Sumber Rujukan

- Permenkes RI Nomor 2 Tahun 2023 (BPK RI): <https://peraturan.bpk.go.id/Download/301587/Permenkes%20Nomor%202%20Tahun%202023.pdf>
- Siaran Pers BGN — SOP Pendinginan Makanan SPPG (`015/05/00/SOP.15/09/2026`): <https://www.bgn.go.id/news/siaran-pers/bgn-terbitkan-sop-pendinginan-makanan-untuk-perkuat-keamanan-pangan-di-sppg>
- Kompas (Agu 2026), *BGN Terapkan Rules of 4 Hours, MBG Harus Dimakan Maksimal 4 Jam Usai Matang*: <https://nasional.kompas.com/read/2026/08/11/11480071/bgn-terapkan-rules-of-4-hours-mbg-harus-dimakan-maksimal-4-jam-usai-matang>
- Antara Jogja, *BGN Memberlakukan Batas Waktu Konsumsi MBG Maksimal 4 Jam Setelah Matang*: <https://jogja.antaranews.com/berita/847461/bgn-memberlakukan-batas-waktu-konsumsi-mbg-maksimal-4-jam-setelah-matang>
- Jawa Pos, *Dapur yang Tak Pernah Tidur: Cerita SPPG Jemur Wonosari Surabaya Meracik Ribuan Menu MBG Setiap Hari*: <https://www.jawapos.com/features/2512180279/dapur-yang-tak-pernah-tidur-cerita-sppg-jemur-wonosari-surabaya-meracik-ribuan-menu-mbg-setiap-hari>
- Salinan SK Nomor 63 Tahun 2025 tentang Juknis Banper Program MBG (Scribd): <https://id.scribd.com/document/911142329/SK-Nomor-63-Tahun-2025-Tentang-Juknis-Banper-Program-MBG>
- Radar Malang, *Target Pembangunan SPPG dari BGN*: <https://radarmalang.jawapos.com/kabupaten-malang/816924609/target-pembangunan-satuan-pelayanan-pemenuhan-gizi-sppg-dari-badan-gizi-nasional-bgn-di-kabupaten-malang-masih-kurang-89-titik-sppg>
