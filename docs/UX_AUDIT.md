# UX/UI Audit: MBG-Map-Batch-GO (layar Input, Peta, Hasil)

Status: draf langkah 12 master plan. Belum direview silang (langkah 13). Belum ada perbaikan yang diterapkan.

## Ruang lingkup dan batasan

- **Layar:** Input, Peta, dan Hasil (`lib/app/`, `lib/map/`, `lib/main.dart`).
- **Dasar:** kode, screenshot dari tes Flutter (`docs/ux-audit/screenshots/`), `docs/DESIGN.md`, `docs/PRD.md`, aturan HIG dari skill `apple-design`, aturan `ui-animation`, dan pembanding 7 aplikasi (`docs/ux-audit/step6-app-flows.md`).
- **Batasan utama:** belum diuji di perangkat Android atau iOS. Tile peta dan OSRM tidak tersedia di tes. Ukuran teks sistem besar belum diuji. Aplikasi pembanding belum diinstal.

Setiap temuan diberi kode: tingkat keparahan, sumber (file dan baris, atau bagian HIG), dan status verifikasi.

## Ringkasan

| Tingkat | Jumlah | Inti |
|---|---|---|
| Critical | 1 | Ukuran teks tetap, tidak ikut pengaturan sistem |
| High | 4 | Tabel Hasil tidak muat, tap marker tidak berfungsi, default kapasitas belum sesuai Gran Max, validasi hanya saat submit |
| Medium | 6 | Legenda menutupi peta, spinner tanpa teks, tidak ada efek tekan dan getaran, kontras batas field, perbandingan pembanding |
| Low | 6 | Kontras titik status, mode gelap, tab bar Material, tooltip, gerakan minimal, lebar chip |

Yang sudah baik ada di bagian "Yang sudah berfungsi".

---

## Critical

### C-1. Ukuran teks tetap, tidak mengikuti pengaturan teks sistem
- **Bukti:** 31 literal `fontSize:` di `lib/app/` dan `lib/map/` (contoh `result_screen.dart:138`, `result_screen.dart:272`, `map_screen.dart:128`). Tidak ada `textScaler` atau `MediaQuery` di kedua folder.
- **Sumber:** `typography.md › Supporting Dynamic Type` (teks mengikuti pengaturan sistem); skill `apple-design` Lens 1 ("Text scales with the system setting").
- **Dampak:** pengguna dengan teks besar tidak mendapat teks yang lebih besar di sebagian besar layar.
- **Status:** dari kode. Belum diuji dengan skala 1,5 sampai 2,0 (`docs/ux-audit/step8-hig-flutter-audit.md`, C1).

## High

### H-1. Tabel jadwal per kendaraan tidak muat di 390dp
- **Bukti:** lebar kolom 150 + 72 + 72 + 84 + 170 = 548dp (`result_screen.dart:107-111`). Viewport kartu sekitar 366dp. Tabel digulir horizontal tanpa petunjuk (`result_screen.dart`, `SingleChildScrollView`).
- **Screenshot:** `docs/ux-audit/screenshots/3-hasil.png`. Judul "Umur (menit)" terpotong di tepi kanan.
- **Sumber:** `layout.md › Adaptability` ("adapts gracefully and consistently"); skill `apple-design` Lens 3 ("same functions at any size").
- **Status:** terlihat di screenshot uji. Belum diuji di perangkat.

### H-2. Tap pada marker sekolah tidak melakukan apa pun
- **Bukti:** `map_screen.dart:137-141` tidak meneruskan `onSchoolTap`. Callback sudah tersedia di `mbg_map_view.dart:166`, tetapi bernilai null. Satu-satunya respons adalah `Tooltip` (`mbg_map_view.dart:167-168`), yang muncul saat tekan lama.
- **Sumber:** `gestures.md` ("people expect tap to activate or select an object").
- **Pembanding:** Spoke dan RoadWarrior membuka info stop saat pin diketuk (`docs/ux-audit/step6-app-flows.md`, poin 2).
- **Status:** dari kode.

