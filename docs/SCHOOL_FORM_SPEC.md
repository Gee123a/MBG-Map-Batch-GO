# Spesifikasi Form Tambah/Ubah Sekolah

Dokumen ini mendefinisikan cakupan minimal form tambah/ubah sekolah agar sesuai dengan janji proposal ALP tanpa membengkakkan UI maupun menambah ketergantungan wajib ke layanan eksternal.

## 1. Tujuan
Memungkinkan pengguna menambah, mengubah, dan menghapus data sekolah secara langsung di aplikasi (di luar dataset bawaan 6/10/15/20 sekolah), lalu langsung menjalankan ulang optimasi rute dan jadwal masak.

## 2. Field Input (selaras dengan `lib/data/school.dart`)
| Field | Tipe UI | Properti `School` | Wajib | Validasi |
|---|---|---|---|---|
| Nama sekolah | TextField | `name` | Ya | Tidak kosong setelah `trim()`, maks 80 karakter |
| Lokasi di peta | Tap pada peta (atau input manual lat/lng opsional) | `lat`, `lng` | Ya | `lat` di `[-90, 90]`, `lng` di `[-180, 180]`, bukan duplikat tepat koordinat depot |
| Jumlah porsi | Number field | `portionCount` | Ya | Bilangan bulat `>= 1` dan `<= 5000` |
| Jam makan | Time picker (jam:menit) | `serveTimeMin` | Ya | Disimpan sebagai menit dari tengah malam (mis. `12:00` → `720`), rentang realistis `05:00`–`20:00` |

Field internal yang diisi otomatis:
- `id`: ID unik yang tidak bentrok dengan `'depot'` atau ID sekolah yang sudah ada (mis. `custom_<timestamp>` atau slug + counter saat tambah; tetap sama saat ubah).
- `isSynthetic`: `false` untuk sekolah yang diinput pengguna.

## 3. Alur Interaksi Pengguna
1. **Tambah:** Pengguna menekan tombol **Tambah sekolah** → muncul modal/bottom sheet berisi form di atas → pengguna mengetuk titik di peta untuk mengisi `lat`/`lng` → tekan **Simpan**.
2. **Ubah:** Pengguna memilih sekolah dari daftar atau marker di peta → tekan **Ubah** → form terisi nilai saat ini → ubah field → tekan **Simpan**.
3. **Hapus:** Tombol **Hapus** tersedia saat mode ubah (dengan konfirmasi singkat). Minimal 1 sekolah harus tersisa sebelum optimasi dapat dijalankan.
4. **Hitung ulang:** Setiap perubahan daftar sekolah menandai hasil optimasi sebelumnya sebagai usang (*stale*) dan mengarahkan pengguna untuk menekan tombol jalankan optimasi lagi (tidak memaksa auto-run di setiap ketikan).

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
