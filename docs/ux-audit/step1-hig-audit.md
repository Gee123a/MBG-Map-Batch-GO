# Step 1 — Audit HIG layar Input, Peta, Hasil (ivan-claude-code)

Metode: baca kode (`lib/app/screens/*.dart`, `lib/app/app_shell.dart`, `lib/app/app_palette.dart`, `lib/map/map_legend.dart`, `lib/map/mbg_map_view.dart`) terhadap `docs/DESIGN.md` §4–§7 dan referensi HIG di skill `apple-design`. **Belum diverifikasi visual** (screenshot dan ukuran sentuh sebenarnya ada di step 2). Angka kontras dihitung dari hex token.

## Yang sudah sesuai
- Input: pilihan 2–3 opsi memakai `ChoiceChip` dengan centang dan tepi `primary`, tidak hanya warna (`input_screen.dart:194-211`; DESIGN §4). Label selalu di atas (`input_screen.dart:7-10`).
- Input: tombol 48dp, nonaktif dan berlabel "Sedang berjalan…" saat `busy` (`input_screen.dart:150-157`; DESIGN §4).
- Tab bar tidak menonaktifkan tab Peta/Hasil sebelum skenario jalan, sesuai `tab-bars.md › Best practices` ("Don't disable or hide tab bar buttons"). Layar kosong diberi teks (`map_screen.dart:67-72`, `result_screen.dart` baris 23).
- Hasil: ringkasan di atas, jadwal per kendaraan, tabel banding terlipat (`result_screen.dart:156`; DESIGN §4 urutan hierarki).
- Peringatan muatan memakai ikon dan teks, bukan warna saja (`result_screen.dart:320-330`; `color.md › Color`: "Avoid relying solely on color").
- Tabel banding: kolom Metode tetap, sisanya digulir horizontal, baris terpilih diberi centang (`result_screen.dart:455-500`).

## Temuan

**High**
1. **Default kapasitas tidak sesuai keputusan Gran Max.** `_capacityController = '1100'` dan `_vehicleCountController = '3'` (`input_screen.dart:28-29`). Keputusan step pertanyaan 1: kapasitas 800, jumlah kendaraan 2 (Juknis hal. 76). Layar Input belum memberi peringatan sebelum "Jalankan" bila total kapasitas < porsi. Peringatan baru ada di Hasil. Menunggu OK Ivan (lihat chat).
2. **Input tidak memberi tahu galat kapasitas sebelum submit.** Validasi hanya jalan saat `_submit` (`input_screen.dart:45`). Tidak ada `autovalidateMode`, jadi galat angka baru muncul setelah tombol ditekan. `entering-data.md › Best practices` menyarankan label dan petunjuk yang jelas di awal. Pesan validator (`InputValidation`) belum saya baca; cek di step 2.

**Medium**
3. **Nama sekolah di peta hanya lewat tooltip.** Marker dan depot memakai `Tooltip` (`mbg_map_view.dart:154-168`, `116-117`). Di layar sentuh, tooltip muncul saat tekan lama, tidak saat tap biasa. Nama sekolah tidak terbaca di peta untuk pengguna layar sentuh. Ini penilaian sendiri berdasarkan perilaku Tooltip; perlu dicek di emulator.
4. **Indikator memuat di Peta tanpa teks.** `CircularProgressIndicator` saja (`map_screen.dart:91-94`). DESIGN §5 hanya meminta indikator kecil; tidak ada teks status. Ini bisa dibiarkan, tapi teks "Memuat peta…" lebih jelas.
5. **Kartu Peta memakai legenda di pojok kiri bawah** (`mbg_map_view.dart:218-221`), sesuai DESIGN §4. Legenda menutupi sebagian peta di layar kecil; perlu dicek di step 2.

**Low**
6. **Dot "Terlambat" berwarna `warn` (#D97706) di atas `warnTint` (#FEF3C7).** Kontras dihitung ≈ 2.9:1. Teks label tetap `text` dan terbaca (kontras aman), jadi hanya titik dot yang di bawah 3:1 untuk objek non-teks (`accessibility.md › Vision`, butuh kontras 3:1 pada indikator). Perbaikan kecil: warna dot lebih gelap atau tambahkan bentuk.
7. **Teks metadata 12sp `textMuted` (#64748B).** Pada putih ≈ 4.8:1 (lulus AA). Pada tint pil/sorot belum dihitung; cek bila dipakai di atas latar berwarna.

**Catatan platform (penilaian sendiri)**
- Aplikasi memakai `NavigationBar` Material 3 dan `ExpansionTile` Material di kedua platform. Pada iOS, pola ini tidak sama dengan tab bar native. Ini bisa diterima untuk Flutter, tetapi tim perlu memutuskan apakah ingin mengikuti look iOS (`designing-for-ios.md`) atau cukup konsisten.
- Target sentuh tidak bisa dipastikan dari kode. Tombol utama 48dp sudah sesuai minimum 44pt (`accessibility.md`, tabel Mobility); chip dan dropdown bergantung pada default Material, cek di step 2.

## Belum dicek
- Ukuran sentuh chip, dropdown, dan baris tabel pada 360dp.
- Pesan galat sebenarnya dari `InputValidation`.
- Tampilan visual (warna, jarak, legenda menutupi peta) di emulator. Dijadwalkan step 2.