### H-3. Default kapasitas dan jumlah kendaraan belum sesuai keputusan Gran Max, dan belum ada peringatan sebelum Jalankan
- **Bukti:** `input_screen.dart:28-29` (`'3'` kendaraan, `'1100'` porsi). Keputusan dari chat: kapasitas default 800 (box standar Gran Max, estimasi). Usulan dua kendaraan karena Juknis hal. 76 membatasi roda-4 maksimal dua unit. Peringatan kapasitas hanya ada di Hasil (`result_screen.dart`, pil "Melebihi kapasitas").
- **Sumber:** `docs/FINDINGS.md §5.6–5.7`; Juknis hal. 76 dan 177–178.
- **Catatan:** angka 800 dan tinggi box masih estimasi [E]. Perubahan default menunggu persetujuan pemilik `lib/app` dan Ivan.
- **Status:** keputusan kapasitas sudah ada. Perubahan kode belum.

### H-4. Galat validasi Input hanya muncul setelah tombol Jalankan ditekan
- **Bukti:** `input_screen.dart:45` memanggil `validate()` hanya di `_submit`. Tidak ada `autovalidateMode`.
- **Sumber:** `docs/ux-audit/step1-hig-audit.md` (High). Di langkah 8, tingkatnya Medium. Dokumen ini memakai High sesuai langkah 1 karena galat kapasitas berpengaruh langsung ke hasil.
- **Catatan:** `feedback.md › Best practices` menyebut status sebaiknya dekat item yang dijelaskan.
- **Status:** dari kode.

## Medium

### M-1. Legenda mengambang menutupi sudut peta
- **Bukti:** `mbg_map_view.dart:218-221` (`Alignment.bottomLeft`, `MapLegendCard`). Di `2-peta.png`, legenda menutupi sebagian peta dan berdekatan dengan atribusi OSM.
- **Pembanding:** Upper dan OptimoRoute menaruh daftar di bottom sheet atau header (`step6-app-flows.md`, ringkasan poin 3).
- **Status:** dari screenshot dan kode. Penilaian sendiri, tidak ada rujukan HIG spesifik.

### M-2. Spinner di Peta tanpa teks status
- **Bukti:** `map_screen.dart:91-94` hanya `CircularProgressIndicator`. Di Hasil ada teks "Menghitung rute dan jadwal…" (`result_screen.dart:51`).
- **Sumber:** `loading.md › Best practices` ("Show something as soon as possible ... placeholder text, graphics, or animations").
- **Status:** dari kode.

### M-3. Tombol tidak memberi efek tekan 0.97
- **Bukti:** tombol Jalankan memakai ripple bawaan (`input_screen.dart:150-158`, `main.dart:60-65`). Tidak ada scale saat ditekan.
- **Sumber:** `ui-animation.md` ("Buttons: Scale to 0.97 while pressed").
- **Status:** dari kode (`docs/ux-audit/step11-animation-check.md`). Perubahan UI butuh mockup dan persetujuan Ivan.

### M-4. Galat validasi tidak bergetar
- **Bukti:** field menjadi merah lewat `errorBorder` (`main.dart:92-94`). Tidak ada animasi getaran.
- **Sumber:** `ui-animation.md` ("Errors / Wrong Input: Shake field ... over 360ms and turn it red").
- **Status:** dari kode. Perubahan UI butuh mockup dan persetujuan Ivan.

### M-5. Batas field dan chip tidak aktif terlalu tipis
- **Bukti:** `#E2E8F0` di atas putih = 1,23:1 (`app_palette.dart:15`, `main.dart:84-87`, `input_screen.dart:206-208`).
- **Sumber:** WCAG 2.1 SC 1.4.11 (komponen UI perlu kontras 3:1 bila diperlukan untuk mengenali kontrol). Rujukan ini dari hitungan sendiri, bukan dari dokumen HIG.
- **Status:** dari hitungan kontras (`docs/ux-audit/step10-wcag-touch-targets.md`).

### M-6. Pembanding punya dua pola yang belum kita miliki
- **Pola:** validasi alamat sebelum rute jalan (Upper, App Store); pin berkode warna untuk membedakan tipe titik (Upper, App Store).
- **Status:** dari deskripsi App Store, belum dari instalasi (`docs/ux-audit/step7-comparison-matrix.md`).

## Low

