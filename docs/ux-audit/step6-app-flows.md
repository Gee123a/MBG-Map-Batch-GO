# Step 6: Catatan Alur Layar, Input, Peta, dan Pesan Error (7 Aplikasi Pembanding)

**Sumber & keterbatasan verifikasi:** Aplikasi pembanding **belum diinstal, dijalankan langsung di perangkat, maupun diambil screenshot-nya**. Seluruh catatan fitur di bawah bersumber dari deskripsi resmi pada halaman **Google Play Store** dan **Apple App Store** (serta metadata `languageCodesISO2A` dari iTunes Lookup API yang diambil pada Step 4 dan Step 6). Detail interaksi UI atau teks pesan galat internal yang tidak tertulis secara eksplisit di deskripsi resmi toko aplikasi ditandai **`[belum diverifikasi langsung]`**.

Pembagian peran pembanding:
- **Kelompok A (Perencana Rute di Mobile / Planner):** `Spoke Route Planner`, `Zeo Route Planner`, `RoadWarrior Route Planner`, `Upper: Delivery Route Planner` (setara alur Input -> Peta -> Hasil).
- **Kelompok B (Aplikasi Pengemudi / Eksekusi):** `OptimoRoute Driver`, `Onfleet Driver`, `Lalamove Driver` (input rencana utama berada di web dispatcher atau marketplace; relevan untuk peta tugas, status offline/GPS, dan dukungan Bahasa Indonesia).

---

## Kelompok A: Perencana Rute di Mobile (Planner)

