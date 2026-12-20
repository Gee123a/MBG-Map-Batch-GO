# Step 8: Audit HIG untuk Flutter (apple-design)

Ruang lingkup: `lib/app/` (Input, Peta, Hasil, shell, palet), `lib/map/` (peta dan legenda), `lib/main.dart` (tema). Aplikasi berjalan di Flutter, jadi istilah Apple diterjemahkan: Dynamic Type ke `MediaQuery.textScaler`, 44pt ke 48dp (Material), tab bar ke `NavigationBar`.

Dasar: referensi di skill `apple-design` (`references/hig/*.md`) yang sudah dibuka: `accessibility.md`, `typography.md`, `color.md`, `layout.md`, `gestures.md`, `feedback.md`, `loading.md`, `tab-bars.md`, `designing-for-ios.md`, `cross-platform.md`. `code-audit.md` tidak relevan: tidak ada Apple Pay, Liquid Glass, atau kode iPhone Duo.

Batasan: audit dari kode dan screenshot uji (langkah 2). Belum diuji dengan ukuran teks sistem besar atau di perangkat. Kontras dihitung dari nilai hex.

## Ringkasan

Hierarki layar dan pola chip sudah sesuai. Dua masalah paling penting: teks memakai ukuran tetap sehingga tidak mengikuti pengaturan teks sistem, dan tabel jadwal Hasil tidak muat di lebar 390dp dengan petunjuk gulir yang lemah.

## Critical

**C1. Ukuran teks tetap, tidak mengikuti Dynamic Type.**
- Kutipan: "Dynamic Type is a system-level feature ... that lets people adjust the size of visible text" (`typography.md › Supporting Dynamic Type`). Lens 1 skill: "Text scales with the system setting".
- Bukti: 31 literal `fontSize:` di `lib/app` dan `lib/map`, misalnya `result_screen.dart:138`, `result_screen.dart:272` (angka persen 32pt), `map_screen.dart:128`. Tidak ada `textScaler` atau `MediaQuery` di `lib/app` dan `lib/map` (dicari dengan grep).
- Dampak: pengguna dengan ukuran teks besar tidak mendapat teks yang lebih besar di sebagian besar layar.
- Perlu dicek: jalankan dengan `textScaler` 1.5 dan 2.0 lalu lihat overflow.

## High

**H1. Tabel jadwal per kendaraan tidak muat di lebar 390dp dan petunjuk gulir lemah.**
- Lebar kolom tetap: `_wSchool` 150, `_wArrival` 72, `_wServe` 72, `_wAge` 84, `_wStatus` 170 (`result_screen.dart:107-111`), total 548dp. Viewport kartu sekitar 366dp.
- Tabel dibungkus `SingleChildScrollView` horizontal (`result_screen.dart:~686`). Header "Umur (menit)" dan kolom Status terpotong di tepi (`screenshots/3-hasil.png`), tanpa indikator bahwa ada kolom lain.
- Kutipan: "Layout follows available space, not device or orientation, with the same functions at any size" (Lens 3 skill, dari `layout.md`). Lihat juga `layout.md › Adaptability`: "Design a layout that adapts gracefully and consistently."
- Perbaikan yang diusulkan: pindahkan jam ke baris kartu (tanpa tabel lebar) atau lipat kolom Umur dan Status di bawah nama sekolah pada layar sempit.

**H2. Tap pada marker sekolah tidak melakukan apa pun.**
- `map_screen.dart:137-141` tidak mengirim `onSchoolTap` ke `MbgMapView`. Callback ada di `mbg_map_view.dart:166`, tetapi bernilai null, sehingga tap tidak terjadi.
- Satu-satunya respons adalah `Tooltip` (`mbg_map_view.dart:167-168`), yang muncul saat tekan lama.
- Kutipan: "people expect tap to activate or select an object" (`gestures.md`, bagian tentang respons gestur).
- Perbaikan: tap marker membuka kartu kecil berisi nama sekolah, urutan kendaraan, dan jam tiba.

## Medium

**M1. Kesalahan galat di layar Input baru muncul setelah tombol ditekan.**
- `input_screen.dart:45` memanggil `validate()` hanya di `_submit`. Tidak ada `autovalidateMode`.
- Penilaian sendiri: tidak ada rujukan HIG spesifik yang saya buka untuk ini. `feedback.md › Best practices` menyebut status sebaiknya dekat dengan item yang dijelaskan ("integrating status feedback into your interface"), yang mendukung perbaikan ini.

