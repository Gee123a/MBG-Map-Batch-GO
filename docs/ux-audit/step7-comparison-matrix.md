# Step 7: Matriks Perbandingan (MBG-Map-Batch-GO vs 7 aplikasi pembanding)

Dasar:
- **MBG-Map-Batch-GO:** dari kode dan screenshot langkah 1 dan 2 (`lib/app/`, `lib/map/`, `docs/ux-audit/screenshots/`). Sudah dilihat di tampilan uji 390x844, bukan di perangkat.
- **Pembanding:** dari catatan langkah 6 (`docs/ux-audit/step6-app-flows.md`, commit `c08bb7c` di `ux-audit/ivan-vps-agus`). Sumbernya deskripsi resmi App Store dan Play Store. Aplikasi pembanding **belum diinstal atau dijalankan**. Sel bertanda `[belum diverifikasi]` tidak punya bukti di langkah 6.

Legenda: **Ada** = ada dan dicatat sumbernya. **Tidak ada** = tidak ditemukan di sumber. **Belum diverifikasi** = belum ada bukti, bukan berarti tidak ada.

## 1. Onboarding dan masuk

| Aplikasi | Onboarding / masuk |
|---|---|
| **MBG-Map-Batch-GO** | Tidak ada layar onboarding. Aplikasi langsung membuka tab Input (`lib/app/app_shell.dart`). Tidak ada akun. |
| Spoke Route Planner | Belum diverifikasi. |
| Zeo Route Planner | Tidak perlu login untuk rute pertama (deskripsi App Store). |
| RoadWarrior Route Planner | Belum diverifikasi. |
| Upper: Delivery Route Planner | Belum diverifikasi. |
| OptimoRoute Driver | Driver masuk dengan akun; rute dibuat dispatcher di web (deskripsi App Store). |
| Onfleet Driver | Perusahaan harus punya akun Onfleet dan menugaskan tugas (deskripsi App Store). |
| Lalamove Driver | Daftar akun dan unggah dokumen identitas, SIM, dan kendaraan (deskripsi App Store). |

## 2. Input

| Aplikasi | Pola input |
|---|---|
| **MBG-Map-Batch-GO** | Empat bagian dalam satu layar: Skenario (dropdown data sekolah, chip suhu, chip menu, chip jalan), Kendaraan (jumlah dan kapasitas, isian teks), Metode (dropdown). Tombol Jalankan 48dp di bawah. Label selalu di atas field (`input_screen.dart`). |
| Spoke Route Planner | Tambah stop dengan keyboard, suara, atau Live Text; detail stop berisi time window, prioritas, dan lama berhenti. Versi gratis dibatasi 10 stop per rute (App Store). |
| Zeo Route Planner | Titik awal dan akhir, lalu stop dari pencarian, drop pin, impor Excel, scan, atau suara. Tipe stop dan time slot. Gratis dibatasi 12 rute per bulan (App Store). |
| RoadWarrior Route Planner | Ketersediaan klien (time window) dan jadwal pengemudi. Input massal di mobile belum diverifikasi. |
| Upper: Delivery Route Planner | Impor Excel, CSV, foto manifes lewat OCR, atau manual. Validasi alamat otomatis sebelum berangkat (App Store). |
| OptimoRoute Driver | Driver tidak memasukkan rute. Parameter diatur di web dispatcher (App Store). |
| Onfleet Driver | Driver hanya mengubah status tugas, dengan sentuhan satu ketuk (App Store). |
| Lalamove Driver | Pilih order sesuai tipe kendaraan (truk, van, motor). Tidak ada input multi-stop dari driver (App Store). |

## 3. Peta

| Aplikasi | Pola peta |
|---|---|
| **MBG-Map-Batch-GO** | OpenStreetMap (flutter_map). Rute jalan dari OSRM untuk tampilan, dengan fallback garis lurus. Keterangan di atas peta menyebut kondisi garis yang tampil. Legenda kartu di pojok kiri bawah menutupi sebagian peta di layar 390dp (`screenshots/2-peta.png`). Nama sekolah hanya lewat tooltip. |
| Spoke Route Planner | Rute tercepat otomatis dan menghindari macet; ETA instan. Tap pin vs tooltip: belum diverifikasi. |
| Zeo Route Planner | Rute pendek dengan hand-off ke Google Maps, Apple Maps, TomTom, HERE WeGo, dan Waze (App Store). |
| RoadWarrior Route Planner | Peta dari MapQuest. Tampilan pin dan legenda belum diverifikasi. |
| Upper: Delivery Route Planner | Peta interaktif dengan pin berkode warna untuk delivery dan pickup (App Store). |
| OptimoRoute Driver | Seluruh rute di peta, atau fokus ke tugas berikutnya (App Store). |
| Onfleet Driver | Navigasi dilakukan di aplikasi luar. Peta internal belum diverifikasi. |
| Lalamove Driver | Pelacakan real-time. Detail pin dan legenda belum diverifikasi. |

