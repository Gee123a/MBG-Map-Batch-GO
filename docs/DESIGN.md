# Design: MBG-Map-Batch-GO

Status: disetujui Ivan (18 Dec 2026). Nilai bertanda **(usulan)** adalah pilihan yang sudah disetujui, dan mengikat kode mulai sekarang. Perubahan lewat revisi dokumen ini.

## 1. Prinsip

- **Operasional, bukan promosi.** Layar dipakai untuk membaca jadwal dan membandingkan metode. Kejelasan lebih penting daripada dekorasi.
- **Tenang dan konsisten.** Satu hijau sebagai aksen, satu skala jarak, sedikit bayangan. Tidak ada gradien.
- **Angka mudah dibaca.** Jam, biaya, dan porsi rata kanan dengan angka tabular.
- **Data sintetis selalu diberi label.**
- **Jujur tentang perkiraan.** Garis dan jarak yang bukan dari jalan asli diberi keterangan.

## 2. Warna (usulan)

| Token | Nilai | Dipakai untuk | Alasan |
|---|---|---|---|
| `surface` | `#F8FAFC` | latar layar | Netral dan tidak mengganggu warna rute di peta. |
| `card` | `#FFFFFF` | kartu hasil dan form | Memisahkan konten dari latar tanpa bayangan berat. |
| `primary` | `#166534` | tombol "Jalankan", teks dan ikon navigasi aktif | Kontras 7.1:1 di atas putih, jadi aman untuk label tombol 14sp. |
| `text` | `#0F172A` | teks utama | Kontras 17.9:1 di atas putih. |
| `textMuted` | `#64748B` | label, catatan, satuan | Kontras 4.8:1 di atas putih dan 4.55:1 di atas `surface`, lolos AA. |
| `safe` | `#15803D` | titik status "Aman" | Hijau tengah untuk penanda, bukan untuk teks. |
| `warn` | `#D97706` | titik status "Terlambat" | Penanda saja, bukan teks, karena kontras teks hanya 3.2:1. |
| `danger` | `#DC2626` | titik status "Tidak aman", peringatan kapasitas, garis tepi galat | Kontras 4.8:1 jika dipakai untuk teks peringatan. |
| `border` | `#E2E8F0` | garis tepi kartu dan pemisah tabel | Pemisah netral tanpa warna baru. |

**Pil status** (warna latar dan teks berpasangan, semua lulus AA):

| Status | Latar | Teks | Titik | Kontras teks |
|---|---|---|---|---|
| Aman | `#DCFCE7` | `#166534` | `safe` | 6.5:1 |
| Terlambat | `#FEF3C7` | `#92400E` | `warn` | 6.4:1 |
| Tidak aman | `#FEE2E2` | `#991B1B` | `danger` | 6.8:1 |

Alasan: status tidak hanya lewat warna (ada titik dan teks), dan teks selalu di atas latar tint yang kontrasnya cukup.

**Palet kendaraan** (urutan tetap): `#2563EB` biru, `#C2410C` oranye (5.18:1 dengan teks putih), `#7C3AED` ungu, `#0F766E` teal (5.47:1 dengan teks putih), `#DB2777` magenta. Semua warna palet lolos kontras WCAG AA (≥ 4.5:1) untuk teks putih pada badge nomor urut.
Alasan: palet ini hanya **pengodean data** untuk membedakan rute di peta dan tabel. Warnanya tidak punya arti lain. Setiap rute wajib punya **nomor urut kunjungan** dan **label kendaraan** (`K1`, `K2`, ...), jadi warna tidak menjadi satu-satunya pembeda.

## 3. Tipografi dan jarak (usulan)

- **Font:** font sistem (Roboto di Android, SF Pro di iOS). Alasan: tidak ada aset font tambahan yang perlu dimuat, dan aplikasi tetap berjalan tanpa internet.
- Judul layar 20sp tebal; judul bagian 16sp tebal; isi 14sp; catatan 12sp `textMuted`.
- Angka (jam, biaya, porsi, jarak) memakai *tabular figures* dan rata kanan. Alasan: angka di kolom yang sama harus sejajar agar mudah dibandingkan.
- **Skala jarak:** kelipatan 8dp (8, 16, 24, 32). Alasan: satu ritme untuk semua jarak.
- **Kartu:** sudut 12dp, garis tepi 1dp `border`, tanpa bayangan. Alasan: hierarki lewat jarak dan judul, bukan lewat bayangan.
- **Radius:** 12dp untuk kartu dan form, 999dp hanya untuk pil status. Alasan: radius bervariasi sesuai fungsi, tidak semuanya pill.

