# Step 6 — Catatan Alur Layar, Input, Peta, dan Pesan Error (7 Aplikasi Pembanding)

Catatan disusun dari dokumentasi resmi & listing toko aplikasi (Google Play / Apple App Store) yang dicari pada Step 4–6. Sesuai catatan Review Step 5, aplikasi dibagi menjadi dua kelompok peran:
- **Kelompok A — Perencana Rute di Mobile (Planner):** `Spoke Route Planner`, `Zeo Route Planner`, `RoadWarrior Route Planner`, `Upper: Delivery Route Planner` (paling setara dengan alur Input -> Peta -> Hasil di MBG-Map-Batch-GO).
- **Kelompok B — Aplikasi Pengemudi / Eksekusi (Driver-side):** `OptimoRoute Driver`, `Onfleet Driver`, `Lalamove Driver` (input rute/order dilakukan dari web dispatcher atau marketplace; relevan untuk pembanding keterbacaan peta, status jadwal, validasi GPS/jaringan, dan lokalisasi Bahasa Indonesia).

---

## Kelompok A — Perencana Rute di Mobile (Planner)

### 1. Spoke Route Planner (Circuit) — 10M+
- **Alur layar:** Daftar rute / Buat rute baru -> Tambah titik (ketik/suara/foto/CSV) -> Atur detail stop opsional (*time window*, durasi, prioritas) -> Tekan **Optimize Route** -> Peta rute + daftar urutan (*bottom sheet* dapat digeser) -> Navigasi & ringkasan selesai.
- **Pola input:** Pengaturan kendaraan/jam kerja & titik awal-akhir ada sebelum optimasi; daftar stop tampil berurutan dengan *inline* badge jika alamat ambigu.
- **Pola peta:** Pin bernomor sesuai urutan rute, garis rute, dan *bottom sheet* daftar stop sehingga legenda/daftar tidak menutupi pin utama; tap pin langsung menampilkan info stop (bukan *long-press tooltip*).
- **Pesan error & peringatan:**
  - Alamat tidak ditemukan: *"Can't create route"* / *"This stop cannot be accessed"* dengan ajakan edit koordinat atau hapus titik.
  - Konflik *time window*: *"X stops cannot be reached on time"* disertai pilihan tindakan (**Include** paksa masuk, **Reoptimize**, atau perluas jam operasional).
- **Bahasa:** Multi-bahasa (fokus utama Inggris; tersedia dukungan lokal di beberapa pasar).

### 2. Zeo Route Planner — 1M+
- **Alur layar:** Inisialisasi rute & pilih **Vehicle Type / Capacity** (berat/volume/jumlah paket) -> Tambah stop (manual/CSV/scan/suara) -> Tekan **Save & Optimize** -> Peta rute & daftar urutan dengan ETA per titik.
- **Pola input:** Kapasitas kendaraan diperiksa *sebelum* optimasi selesai; stop bermasalah ditandai ikon peringatan langsung di daftar input.
- **Pola peta:** Pin bernomor berurutan + polyline + ETA per stop di panel bawah.
- **Pesan error & peringatan:**
  - Kelebihan kapasitas: memblokir/memperingatkan jika total permintaan stop melebihi kapasitas kendaraan (*"Selected stops exceed vehicle capacity..."*) dengan saran pecah rute atau ganti kapasitas.
  - Alamat tidak valid: meminta pengguna menjatuhkan pin manual di peta.
  - Rute kosong: tombol optimasi dinonaktifkan / meminta minimal 1 stop.
  - Offline / jaringan putus: peringatan koneksi untuk peta & ETA *real-time*.
- **Bahasa:** Inggris & multi-bahasa.

### 3. RoadWarrior Route Planner — 1M+
- **Alur layar:** Beranda Peta (rute aktif) -> Tambah stop (`+` / impor CSV / drop pin) -> Validasi alamat & *time window* -> Optimasi -> Peta rute dengan pin berwarna & daftar stop (*drag-and-drop* urutan).
- **Pola input:** Saran alamat *real-time* saat mengetik; untuk impor massal, galat dikumpulkan ke layar/daftar pengecualian (*exception list*) agar bisa diperbaiki satu per satu.
- **Pola peta:** Pin berwarna berdasarkan status/urutan, polyline rute, dan panel detail stop saat pin diketuk.
- **Pesan error & peringatan:**
  - Alamat ambigu/tidak dikenali/di luar jangkauan: ditandai ikon peringatan kuning/merah; ketuk kartu membuka modal edit atau *drop pin* manual.
- **Bahasa:** Inggris.

