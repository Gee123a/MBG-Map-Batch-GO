# Temuan Validasi Regulasi, Data Lapangan, dan Asumsi Model

Tanggal: 18 Desember 2026  
Konteks: Verifikasi asumsi teknis `MBG-Map-Batch-GO` terhadap regulasi resmi (Kemenkes, BPOM, BGN) dan pemberitaan operasional SPPG Jemur Wonosari, Surabaya, pada tiga pilar operasional (memasak, transportasi, dan komunikasi SPPG–sekolah).

---

## 1. Tervalidasi Sumber Primer

| Aspek / Parameter | Sumber Primer | Ringkasan Ketentuan |
|---|---|---|
| **Batas umur makanan 240 menit (4 jam) & suhu > 60°C / ≥ 75°C** | **Juknis BGN (PDF, hal. 47)** untuk batas 4 jam. **Permenkes 2/2023**: dikutip dari ringkasan pencarian, **belum dibuka langsung** (angka 75°C belum terverifikasi dari teks PDF). | Pangan matang yang mudah rusak wajib dikonsumsi dalam 4 jam atau dipanaskan ulang minimal **75°C**; penyimpanan panas (*hot holding*) pada suhu **> 60°C** (*danger zone* 5–60°C). |
| **Tahap Pendinginan (*Resting*) sebelum pemorsian** | **Siaran Pers Resmi BGN (`bgn.go.id`) — SOP No. 015/05/00/SOP.15/09/2026** (berlaku 4 Sep 2026) | Makanan matang didinginkan di ruang khusus bersuhu maksimal **20°C** selama maksimal **1 jam**; suhu inti dan waktu awal dicatat, lalu dicatat ulang sebelum pemorsian. *(Catatan: SOP 015 hanya mengatur pendinginan, bukan batas 4 jam, packing, atau suhu masak 75°C).* |

---

## 1b. Hasil Baca Juknis BGN (PDF Primer, 18 Des 2026)

Sumber: `cdn-web.bgn.go.id/juknis/01KFZQGR85YKY1HRMNDK4RRM1P.pdf` (286 halaman, dibaca dengan pypdf). Nomor hal. mengikuti nomor halaman cetak di dokumen.

| Aspek | Hal. | Ketentuan dalam juknis |
|---|---|---|
| Radius & tempuh | 22, 24–26 | Radius maks. 6 km dan/atau tempuh maks. 30 menit. Penerima maks. 2.500 (2.000 peserta didik + 500 kelompok 3B); naik ke 3.000 bila juru masak bersertifikat BNSP. |
| Kendaraan | 76 | Jumlah dan jenis disesuaikan kebutuhan. Maksimal 2 roda-4 dan/atau 1 roda-3 dan/atau 2 roda-2. Contoh spesifikasi di lampiran 10. **Tidak ada angka kapasitas per kendaraan.** |
| Mobil pengantaran | 106 | Makanan diantar dengan kendaraan berbox tertutup. Spesifikasi lampiran 6 bersifat opsional. |
| Food tray | 54, 56 | Stainless 304/316, 5 cekungan, 22×28×6 cm. |
| Jadwal penyiapan & distribusi | 46–47 | Food preparation 02.00; memasak tahap 1 mulai 03.00; tahap 1 test food dan pemorsian 05.00–06.30; pengiriman tahap 1 (TK, PAUD, SD 1–3) 07.30; tahap 2 (SD 4–6) 09.00; tahap 3 (SMP, SMA, ibu hamil, menyusui, balita) 10.30; pengambilan alat makan 13.00–15.00. |
| Tahapan pengiriman | 47 | Dua tahap: persiapan mulai 04.00. Tiga tahap: persiapan mulai 06.00. Ini menunjukkan **multi-tahap ada dalam juknis**, tetapi jumlah rit per kendaraan **tidak disebut**. |
| Batas konsumsi | 47 | Masakan harus dikonsumsi paling lama 4 jam setelah dimasak. |
| Label | 102 | Label batas waktu maksimal konsumsi dicantumkan pada food tray. |
| Distribusi | 106 | Food tray ditutup. Selama distribusi makanan dilarang dibuka atau dipindahkan dari food tray. |
| Pengawasan menu | 47 | Pengawas gizi mengecek warna, rasa, aroma, dan tekstur sebelum diantar. Sampel disimpan di setiap waktu pengantaran (lampiran 21). |
| Alergi | 38 | SPPG wajib mengidentifikasi penerima manfaat yang punya alergi, intoleransi, atau fobia makanan, lalu menyediakan alternatif. |
| Keracunan | 107 | Hentikan produksi dan distribusi, amankan dan tarik makanan yang diduga penyebab. |
| BAST | 49, 64, 80–81 | BAST di juknis berkaitan dengan dana dan pertanggungjawaban. **Tidak ada BAST untuk serah terima atau penarikan ompreng.** |