**M2. Legenda mengambang menutupi sudut peta.**
- `mbg_map_view.dart:218-221` menaruh `MapLegendCard` di kiri bawah dengan `Alignment.bottomLeft`. Di `screenshots/2-peta.png`, kartu ini menutupi sebagian peta dan berdekatan dengan atribusi OSM.
- Penilaian sendiri (tidak ada rujukan HIG spesifik yang saya buka). Usulan: pindah ke bottom sheet yang bisa digeser, sesuai pola pembanding di `docs/ux-audit/step6-app-flows.md`.

**M3. Indikator memuat di Peta tanpa teks.**
- `map_screen.dart:91-94` hanya `CircularProgressIndicator`.
- Kutipan: "Show something as soon as possible ... consider showing placeholder text, graphics, or animations" (`loading.md › Best practices`).
- Perbaikan kecil: tambahkan teks "Memuat peta…" di bawah indikator.

## Low

**L1. Titik "Terlambat" di pil status memakai `warn` pada `warnTint`.**
- `result_screen.dart:92` (`AppPalette.warn` #D97706 di atas #FEF3C7): kontras 2.86:1. Teks label tetap `text` dan lulus, jadi hanya titik yang di bawah 3:1 untuk objek non-teks.
- Kutipan: "Avoid relying solely on color" (`color.md`). Pil ini sudah punya label teks, jadi dampaknya kecil.

**L2. Mode gelap tidak didukung.**
- `lib/main.dart:24` hanya `Brightness.light`. Kutipan: "Make sure all your app's colors work well in light, dark, and increased contrast contexts" (`color.md`).
- Keputusan lingkup: `docs/DESIGN.md §8` mencantumkan "Mode gelap" di luar cakupan. Ini bukan temuan, hanya catatan.

**L3. Navigasi bawah memakai `NavigationBar` Material.**
- `app_shell.dart:51-62`. Di iOS, `tab-bars.md` mengharapkan tab bar native. Pola ini sah untuk Flutter, tetapi perlu keputusan tim (lihat Platform notes).

## Craft notes

- Ada satu elemen utama per layar: persen porsi aman 32pt (`result_screen.dart:272`) dengan sisanya tenang. Ini sejalan dengan Lens 3 "Is the boldness spent in one place?".
- Pola hierarki Hasil (ringkasan, lalu jadwal, lalu tabel terlipat) sudah sesuai `DESIGN.md §4`.
- Tidak ada templat yang jelas: kartu dibedakan oleh isi, bukan oleh pola berulang. Penilaian sendiri.

## What works

- **Pilihan chip dengan centang** (`input_screen.dart:194-211`): pilihan aktif punya centang dan tepi `primary`, tidak hanya warna. Sesuai `color.md`.
- **Tombol utama 48dp** (`input_screen.dart:154`): di atas minimum 44pt (`accessibility.md`, tabel Mobility). Label berubah saat berjalan (`input_screen.dart:157`).
- **Peringatan muatan dengan ikon dan teks** (`result_screen.dart:320-330`, pil "Melebihi kapasitas" di sekitar baris 675).
- **Baris terpilih di tabel banding** diberi centang dan teks tebal (`result_screen.dart`, `_methodCell`), sesuai "Nothing is conveyed by color alone".
- **Kontras** (dihitung dari hex): teks utama 17.85:1, `textMuted` di putih 4.76:1, `primary` di putih 7.13:1, tombol putih di primary 7.13:1, label K1 sampai K5 di putih 4.60 sampai 5.70:1 (semua di atas 4.5:1). `textMuted` di `surface` 4.55:1 dan di `highlight` 4.52:1: lulus, tetapi margin tipis.
- **Tab bar tidak menonaktifkan** tab (`tab-bars.md`: "Don't disable or hide tab bar buttons").
- **Keadaan kosong** dan **galat** Peta punya teks jelas (`map_screen.dart:67-72`, `map_screen.dart:82-87`).

## Platform notes (Flutter)

- Dynamic Type di Flutter: `MediaQuery.textScaler`.
- Ukuran sentuh: 48dp untuk Material, 44pt untuk iOS. Tombol utama sudah memenuhi keduanya. Chip dan dropdown memakai default Material; perlu diukur di perangkat.
- Tab bar: `NavigationBar` memberi tampilan Material di kedua platform. Keputusan tim: (a) tetap Material untuk konsistensi, atau (b) pakai `CupertinoTabScaffold` di iOS. Saya tidak merekomendasikan (b) tanpa perangkat iOS untuk diuji.

## Yang belum dicek

- Teks besar dan overflow di Flutter (C1).
- Tabel di perangkat sungguhan (H1).
- Ukuran sentuh chip dan dropdown (Platform notes).
- Tap pada marker setelah perbaikan H2 (langkah 18).
