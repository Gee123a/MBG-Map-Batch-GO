# Design: MBG-Map-Batch-GO

Status: disetujui Ivan (18 Dec 2026); disinkronkan 21 Dec 2026 dengan **Peta Satu Layar** (`ux-audit/map-first-ui`, menunggu review Wesley untuk `lib/app/`). Nilai bertanda **(usulan)** adalah pilihan yang sudah disetujui, dan mengikat kode mulai sekarang. Perubahan lewat revisi dokumen ini.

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

- **Tombol utama:** latar `primary`, teks putih, tinggi 48dp. Di `MapFirstWorkspace`, tombol **`Terapkan & Hitung`** di editor parameter menonaktifkan diri dengan label `"Sedang menghitung…"` saat solver berjalan.
- **Peta Satu Layar (`MapFirstWorkspace`, aktif di `AppShell` pada branch `ux-audit/map-first-ui`):**
  - **Kanvas peta penuh:** `MbgMapView` dengan `showLegend: false` (legenda sudut disembunyikan agar peta bersih; atribusi OSM tetap tampil) dan `onSchoolTap` aktif.
  - **Bilah parameter mengambang (`top-param-bar`):** chip ringkas aktif (`6 Sekolah` / `N Sintetis` / `Data pengguna`, `3×800` default Gran Max, suhu, kondisi jalan `Lancar`/`Macet`) + ikon `tune`. Ketuk membuka sheet ke ukuran penuh.
  - **Baris filter kendaraan (`_VehicleFilterRow`):** pil horizontal `Semua`, `K1`, `K2`, ... dengan titik warna kendaraan.
  - **Bottom sheet 3 tingkat (`DraggableScrollableSheet`, snap `0.25` / `0.56` / `0.90`):**
    1. *Ringkasan (Peek `0.25`):* `% Aman` (`safe-percent`), armada terpakai (mis. `2/2 Armada`), jam mulai masak paling awal, jarak km (matriks), lencana `Data sintetis` bila sintetis, serta **satu banner peringatan kapasitas** gabungan (`capacity-warning` jika total kapasitas < total porsi, atau `overload-warning` hanya jika total cukup tapi ada kendaraan melebihi batas). Tombol `Hitung ulang` terpisah dihapus dari peek.
    2. *Detail & Jadwal (Setengah `0.56`):* kartu sorotan sekolah terpilih (`selected-school-card`) saat marker diketuk (nama, kendaraan `#urut`, porsi, jam tiba/sajian, pil status, tombol tutup `×`), diikuti kartu timeline **Jadwal Masak & Antar** per `K1..Kn`.
    3. *Editor & Perbandingan (Penuh `0.90`):* form `Ubah Parameter & Armada Gran Max` (`AutovalidateMode.onUserInteraction`) dengan stepper `- / +` kendaraan (`1..20`), preset kapasitas **`800 Standar`** / **`1100 Jumbo`**, bar kapasitas langsung (`LinearProgressIndicator`), dropdown `Data sekolah` & `Metode`, chip suhu/menu/jalan, tombol `Terapkan & Hitung`, serta tabel **`ComparisonTable`** (`Perbandingan Metode (B1–B3)`, menjaga kunci `vehicles-used-N`, baris terpilih disorot latar `#ECFDF5` + ikon centang + teks tebal).
- **Status jadwal:** pil dengan titik dan teks. Jika lebih dari satu status, tampilkan semuanya, misalnya "Tidak aman, terlambat".
- **Form dapur & sekolah (`school_form_sheets.dart`):** modal tambah/ubah/hapus sekolah dan ubah dapur (input manual `lat`/`lng`, validasi lewat `UserDatasetValidation`, simpan lokal via `UserDatasetStore`). `ComparisonTable` dipisahkan di `lib/app/screens/result_parts.dart`; tiga layar lama sudah dihapus.

## 5. Keadaan (state)

- **Memuat:** indikator kecil di dalam kartu hasil, bukan layar kosong.
- **Gagal memuat data:** kartu galat dengan pesan singkat dan saran tindakan. Tanpa stack trace.
- **Kapasitas tidak cukup:** **satu** peringatan `danger` gabungan di ringkasan sheet (`capacity-warning` saat `isOverCapacity`, atau `overload-warning` hanya saat `!isOverCapacity && overloadPortions > 0`), tanpa banner ganda. Default Gran Max `3 × 800` cukup untuk 1.920 porsi nyata; pilih `2 × 800` untuk mendemokan peringatan kekurangan 320 porsi.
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