### L-1. Titik "Terlambat" berkontras 2,86:1
- **Bukti:** `result_screen.dart:92` (`AppPalette.warn` #D97706 di atas `warnTint` #FEF3C7).
- **Sumber:** `color.md` ("Avoid relying solely on color"). Pil punya label teks, jadi dampaknya kecil.
- **Status:** dari hitungan kontras.

### L-2. Mode gelap tidak didukung
- **Bukti:** `main.dart:24` (`Brightness.light`).
- **Sumber:** `color.md` (dark appearance). `docs/DESIGN.md §8` mencantumkan mode gelap di luar cakupan. Ini catatan keputusan lingkup, bukan kesalahan.

### L-3. Tab bar memakai `NavigationBar` Material
- **Bukti:** `app_shell.dart:51-62`.
- **Sumber:** `tab-bars.md` (tab bar native). Keputusan tim: tetap Material atau pakai pola iOS. Tidak ada perangkat iOS untuk diuji.

### L-4. Tooltip belum diatur agar hanya tooltip pertama yang ditunda
- **Bukti:** `mbg_map_view.dart:115, 167` tidak mengatur `waitDuration`.
- **Sumber:** `ui-animation.md` (Tooltips).

### L-5. Gerakan minimal sistem belum diperiksa
- **Bukti:** tidak ada pengecekan `MediaQuery.disableAnimations`.
- **Sumber:** `accessibility.md` (reduced motion). Risiko kecil karena tidak ada animasi dekoratif.

### L-6. Lebar ChoiceChip berlabel pendek belum diukur
- **Bukti:** `input_screen.dart:195-210`. Tinggi 48dp sudah terjamin lewat padding Material 3, tetapi lebar chip pendek belum diukur di render box.
- **Sumber:** `accessibility.md` (Controls: 44 pt di iOS, 48dp di Material).
- **Status:** perlu pengukuran di perangkat atau tes widget.

---

## Yang sudah berfungsi

- **Pilihan chip dengan centang dan tepi `primary`** (`input_screen.dart:194-211`). Pilihan aktif tidak hanya dibedakan lewat warna (`color.md`).
- **Tombol Jalankan 48dp, lebar penuh, dan teks berubah saat berjalan** (`input_screen.dart:150-157`).
- **Peringatan muatan dengan ikon dan teks** (`result_screen.dart`, pil "Melebihi kapasitas" dan kartu peringatan).
- **Tab tidak dinonaktifkan** (`tab-bars.md`: "Don't disable or hide tab bar buttons").
- **Kontras teks utama** (17,85:1 di putih; `primary` 7,13:1; label K1 sampai K5 4,60 sampai 5,70:1; semua lulus 4,5:1).
- **Hierarki Hasil** sesuai DESIGN §4: ringkasan dulu, jadwal per kendaraan, lalu tabel banding terlipat.
- **Keadaan kosong dan galat Peta** punya teks jelas (`map_screen.dart:67-72`, `82-87`).
- **Garis rute** memberi tahu pengguna bila garis lurus, bukan rute jalan, dan mengingatkan bahwa jarak tetap dari matriks (`map_screen.dart:153-172`).
- **Gerakan minimal** sesuai DESIGN §7. Hanya bawaan Material.

## Belum diverifikasi

- Tampilan di perangkat Android dan iOS (semua temuan dari kode atau screenshot tes).
- Peta dengan tile dan rute jalan OSRM nyata.
- Ukuran teks sistem besar (C-1).
- Ukuran sentuh chip dan dropdown (L-6).
- Teks galat dan perilaku detail aplikasi pembanding (langkah 6 bertanda `[belum diverifikasi langsung]`).

## Keputusan yang masih terbuka untuk Ivan

1. Default kapasitas 800 dan jumlah kendaraan 2 (H-3).
2. Tingkat keparahan H-4: High (langkah 1) atau Medium (langkah 8).
3. Perubahan UI (H-1, H-2, M-1 sampai M-4): butuh mockup dan persetujuan Ivan sebelum diterapkan (aturan dari chat).
4. Tab bar Material atau pola iOS (L-3).
5. Mode gelap tetap di luar cakupan atau tidak (L-2).

## Sumber dokumen

- `docs/ux-audit/step1-hig-audit.md`, `step2` (screenshot: `docs/ux-audit/screenshots/`), `step7-comparison-matrix.md`, `step8-hig-flutter-audit.md`, `step9-user-flow-check.md`, `step10-wcag-touch-targets.md`, `step11-animation-check.md`.
- `docs/ux-audit/step6-app-flows.md` untuk pembanding.
- `docs/FINDINGS.md §5.6–5.7` dan Juknis hal. 76, 177–178 untuk kapasitas.
- `docs/DESIGN.md` dan `docs/PRD.md` untuk kesesuaian alur.
