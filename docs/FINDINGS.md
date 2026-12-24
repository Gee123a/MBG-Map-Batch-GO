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

1. **Tahap pendinginan (*resting* ≤ 60 menit) belum dimodelkan (SOP 015, bukan juknis):** Lama masak pada `CookingTimes` kini mengikuti jumlah porsi (**antrean satu dapur `1.000` porsi/jam — asumsi tim, bukan tetap `60` menit per rute**; diterapkan lewat `applyKitchenQueue` / `CookingPlan`) ditambah `loadingMin = 15`, namun belum memasukkan jendela pendinginan SOP 015/2026 sebelum pemorsian.
2. **Laju masak (`1.000` porsi/jam), muat (`15` mnt), dan margin tiba (`10` mnt):** Tetap asumsi parameter tim; tidak ada angka menit baku yang ditemukan di sumber primer yang terbaca.
3. **Single-rit (`1` kendaraan = `1` rute) vs multi-rit:** Juknis (hal. 46–47) mengatur pengiriman bertahap (2 atau 3 tahap), tetapi tidak menyebut berapa rit per kendaraan. Model sekarang hanya mendukung 1 rit per kendaraan. Ini tetap asumsi sampai ada konfirmasi lapangan.
4. **Total porsi harian tidak sinkron:** `schools.json` mencatat **1.920 porsi** (6 sekolah), sedangkan wawancara kepala SPPG Jemur Wonosari di *Jawa Pos* menyebut produksi **~3.364 anak / > 4.000 paket/hari** (termasuk kelompok non-sekolah/posyandu).
5. **Probabilitas CPT Bayesian Network (`PortionRiskBn`):** Struktur variabel (umur, suhu, menu santan/telur) sesuai prinsip Kemenkes/BPOM, tetapi angka probabilitas CPT adalah *prior* asumsi tim (bukan hasil uji lab).
6. **Matriks waktu tempuh (`travel_matrix.json`):** Masih memakai fallback **Haversine × 1.3** (`haversine_fallback_ors_down`), bukan waktu tempuh jalan aktual.

---

## 4. Tindak Lanjut yang Disarankan

- **Juknis PDF sudah dibaca (lihat bagian 1b).** Yang masih belum terjawab dari juknis: kapasitas ompreng per kendaraan, durasi masak per menit, dan prosedur penarikan ompreng. Perlu konfirmasi lapangan atau dokumen lain (misalnya lampiran 10 jika memuat spesifikasi kendaraan).
- **Konfirmasi Lapangan SPPG:** Wawancara 30 menit dengan pengelola SPPG Jemur Wonosari tetap diperlukan sebelum pengembangan fitur produksi (multi-rit, tahap resting, input sekolah dinamis, BAST/penarikan ompreng).

---

## 5. Dimensi Kendaraan, Muatan Tray, dan Suhu (Juknis Lampiran 10 + Estimasi Fisika)

Label: **[P] Primer Juknis** (teks/gambar PDF Juknis, dibaca 18 Des 2026), **[S] Sekunder Karoseri** (spec pasar/media, belum diverifikasi), **[E] Estimasi Fisika/Teknik** (hitungan kita, bukan regulasi).

### 5.1 Dimensi box dan kendaraan

| Item | Label | Sumber / nilai |
|---|---|---|
| Food tray 22 × 28 × 6 cm, 5 cekungan, stainless 304/316 | [P] | Juknis hal. 54, 56 |
| Box mobil catering contoh, panjang ~2.650–2.800 mm, lebar dalam ~1.410 mm, tinggi box belum terbaca pasti | [P] (sebagian) | Juknis hal. 176, Lampiran 10 (dibaca dari gambar; angka pada gambar dapat terbaca beda) |
| Spesifikasi box aluminium: dinding aluminium solid, atap galvanil min 0,9 mm, rak makanan besi dengan stainless, **tidak ada baris spesifikasi insulasi** | [P] | Juknis hal. 177–178 |
| Juknis menulis "contoh spesifikasi mobil di lampiran 6", padahal Lampiran 6 berisi gambar teknis bangunan SPPG. Rujukan kendaraan yang benar adalah Lampiran 10 | [P] | Juknis hal. 106 vs hal. 136–150 |
| Dimensi roda-2 dan roda-3 (Viar, tas thermal) | belum ada | Tidak ditemukan di Juknis |
| Gran Max Box 237×155×129 cm, Suzuki New Carry Box 260×175×140 cm, Isuzu Traga Box 290×170×160 cm | [S] | Spec karoseri dan pasar; belum diverifikasi ke sumber resmi |

### 5.2 Muatan tray per kendaraan

