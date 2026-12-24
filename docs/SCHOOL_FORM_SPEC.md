# Spesifikasi Form Tambah/Ubah Dapur & Sekolah

Dokumen ini mendefinisikan cakupan minimal form tambah/ubah **dapur (depot)** dan **sekolah** agar selaras dengan proposal ALP dan UI satu layar (`MapFirstWorkspace`) tanpa menyentuh `lib/map/` atau menambah ketergantungan wajib ke layanan eksternal.

## 1. Tujuan
Memungkinkan pengguna menambah, mengubah, dan menghapus data sekolah serta mengubah data dapur (depot) secara langsung di aplikasi (di luar dataset bawaan 6/10/15/20 sekolah), lalu menjalankan ulang optimasi rute dan jadwal masak lewat tombol **`Terapkan & Hitung`**.

## 2. Field Input (selaras dengan `lib/data/school.dart`)

### A. Sekolah
| Field | Tipe UI | Properti `School` | Wajib | Validasi |
|---|---|---|---|---|
| Nama sekolah | `TextFormField` | `name` | Ya | Tidak kosong setelah `trim()`, maks 80 karakter |
| Latitude (`lat`) | Input angka manual | `lat` | Ya | Angka valid di `[-90, 90]`, bukan duplikat tepat koordinat depot, jarak `<= 50 km` dari dapur |
| Longitude (`lng`) | Input angka manual | `lng` | Ya | Angka valid di `[-180, 180]`, bukan duplikat tepat koordinat depot, jarak `<= 50 km` dari dapur |
| Jumlah porsi | Number field | `portionCount` | Ya | Bilangan bulat `>= 1` dan `<= 5000` |
| Jam makan | Time picker (jam:menit) | `serveTimeMin` | Ya | Disimpan sebagai menit dari tengah malam (mis. `12:00` → `720`), rentang realistis `05:00`–`20:00` |

### B. Dapur (Depot)
| Field | Tipe UI | Properti `School` | Wajib | Validasi |
|---|---|---|---|---|
| Nama dapur | `TextFormField` | `name` | Ya | Tidak kosong setelah `trim()`, maks 80 karakter |
| Latitude (`lat`) | Input angka manual | `lat` | Ya | Angka valid di `[-90, 90]` |
| Longitude (`lng`) | Input angka manual | `lng` | Ya | Angka valid di `[-180, 180]` |

*(ID dapur selalu `'depot'`, `portionCount = 0`, `serveTimeMin = 0`, `isSynthetic = false`.)*

> **Catatan `lib/map/`:** Koordinat sengaja memakai **input manual `lat`/`lng`** (dengan nilai awal dekat depot) supaya tidak perlu menambahkan callback `onMapTap` di `MbgMapView` (milik Nicholas). Tap langsung di peta untuk memilih koordinat dapat dipertimbangkan sebagai pengembangan lanjutan setelah demo.

Field internal & batas dataset (selaras dengan `UserDatasetValidation` pada `alp-fixes-code` `8e83f17`):
- `id`: ID unik otomatis dengan format **`user_school_n`** (tidak bentrok dengan `'depot'` atau ID sekolah yang sudah ada; tetap sama saat ubah).
- Jumlah sekolah: minimal **1** dan maksimal **20 sekolah**.
- Jarak maksimum: koordinat sekolah lebih dari **50 km** dari dapur ditolak untuk mencegah salah ketik.
- `isSynthetic`: `false` untuk sekolah yang diinput pengguna (tampilkan keterangan **"waktu tempuh perkiraan"**, jangan label **"Data sintetis"**).
- Empat aturan spesifikasi (`name <= 80`, `portionCount <= 5000`, `serveTime` `05:00–20:00`, koordinat sekolah ≠ dapur) sudah diterapkan di `UserDatasetValidation` (`8e83f17`).

## 3. Alur Interaksi Pengguna (Selaras dengan `MapFirstWorkspace`)
1. **Tambah sekolah:** Pengguna membuka bottom sheet editor → menekan **`Tambah sekolah`** → muncul modal/bottom sheet form → isi nama, `lat`/`lng`, porsi, jam makan → tekan **`Simpan`**.
2. **Ubah sekolah:** Pengguna mengetuk marker sekolah di peta sehingga **`selected-school-card`** muncul (sheet setengah) → tekan **`Ubah`** → form terisi nilai saat ini → ubah field → tekan **`Simpan`** (perubahan satu sekolah langsung dari marker peta **langsung menghitung ulang** setelah `Simpan`, sesuai review Wesley `a554817`).
3. **Hapus sekolah:** Tombol **`Hapus`** tersedia pada mode ubah (dengan konfirmasi singkat). Minimal **1 sekolah** harus tersisa sebelum optimasi dapat dijalankan.
4. **Ubah dapur (depot):** Pengguna menekan **`Ubah dapur`** di bagian data pada sheet editor → ubah nama atau `lat`/`lng` → tekan **`Simpan`**.
5. **Hitung ulang (`Terapkan & Hitung`):** Setiap perubahan dapur/sekolah menandai hasil di peta sebagai perlu dihitung ulang (pesan singkat di editor), lalu pengguna menekan tombol **`Terapkan & Hitung`** yang sudah ada di `MapFirstWorkspace` (tidak menambah tombol `Hitung ulang` terpisah di peek).

## 4. Matriks Waktu Tempuh untuk Sekolah Baru
- **Default / Offline-safe:** Bangun ulang `TravelMatrix` dengan `TravelMatrix.fromHaversine(depot: depot, schools: schools)` (`roadFactor = 1.3`, `avgSpeedKmh = 25.0`). Cara ini deterministik, instan, dan selalu berhasil saat demo tanpa internet.
- **Opsional OSRM (dengan cache & fallback):** Jika nanti ingin jarak/durasi jalan raya nyata untuk sekolah kustom, gunakan pola yang sudah ada di `lib/map/osrm_route_service.dart` (timeout `4` detik, cache di memori, otomatis fallback ke Haversine saat gagal/offline/rate-limited).
- **Kejujuran label:** Tampilkan indikator kecil di UI apakah waktu tempuh sedang memakai data **ORS (jalan raya)** atau **perkiraan Haversine**.

## 5. Edge Cases & Error Handling
- Total porsi semua sekolah melebihi `vehicleCount * vehicleCapacity`: **tetap boleh disimpan**, tetapi tampilkan peringatan kapasitas di form/ringkasan sebelum atau sesudah optimasi agar skenario kelebihan muatan tetap bisa diuji.
- Dua sekolah memiliki nama sama: diizinkan selama `id` berbeda.
- Input lat/lng tidak valid atau koordinat belum dipilih: tombol **Simpan** menampilkan pesan error di bawah field terkait dan tidak menutup form.
- Gagal jaringan saat OSRM opsional: tidak memblokir penyimpanan; diam-diam fallback ke Haversine.

## 6. Kriteria Selesai (untuk Implementasi & Tes)
- Tambah, ubah, dan hapus sekolah berjalan di widget test tanpa error.
- Validasi menolak nama kosong, porsi `<= 0`, dan koordinat kosong/di luar rentang.
- Menjalankan optimasi setelah menambah sekolah baru menghasilkan `TravelMatrix` yang berisi semua `id` sekolah baru dan menampilkan rute baru di peta.
- Tidak ada ketergantungan wajib ke API berbayar atau kunci rahasia untuk menggunakan form ini.