## 4. Hasil

| Aplikasi | Pola hasil |
|---|---|
| **MBG-Map-Batch-GO** | Kartu ringkasan di atas (persen porsi aman, kendaraan terpakai, total porsi, kapasitas, porsi melebihi kapasitas). Jadwal per kendaraan dengan jam mulai masak, selesai, dan berangkat. Tabel perbandingan metode terlipat. |
| Spoke Route Planner | Daftar urutan stop dan ETA; navigasi ke aplikasi peta (App Store). |
| Zeo Route Planner | Laporan akhir perjalanan (*End Trip reports*) dan ETA per stop (App Store). |
| RoadWarrior Route Planner | Kustomisasi rute dan sinkron web-mobile (App Store). Tampilan hasil belum diverifikasi. |
| Upper: Delivery Route Planner | Jadwal tiba dan ETA; POD dengan foto, tanda tangan, dan catatan (App Store). |
| OptimoRoute Driver | Jadwal harian dan POD (tanda tangan, foto, catatan); status tersinkron ke kantor (App Store). |
| Onfleet Driver | Verifikasi POD: barcode, ID, foto, tanda tangan (App Store). |
| Lalamove Driver | Ringkasan pendapatan (App Store). |

## 5. Pesan error dan peringatan

| Aplikasi | Pola error |
|---|---|
| **MBG-Map-Batch-GO** | Validasi terjadi saat tombol ditekan, bukan saat mengetik: "Minimal 1 kendaraan", "Maksimal 20 kendaraan", "Kapasitas harus lebih dari 0". Peringatan muatan di Hasil: "N porsi melebihi kapasitas satu kendaraan" (ikon dan teks). Kegagalan skenario di Peta dan Hasil: "Skenario gagal dijalankan. Periksa isian di layar Input, lalu coba lagi." Belum ada peringatan kapasitas di layar Input. |
| Spoke Route Planner | Belum diverifikasi untuk teks galat. Batas gratis 10 stop tercantum di App Store. |
| Zeo Route Planner | Belum diverifikasi untuk teks galat UI. |
| RoadWarrior Route Planner | Belum diverifikasi. |
| Upper: Delivery Route Planner | Menangkap typo, kode pos salah, dan duplikat sebelum rute dijalankan (App Store). Teks UI belum diverifikasi. |
| OptimoRoute Driver | Mode offline menyimpan status dan mengirim saat sinyal kembali (App Store). Teks galat belum diverifikasi. |
| Onfleet Driver | Belum diverifikasi. |
| Lalamove Driver | Belum diverifikasi. |

## 6. Bahasa

| Aplikasi | Bahasa (App Store `languageCodesISO2A`) |
|---|---|
| **MBG-Map-Batch-GO** | Bahasa Indonesia, ditulis langsung di kode (belum ada lokalisasi). |
| Spoke Route Planner | 20 bahasa, termasuk Indonesia (`ID`). |
| Zeo Route Planner | 26 bahasa, tanpa `ID`. |
| RoadWarrior Route Planner | 1 bahasa (`EN`). |
| Upper: Delivery Route Planner | 4 bahasa (`EN, FR, PT, ES`), tanpa `ID`. |
| OptimoRoute Driver | 21 bahasa, tanpa `ID`. |
| Onfleet Driver | 15 bahasa, tanpa `ID`. |
| Lalamove Driver | 13 bahasa, termasuk `ID`. |

## Temuan utama dari matriks

1. **Peringatan sebelum submit:** Upper memvalidasi alamat sebelum rute jalan (App Store). MBG-Map-Batch-GO baru memberi peringatan muatan di Hasil. Ini sejalan dengan temuan High di langkah 1.
2. **Pin di peta:** Upper memakai pin berkode warna (App Store). MBG-Map-Batch-GO hanya memakai tooltip untuk nama sekolah, dan tidak terlihat di layar sentuh.
3. **Legenda:** MBG-Map-Batch-GO menaruh legenda mengambang di atas peta. Pembanding yang punya deskripsi peta belum menunjukkan pola ini, sehingga tidak bisa dijadikan dasar. Ini hanya penilaian dari screenshot.
4. **Bahasa:** Hanya Spoke dan Lalamove yang punya `ID` di App Store. MBG-Map-Batch-GO sudah berbahasa Indonesia, jadi kelebihannya ada di lokalisasi dan konsistensi istilah.
5. **Sebagian besar sel pembanding belum terverifikasi.** Matriks ini belum cukup untuk menilai teks galat dan tampilan peta pembanding. Perlu instalasi atau screenshot langsung (di luar cakupan langkah ini).

## Yang belum dicek
- Tampilan pembanding di perangkat.
- Teks galat dan tampilan pin pada aplikasi pembanding.
- Kontras dan ukuran sentuh, yang masuk langkah 10.