- **Footprint:** lantai ~1,41 × 2,65 m (dari Lampiran 10) dibagi footprint tray 0,22 × 0,28 m ≈ **60 tray per lapis** tanpa celah **[E]**. Dengan rel rak dan lorong, sekitar **45–50 tray per lapis [E]**.
- **Jumlah lapis untuk 1.100 tray:** sekitar **18–22 lapis** **[E]**. Tinggi tumpukan ±1,1–1,4 m (tinggi tray 6 cm). Tinggi ruang dalam box belum terbaca pasti dari gambar **[P, belum pasti]**, jadi angka ini bergantung pada konfirmasi tinggi dalam box.
- **Kesimpulan:** 1.100 tray per box 4-roda **layak secara ruang** menurut hitungan geometri, tetapi perlu konfirmasi tinggi box dan desain rak. Angka 1.000–1.050 dari media hanya [S].
- **Roda-2 dan roda-3:** tidak ada angka primer. Hitungan [S] (roda-3 Viar 286–482 tray, tas thermal 4–10 tray) belum dapat dikonfirmasi dari Juknis.

### 5.3 Suhu aman dan penurunan dari `stop cooking` ke `packed`

- **Batas suhu:** matang inti minimal 75°C [P, Permenkes 2/2023 hanya dari ringkasan pencarian, belum dibuka langsung]; hot holding > 60°C [P, ringkasan]; danger zone 5–60°C [sekunder, Kemenkes/BPOM]; batas konsumsi 4 jam sejak dimasak [P, Juknis hal. 47].
- **Pendinginan (resting):** ruang ≤ 20°C, maksimal 1 jam, suhu inti dicatat [P, SOP 015/05/00/SOP.15/09/2026, press release BGN].
- **Kurva pendinginan:** menurut hukum Newton dengan k ≈ 0,015/menit, suhu 80°C menjadi 67,9°C (15 mnt), 58,3°C (30 mnt), 50,5°C (45 mnt), 44,4°C (60 mnt) **[E]**. Hitungan ini konsisten secara aritmetika. Nilai k **belum bersumber** dan perlu uji lapangan.
- **Pengemasan (packing):** tidak ada angka suhu di Juknis **[belum ada sumber]**.

### 5.4 Kehilangan panas saat transit 30 menit (suhu luar ~30°C)

| Jenis kendaraan | Asumsi k (per menit) | Dasar | Penurunan 55°C | Penurunan 65°C |
|---|---|---|---|---|
| Box PU foam (berinsulasi) | 0,008 | [E], tidak ada di Juknis | −5,3°C | −7,5°C |
| Tas thermal roda-2 | 0,012 | [E] | −7,6°C | −10,6°C |
| Box aluminium non-insulasi (sesuai spek Juknis hal. 177–178) | 0,025 | [E] | −13,2°C | −18,5°C |
| Motor terbuka tanpa insulasi | 0,040 | [E] | −17,5°C | −24,5°C |

- Box aluminium dalam Juknis tidak menyebut insulasi, jadi baris ketiga adalah yang paling sesuai dengan spesifikasi Juknis. Baris pertama hanya berlaku bila box dengan insulasi dipakai.
- Nilai k untuk semua baris adalah estimasi fisika **[E]**, belum diukur.

### 5.5 Implikasi untuk model

- Spesifikasi box Juknis tanpa insulasi berarti risiko transit lebih tinggi daripada skenario "berinsulasi". Variabel jenis kendaraan dan suhu transit sebaiknya masuk ke model risiko, dengan label asumsi.
- Perlu konfirmasi lapangan: tinggi dalam box, jenis insulasi (jika ada), dan waktu tempuh aktual.

---

### 5.6 Kendaraan acuan: Gran Max (keputusan tim, 18 Des 2026)

Keputusan: kendaraan acuan model adalah **Daihatsu Gran Max Box**, berdasarkan pengalaman tim yang lebih sering menggunakannya. Label: **[S] Sekunder** (dimensi dan spec pasar, belum diverifikasi dari Juknis).

| Item | Label | Nilai |
|---|---|---|
| Dimensi box Gran Max | [S] | 237 × 155 × 129 cm (dari spec pasar, belum diverifikasi) |
| Volume teoritis | [E] | ≈ 4,74 m³ ÷ 4.168 cm³ per tray ≈ **1.137 tray** (metode volume) |
| Muat per lapis | [E] | Lantai 1,55 × 2,37 m ÷ 0,22 × 0,28 m ≈ **59 tray** tanpa celah; ≈ 43 tray dengan efisiensi rak 72% |
| Jumlah lapis | [E] | Tinggi ruang ±1,1–1,2 m ÷ pitch 6,5 cm ≈ **17 lapis** |
| Muat realistis | [E] | **≈ 730–820 tray** per box (metode lapis dengan efisiensi 72%; metode volume dengan efisiensi 72% memberi ~819) |
| Insulasi | [S/E] | Spec Juknis hal. 177–178 (box aluminium tanpa baris insulasi) dianggap berlaku. Gran Max box standar diasumsikan **non-insulasi** sampai ada konfirmasi karoseri |
| Penurunan suhu 30 mnt, non-insulasi (k ≈ 0,025) | [E] | 55°C → 41,8°C (−13,2°C); 65°C → 46,5°C (−18,5°C) |