### 1. Spoke Route Planner (sebelumnya Circuit) [10M+ Play Store]
- **Sumber resmi:** [Play Store](https://play.google.com/store/apps/details?id=com.underwood.route_optimiser) | [App Store](https://apps.apple.com/us/app/spoke-route-planner/id1198232244)
- **Alur layar (terverifikasi dari deskripsi):** Tambah daftar pemberhentian (stop) -> atur *delivery time windows*, level prioritas, lama berhenti, dan detail paket -> satu ketuk (*single click*) untuk optimasi rute tercepat -> lihat peta rute & ETA instan -> hand-off navigasi ke Waze, Google Maps, atau Apple Maps.
- **Input & validasi:** Mendukung input via keyboard, suara, atau Apple Live Text. Versi gratis membatasi maksimal **10 stop per rute**.
- **Peta:** Memetakan rute tercepat secara otomatis dan menghindari kemacetan. Detail interaksi tap pin vs tooltip: `[belum diverifikasi langsung]`.
- **Pesan error / konflik jadwal:** Teks pesan galat internal (seperti penanganan konflik *time window* atau alamat tidak terjangkau) tidak dirinci di listing toko: `[belum diverifikasi langsung]`.
- **Bahasa (App Store `languageCodesISO2A`):** 20 bahasa, **termasuk Bahasa Indonesia (`ID`)** (`AR, NL, EN, FR, DE, EL, HE, HU, ID, IT, JA, MS, PL, PT, RO, ...`).

### 2. Zeo Route Planner [1M+ Play Store]
- **Sumber resmi:** [Play Store](https://play.google.com/store/apps/details?id=com.zeoauto.zeocircuit) | [App Store](https://apps.apple.com/us/app/zeo-route-planner/id1525068524)
- **Alur layar (terverifikasi dari deskripsi):** Tentukan titik awal dan akhir -> tambah stop (pencarian manual, *drop pin*, impor Excel, scan daftar alamat, atau suara) -> atur tipe stop (pickup/delivery), *time slot* atau prioritas ASAP, serta durasi per stop -> optimasi rute -> lihat ETA dan laporan akhir perjalanan (*End Trip reports*).
- **Input & validasi:** Tidak memerlukan login atau kartu kredit untuk membuat rute pertama (*"No Sign In, No Credit Card details required to create your first route"*). Paket gratis dibatasi **12 rute per bulan**.
- **Peta:** Menampilkan rute pendek/cepat dengan hand-off navigasi ke Google Maps, Apple Maps, TomTom, HERE WeGo, dan Waze.
- **Pesan error / peringatan:** Validasi kapasitas kendaraan dan teks pesan galat di UI mobile tidak dirinci di listing toko: `[belum diverifikasi langsung]`.
- **Bahasa (App Store `languageCodesISO2A`):** 26 bahasa, **tidak termasuk `ID`** (ada `EN`, `MS` Melayu, dll.).

### 3. RoadWarrior Route Planner [1M+ Play Store]
- **Sumber resmi:** [Play Store](https://play.google.com/store/apps/details?id=com.roadwarrior.android) | [App Store](https://apps.apple.com/us/app/roadwarrior-route-planner/id959621658)
- **Alur layar (terverifikasi dari deskripsi):** Buat rute multi-tujuan berbasis lalu lintas *real-time*, ketersediaan klien (*client availability*), dan jadwal pengemudi -> optimasi ratusan stop -> kustomisasi rute & sinkronisasi antara web dan mobile.
- **Input & validasi:** Mendukung ketersediaan klien (*time window*) dan sinkronisasi web-mobile; validasi alamat massal di mobile: `[belum diverifikasi langsung]`.
- **Peta:** Bermitra dengan MapQuest untuk kapabilitas pemetaan dan routing. Detail tampilan pin/legenda: `[belum diverifikasi langsung]`.
- **Pesan error / peringatan:** Teks pesan galat internal tidak dirinci di listing toko: `[belum diverifikasi langsung]`.
- **Bahasa (App Store `languageCodesISO2A`):** 1 bahasa (**`EN` saja**).

### 4. Upper: Delivery Route Planner [10K+ Play Store]
- **Sumber resmi:** [Play Store](https://play.google.com/store/apps/details?id=upper.route.planner.navigation.routing.app) | [App Store](https://apps.apple.com/us/app/delivery-route-planner-upper/id1481934166)
- **Alur layar (terverifikasi dari deskripsi):** Impor stop (Excel/CSV, foto manifes via OCR, atau input manual) -> validasi alamat otomatis -> optimasi (hingga **500+ stop per rute** di deskripsi App Store, *"500 stops"* di deskripsi Play Store) dengan faktor jarak, lalu lintas, *delivery time windows*, prioritas, dan *service time* -> lihat peta interaktif & ETA -> navigasi (Google Maps, Waze, Apple Maps, MapQuest, CarPlay) -> dokumentasi POD (foto, tanda tangan, catatan).
- **Input & validasi:** Listing resmi menyebut fitur **"ADDRESS VALIDATION BUILT IN"** yang memvalidasi setiap alamat sebelum berangkat untuk menangkap typo, kode pos salah, duplikat, dan kesalahan format secara otomatis.
- **Peta:** Deskripsi App Store menyebut **"interactive map with color-coded pins"** untuk membedakan delivery vs pickup dan melihat urutan yang sudah dioptimasi.
- **Pesan error / peringatan:** Menangkap typo/duplikat/kode pos salah sebelum rute dijalankan (teks UI spesifik tidak dikutip di listing: `[belum diverifikasi langsung]`).
- **Bahasa (App Store `languageCodesISO2A`):** 4 bahasa (`EN, FR, PT, ES`), **tidak termasuk `ID`**.

---

## Kelompok B: Aplikasi Pengemudi / Eksekusi (Driver-side)

### 5. OptimoRoute Driver [100K+ Play Store]
- **Sumber resmi:** [Play Store](https://play.google.com/store/apps/details?id=com.optimoroute.optimoroute) | [App Store](https://apps.apple.com/us/app/optimoroute-driver/id1292045458)
- **Alur layar (terverifikasi dari deskripsi):** Dispatcher merencanakan rute di web OptimoRoute -> pengemudi melihat peta rute, jadwal lengkap, detail order, dan navigasi di satu tempat -> navigasi (Apple Maps, Google Maps, Waze, Here, Garmin) -> kumpulkan Proof of Delivery (tanda tangan, foto, catatan) -> status tersinkronisasi ke kantor dispatch.
- **Input & validasi:** Rute dan parameter tidak diinput oleh pengemudi di aplikasi ini (bergantung pada web dispatcher).
- **Peta:** Deskripsi App Store menyebut opsi melihat seluruh rute di peta atau fokus ke tugas berikutnya (*"See the whole route on the map or focus on the next thing to do"*), serta perpindahan mulus antara navigasi dan detail order.
- **Pesan error / status offline:** Listing App Store menyebut **"Works even when there's no cellular signal or Wi-Fi"** dan **"Status updates while offline are sent when back in cellular range"**. Teks pesan error UI: `[belum diverifikasi langsung]`.
- **Bahasa (App Store `languageCodesISO2A`):** 21 bahasa, **tidak termasuk `ID`**.

### 6. Onfleet Driver [100K+ Play Store]
- **Sumber resmi:** [Play Store](https://play.google.com/store/apps/details?id=com.onfleet.driver.app) | [App Store](https://apps.apple.com/us/app/onfleet-driver/id1084013403)
- **Alur layar (terverifikasi dari deskripsi):** Perusahaan pengantaran harus memiliki akun Onfleet dan menugaskan *task* ke pengemudi -> pengemudi menerima info pelanggan & detail order terkini -> navigasi menghindari macet (Apple Maps, Google Maps, Waze, HERE WeGo) -> selesaikan POD (scan barcode, verifikasi ID, unggah foto, tanda tangan).
- **Input & validasi:** Fokus eksekusi tugas (bukan perencanaan rute di mobile).
- **Peta & pesan error:** Mengandalkan aplikasi navigasi eksternal; perilaku peta internal dan teks pesan error tidak dirinci di listing toko: `[belum diverifikasi langsung]`.
- **Bahasa (App Store `languageCodesISO2A`):** 15 bahasa, **tidak termasuk `ID`**.

### 7. Lalamove Driver [10M+ Play Store]
- **Sumber resmi:** [Play Store](https://play.google.com/store/apps/details?id=com.lalamove.global.driver.sea) | [App Store](https://apps.apple.com/us/app/lalamove-driver-drive-earn/id1522419641)
- **Alur layar (terverifikasi dari deskripsi):** Buat akun & unggah dokumen identitas/SIM/kendaraan -> pilih order yang sesuai lokasi dan jenis kendaraan (truk, van, motor) tanpa penugasan paksa -> pelacakan rute *real-time* & pengantaran -> manajemen pendapatan.
- **Input & validasi:** Pengelompokan kapasitas jelas menurut tipe kendaraan (*trucks, vans, motorcycles*); tidak ada input optimasi multi-stop dari sisi pengemudi seperti di Planner.
- **Peta & pesan error:** Menyediakan pelacakan *real-time*, namun detail tampilan pin, legenda, dan teks pesan error internal: `[belum diverifikasi langsung]`.
- **Bahasa (App Store `languageCodesISO2A`):** 13 bahasa, **termasuk Bahasa Indonesia (`ID`)**.

---

## Ringkasan Pola yang Terverifikasi dari Sumber Resmi (untuk Step 7)
1. **Validasi input sebelum berangkat (`Upper`):** Listing resmi Upper menegaskan validasi alamat otomatis (typo, kode pos salah, duplikat) *sebelum* rute dijalankan. Ini kontras dengan `InputScreen` MBG-Map-Batch-GO yang baru memvalidasi saat tombol "Jalankan" ditekan dan belum memberi peringatan kapasitas sebelum submit.
2. **Pembedaan visual pin berwarna (`Upper`):** Menggunakan pin berkode warna (*color-coded pins*) untuk membedakan tipe/status titik di peta interaktif.
3. **Fokus rute penuh vs tugas aktif (`OptimoRoute Driver`):** Menyediakan tampilan seluruh rute di peta sekaligus opsi fokus ke pemberhentian berikutnya.
4. **Tanpa hambatan akun untuk rute pertama (`Zeo`):** Mengizinkan pembuatan rute pertama tanpa login (*No Sign In*), selaras dengan konsep MBG-Map-Batch-GO yang tanpa server/login.
5. **Dukungan Bahasa Indonesia (`Spoke`, `Lalamove Driver`):** Hanya 2 dari 7 aplikasi pembanding yang mendukung kode bahasa `ID` di App Store; untuk konteks SPPG Indonesia, konsistensi istilah Bahasa Indonesia yang natural menjadi pembeda penting.
