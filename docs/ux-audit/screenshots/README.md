# Step 2 — Screenshot layar (ivan-claude-code)

Dibuat oleh `docs/ux-audit/capture_screens_test.dart` di lingkungan uji Flutter (bukan emulator/device).
Ukuran logis 390x844, rasio piksel 3. Font Roboto dan Material Icons dari SDK.

Batasan:
- **Peta:** tile OSM tidak diunduh (tanpa jaringan di tes). Latar kotak abu-abu bukan peta asli. OSRM juga gagal, jadi garis yang tampil adalah garis lurus. Tampilan rute jalan dan tile nyata belum terlihat; perlu emulator/device.
- **Hasil:** data nyata 6 sekolah, default `3` kendaraan dan kapasitas `1100` (sama dengan kode saat ini).

Temuan dari gambar (menambah step 1):
- `3-hasil.png`: judul kolom "Umur (menit)" di kartu K1 dan K3 terpotong di tepi kanan pada lebar 390dp. Tabel per kendaraan tidak muat dan tidak bisa digulir. Penyebab kemungkinan ada di `_VehicleCard`, belum dicek di kode.
- `1-input.png`: target chip dan dropdown terlihat cukup besar; belum diukur.
- `2-peta.png`: keterangan memakai dua baris dan legenda menutupi sudut kiri bawah peta.

Cara ulang: `flutter test docs/ux-audit/capture_screens_test.dart --update-goldens`