**Implikasi penting (dari Juknis hal. 76):**
- Juknis membatasi SPPG maksimal **2 kendaraan roda-4**, **1 roda-3**, dan **2 roda-2**. Dengan Gran Max, 2 unit hanya memuat ±1.460–1.640 tray. Angka ini di bawah 2.500 penerima per SPPG dan di bawah 1.920 porsi total 6 sekolah Jemur Wonosari.
- Untuk 1.920 porsi perlu sekitar **3 Gran Max**, atau 2 Gran Max ditambah 1 roda-3. Itu masih dalam batas Juknis hanya jika roda-3 dipakai sebagai tambahan. Kemungkinan lain: multi-rit (Juknis hal. 47 menyebut dua atau tiga tahap pengiriman).
- **Default `vehicleCapacity = 1100` di kode belum sesuai Gran Max.** Angka 1.100 berasal dari kelas Suzuki/Isuzu, bukan Gran Max. Perubahan default adalah keputusan pemilik kode (lib/app dan lib/data), belum diubah di repo.

**Catatan jujur:** Angka Gran Max dari Ivan (819 riil, 950–1.050 dengan atap tinggi) belum ada sumber primer. Hitungan di atas hanya estimasi geometri.

---

### 5.7 Pencarian lanjutan: dimensi box dan insulasi (18 Des 2026)

Hasil ini menggantikan klaim sebelumnya bila bertentangan. Label tetap [P] primer, [S] sekunder, [E] estimasi.

| Klaim | Label | Hasil verifikasi |
|---|---|---|
| Ruang dalam Gran Max `2.370 × 1.550 × 1.285 mm` (`daya-daihatsu.com`) | [S], **tidak terverifikasi** | Pencarian hanya menemukan tabel di blog 2009 dengan angka 2370/1550/1285, tanpa kepastian varian. Sumber resmi Daihatsu Indonesia (`daihatsu.co.id`) menyebut **bak pickup 2.350 × 1.585 mm, tinggi bak 300–360 mm**. Itu bak pickup, bukan box. |
| Box karoseri MBG `222–250 × 145–165 × 120–165 cm` | [S] | Ftnews, Ultima Karoseri. Vendor tidak konsisten dan belum diverifikasi. |
| Konstruksi box distribusi: aluminium solid, lantai plat SPHC 1,5–1,8 mm, rak besi/stainless atau PVC food grade | [P] (sebagian) | Juknis hal. 177–178 (tabel spesifikasi "Contoh Spesifikasi Kendaraan Distribusi MBG (Box Aluminium)"). Tidak ada baris insulasi. |
| Insulasi PU injection (Julang Karya), panel sandwich (InovaKit, Mitra Inovakit) | [S] | Klaim pemasaran. Tidak ada nilai U, ketebalan, atau uji suhu yang bisa dicek. |
| Panel PU 40–45 kg/m³ tebal 50–60 mm | [S], belum diverifikasi | Hanya dari klaim vendor. |
| Dampak panel 50–60 mm terhadap ruang dalam: −10 sampai −12 cm per dimensi | [E] | Hitungan dari ketebalan panel; kira-kira −12 sampai −15% volume. |
| Syarat pengadaan e-Katalog/Inaproc (SRUT, SKRB, garansi ≥ 1 tahun) | [S], belum diverifikasi | Belum ada sumber yang dibuka. |

**Kapasitas Gran Max, dibagi menurut dimensi box yang terverifikasi:**
- Box standar tinggi 129 cm (klaim 237 × 155 × 129 cm, belum terverifikasi): **~730–820 tray** [E].
- Box karoseri tinggi 165 cm (250 × 165 × 165 cm, vendor): **~1.100–1.180 tray** [E].
- Tinggi box menentukan kapasitas. Angka 1.100 di kode hanya cocok dengan box tinggi sekitar 165 cm.

**Status bukti:** belum ada dimensi box Gran Max yang terverifikasi dari sumber primer. Insulasi box SPPG belum ditemukan dalam regulasi. Penilaian kapasitas dan termal tetap bergantung pada konfirmasi karoseri.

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