**Tidak ditemukan dalam juknis:** durasi masak dalam menit, lama muat 15 menit, jumlah ompreng per mobil, mekanisme penarikan ompreng, dan kanal komunikasi harian dengan PIC sekolah. Jendela pendinginan 1 jam dan suhu 20°C ada di SOP 015 (press release BGN), bukan di juknis ini.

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

1. **Tahap pendinginan (*resting* ≤ 60 menit) belum dimodelkan (SOP 015, bukan juknis):** `CookingTimes` saat ini hanya memiliki `cookDurationMin = 60` dan `loadingMin = 15`, belum memasukkan jendela pendinginan SOP 015/2026 sebelum pemorsian.
2. **Durasi masak (`60` mnt), muat (`15` mnt), dan margin tiba (`10` mnt):** Tetap asumsi parameter tim; tidak ada angka menit baku yang ditemukan di sumber primer yang terbaca.
3. **Single-rit (`1` kendaraan = `1` rute) vs multi-rit:** Juknis (hal. 46–47) mengatur pengiriman bertahap (2 atau 3 tahap), tetapi tidak menyebut berapa rit per kendaraan. Model sekarang hanya mendukung 1 rit per kendaraan. Ini tetap asumsi sampai ada konfirmasi lapangan.
4. **Total porsi harian tidak sinkron:** `schools.json` mencatat **1.920 porsi** (6 sekolah), sedangkan wawancara kepala SPPG Jemur Wonosari di *Jawa Pos* menyebut produksi **~3.364 anak / > 4.000 paket/hari** (termasuk kelompok non-sekolah/posyandu).
5. **Probabilitas CPT Bayesian Network (`PortionRiskBn`):** Struktur variabel (umur, suhu, menu santan/telur) sesuai prinsip Kemenkes/BPOM, tetapi angka probabilitas CPT adalah *prior* asumsi tim (bukan hasil uji lab).
6. **Matriks waktu tempuh (`travel_matrix.json`):** Masih memakai fallback **Haversine × 1.3** (`haversine_fallback_ors_down`), bukan waktu tempuh jalan aktual.

---

## 4. Tindak Lanjut yang Disarankan

- **Juknis PDF sudah dibaca (lihat bagian 1b).** Yang masih belum terjawab dari juknis: kapasitas ompreng per kendaraan, durasi masak per menit, dan prosedur penarikan ompreng. Perlu konfirmasi lapangan atau dokumen lain (misalnya lampiran 10 jika memuat spesifikasi kendaraan).
- **Konfirmasi Lapangan SPPG:** Wawancara 30 menit dengan pengelola SPPG Jemur Wonosari tetap diperlukan sebelum pengembangan fitur produksi (multi-rit, tahap resting, input sekolah dinamis, BAST/penarikan ompreng).

---

## Sumber Rujukan

- Juknis BGN Penyelenggaraan MBG (PDF, 286 hal.): <https://cdn-web.bgn.go.id/juknis/01KFZQGR85YKY1HRMNDK4RRM1P.pdf>
- Permenkes RI Nomor 2 Tahun 2023 (BPK RI): <https://peraturan.bpk.go.id/Download/301587/Permenkes%20Nomor%202%20Tahun%202023.pdf>
- Siaran Pers BGN — SOP Pendinginan Makanan SPPG (`015/05/00/SOP.15/09/2026`): <https://www.bgn.go.id/news/siaran-pers/bgn-terbitkan-sop-pendinginan-makanan-untuk-perkuat-keamanan-pangan-di-sppg>
- Kompas (Agu 2026), *BGN Terapkan Rules of 4 Hours, MBG Harus Dimakan Maksimal 4 Jam Usai Matang*: <https://nasional.kompas.com/read/2026/08/11/11480071/bgn-terapkan-rules-of-4-hours-mbg-harus-dimakan-maksimal-4-jam-usai-matang>
- Antara Jogja, *BGN Memberlakukan Batas Waktu Konsumsi MBG Maksimal 4 Jam Setelah Matang*: <https://jogja.antaranews.com/berita/847461/bgn-memberlakukan-batas-waktu-konsumsi-mbg-maksimal-4-jam-setelah-matang>
- Jawa Pos, *Dapur yang Tak Pernah Tidur: Cerita SPPG Jemur Wonosari Surabaya Meracik Ribuan Menu MBG Setiap Hari*: <https://www.jawapos.com/features/2512180279/dapur-yang-tak-pernah-tidur-cerita-sppg-jemur-wonosari-surabaya-meracik-ribuan-menu-mbg-setiap-hari>
- Salinan SK Nomor 63 Tahun 2025 tentang Juknis Banper Program MBG (Scribd): <https://id.scribd.com/document/911142329/SK-Nomor-63-Tahun-2025-Tentang-Juknis-Banper-Program-MBG>
- Radar Malang, *Target Pembangunan SPPG dari BGN*: <https://radarmalang.jawapos.com/kabupaten-malang/816924609/target-pembangunan-satuan-pelayanan-pemenuhan-gizi-sppg-dari-badan-gizi-nasional-bgn-di-kabupaten-malang-masih-kurang-89-titik-sppg>