## 4. Komponen

- **Tombol utama:** latar `primary`, teks putih, tinggi 48dp, lebar penuh di layar Input. Saat berjalan: nonaktif dengan label "Sedang berjalan…". Alasan: tinggi 48dp melebihi target sentuh 44px.
- **Form Input:** label di atas setiap field (bukan placeholder saja). Pilihan 2–3 opsi (Suhu makanan, Jenis menu, Kondisi jalan macet) memakai `SegmentedButton` atau `ChoiceChip`; Data sekolah dan Metode tetap dropdown. Pesan galat di bawah field dengan teks `danger`. Field dikelompokkan dalam satu kartu bertajuk "Skenario", "Kendaraan", dan "Metode".
- **Hierarki layar Hasil (urutan dari atas, fokus utama tim operasional dapur SPPG):**
  1. **Ringkasan operasional** (satu kartu): status aman (`%` porsi aman, total porsi vs kapasitas total, kendaraan terpakai mis. `2/3`, jam mulai masak paling awal), data sekolah, dan peringatan `danger` jika kapasitas kurang (`capacity-warning`). Alasan: pengambil keputusan & perencana dapur langsung melihat kesiapan operasional dalam satu pandangan.
  2. **Jadwal per kendaraan** (satu kartu per `K1..Kn`): judul kendaraan dengan jam mulai masak, selesai masak, dan berangkat; daftar sekolah di bawahnya dengan kolom tetap yang sama untuk setiap kartu dan pil status yang mudah dibaca.
  3. **Perbandingan metode (Evaluasi B1–B3)** dalam bagian yang bisa dibuka/tutup (`ExpansionTile`, default tertutup agar layar utama tetap bersih untuk operasional, tetap menjaga kunci `vehicles-used-N` saat dibuka): baris metode utama disorot dengan latar `#ECFDF5` + ikon centang + teks tebal, kolom Metode tetap diam saat angka digulir, kolom angka rata kanan, header `textMuted` 12sp tebal, dan catatan jarak matriks perkiraan.
- **Status jadwal:** pil dengan titik dan teks. Jika lebih dari satu status, tampilkan semuanya, misalnya "Tidak aman, terlambat".
- **Peta:** kartu peta dengan legenda kecil di pojok kiri bawah: depot, sekolah bernomor, dan daftar `K1..Kn` dengan warna serta garis contoh. Atribusi OSM tetap terlihat.
- **Navigasi bawah:** tiga item (Input, Peta, Hasil), ikon dengan label; item aktif memakai `primary`.

## 5. Keadaan (state)

- **Memuat:** indikator kecil di dalam kartu hasil, bukan layar kosong.
- **Gagal memuat data:** kartu galat dengan pesan singkat dan saran tindakan. Tanpa stack trace.
- **Kapasitas tidak cukup:** peringatan `danger` di ringkasan kartu, dengan total porsi dan total kapasitas.
- **Data sintetis:** label "Data sintetis" di kartu ringkasan Hasil dan di legenda Peta.

## 6. Peta

- Tile: OpenStreetMap dengan atribusi "© OpenStreetMap contributors".
- Garis rute: **mengikuti jalan via Live OSRM** (`router.project-osrm.org`) untuk tampilan peta, dengan **fallback otomatis ke garis lurus** saat memuat, offline, timeout, atau pada titik sintetis yang gagal/jauh dari jalan.
- Keterangan di layar Peta dan legenda wajib mencerminkan kondisi garis yang sedang tampil (memuat garis jalan / garis jalan via OSRM / campuran / garis lurus antar titik) dan menegaskan bahwa jarak serta waktu optimasi tetap memakai `TravelMatrix` (bukan OSRM).

## 7. Aksesibilitas (usulan)

- Kontras teks minimal 4.5:1 (WCAG AA). Nilai di §2 sudah dihitung dan lulus.
- Target sentuh minimal 48dp.
- Status tidak hanya lewat warna; selalu ada teks dan titik bentuk.
- Gerakan minimal. Tidak ada animasi dekoratif; hanya indikator memuat.

## 8. Di luar cakupan sekarang

- Mode gelap, animasi khusus, ilustrasi, dan logo.
- Font kustom dan gradien.

## 9. Pemilik

- Tema global (`lib/main.dart`): Ivan.
- Layar Input, Hasil, dan navigasi (`lib/app/`): Wesley.
- Peta, marker, dan legenda (`lib/map/`): Nicholas.