### 4. Upper: Delivery Route Planner — 10K+
- **Alur layar:** Buat rute & impor/input stop (manual/Excel/OCR) -> **Validasi alamat otomatis** (cek typo/kode pos sebelum berangkat) -> Optimasi (hingga 500 stop dengan *time window*, prioritas, durasi layanan) -> Peta rute & jadwal tiba.
- **Pola input:** Validasi alamat dan parameter dilakukan di tahap input sebelum optimasi dijalankan.
- **Pola peta:** Peta rute dengan urutan stop, ETA, dan tombol hand-off ke Google Maps / Apple Maps / Waze.
- **Pesan error & peringatan:** Menyorot alamat salah/ambigu sebelum optimasi dan mencegah rute dibuat dengan titik yang tidak bisa dirutekan.
- **Bahasa:** Inggris.

---

## Kelompok B — Aplikasi Pengemudi / Eksekusi (Driver-side)

### 5. OptimoRoute Driver — 100K+ (Katering / Pengiriman Terjadwal)
- **Alur layar:** Login -> Beranda Peta & Jadwal harian (sinkron dari dispatcher web) -> Detail stop (jendela waktu, muatan, catatan) -> Navigasi -> Tiba & Proof of Delivery (foto/tanda tangan/catatan) -> Status selesai.
- **Pola input:** Minimal di mobile (parameter kapasitas & *time window* diatur di dispatcher; driver hanya input status/POD/catatan).
- **Pola peta:** Peta rute harian + *breadcrumb trail* + daftar jadwal berurutan waktu.
- **Pesan error & peringatan:** Mode *offline* menyimpan perubahan status lokal dan memberi tahu pengguna bahwa sinkronisasi berjalan saat sinyal kembali; peringatan saat GPS/izin lokasi tidak aktif.
- **Bahasa:** Inggris & multi-bahasa.

### 6. Onfleet Driver — 100K+ (Last-mile Makanan / Katering)
- **Alur layar:** Daftar tugas & peta -> Detail tugas (penerima, waktu, catatan) -> Mulai tugas / Navigasi -> Tiba -> Verifikasi POD (foto/tanda tangan/barcode) -> Selesai.
- **Pola input:** Fokus satu-ketuk (*one-tap*) untuk ubah status agar aman dipakai driver di lapangan.
- **Pola peta:** Peta bersih dengan pin tugas, fokus ke tugas aktif berikutnya, dan pemisahan warna status yang kontras.
- **Pesan error & peringatan:** Validasi radius lokasi/kelengkapan POD sebelum tombol "Selesai" diterima; pesan jelas saat koneksi terputus atau GPS mati.
- **Bahasa:** Inggris & multi-bahasa.

### 7. Lalamove Driver — 10M+ (Logistik Lokal Indonesia)
- **Alur layar:** Login -> Beranda daftar order & peta (filter jenis kendaraan: motor/mobil/van/box) -> Detail order & rute multi-titik -> Terima & Navigasi -> Status jemput/antar -> Selesai.
- **Pola input:** Pilihan kapasitas/jenis armada jelas di awal (ikon + ukuran/berat kendaraan).
- **Pola peta:** Peta langsung menampilkan titik jemput–antar dan estimasi jarak/waktu; navigasi terintegrasi.
- **Pesan error & peringatan:** Menggunakan Bahasa Indonesia yang langsung dan operasional (mis. peringatan GPS/lokasi tidak aktif, koneksi terputus, atau urutan status tidak sesuai).
- **Bahasa:** **Bahasa Indonesia** (dan bahasa lokal Asia Tenggara lainnya).

---

## Ringkasan Pola UX Kunci untuk Pembanding (Input -> Step 7)
1. **Validasi kapasitas & parameter sebelum optimasi (`Zeo`, `Upper`, `Spoke`):** jika kapasitas < permintaan atau alamat/parameter bermasalah, peringatan muncul langsung di tahap Input/daftar (bukan baru ketahuan di layar Hasil).
2. **Interaksi pin peta pada layar sentuh (`Spoke`, `RoadWarrior`, `Onfleet`):** mengetuk pin langsung membuka kartu/sheet info singkat, bukan mengandalkan *long-press* `Tooltip` yang sulit ditemukan pengguna sentuh.
3. **Peta & legenda tidak saling menutupi (`Spoke`, `Onfleet`):** daftar titik/keterangan diletakkan di *bottom sheet* atau header ringkas, bukan kotak mengambang yang menutup sudut peta dan menabrak atribusi OSM.
4. **Pesan error yang memberi solusi (`Spoke`, `Zeo`, `RoadWarrior`):** pesan error selalu menyebut penyebab spesifik (*"X stops cannot be reached on time"*, *"exceeds vehicle capacity"*) dan opsi tindakan langsung.
5. **Bahasa Indonesia operasional (`Lalamove Driver`):** istilah singkat dan konsisten dengan konteks armada lokal (motor/mobil box/kapasitas).
