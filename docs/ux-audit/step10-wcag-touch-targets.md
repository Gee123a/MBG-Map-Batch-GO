# Step 10: Cek Kontras WCAG 2.1 dan Ukuran Target Sentuh (Input & Hasil)

Dasar pemeriksaan: token warna di `lib/app/app_palette.dart` dan `lib/main.dart`, serta komponen UI di `lib/app/screens/input_screen.dart`, `lib/app/screens/result_screen.dart`, dan `lib/app/app_shell.dart`. Rasio kontras dihitung secara matematis dari nilai hex RGB sesuai rumus luminansi relatif WCAG 2.1. Ukuran sentuh aktual pada render box belum diukur di perangkat (berdasarkan spesifikasi kode & default Material 3).

---

## 1. Audit Kontras WCAG 2.1

Ambang batas acuan:
- **Teks normal (< 18pt / < 14pt bold):** minimal **4.5:1** (WCAG AA).
- **Komponen UI & grafis non-teks (batas input, titik indikator, ikon):** minimal **3.0:1** (WCAG 2.1 SC 1.4.11).

### A. Pasangan Warna yang Lulus WCAG AA (>= 4.5:1)

| Pasangan Warna (FG di atas BG) | Lokasi Kode | Rasio | Status |
|---|---|---|---|
| `text` (`#0F172A`) di atas `card` (`#FFFFFF`) | `app_palette.dart:11,13` | **17.85:1** | Lulus AA |
| `text` (`#0F172A`) di atas `surface` (`#F8FAFC`) | `app_palette.dart:10,13` | **17.06:1** | Lulus AA |
| `text` (`#0F172A`) di atas `highlight` (`#ECFDF5`) | `app_palette.dart:13,19`, `input_screen.dart:203` | **16.95:1** | Lulus AA |
| `text` (`#0F172A`) di atas `safeTint` (`#DCFCE7`) | `result_screen.dart:81` | **16.26:1** | Lulus AA |
| `text` (`#0F172A`) di atas `warnTint` (`#FEF3C7`) | `result_screen.dart:92` | **16.03:1** | Lulus AA |
| `text` (`#0F172A`) di atas `dangerTint` (`#FEE2E2`) | `result_screen.dart:89,335,371,676` | **14.61:1** | Lulus AA |
| `primary` (`#166534`) di atas `card` (`#FFFFFF`) | `app_palette.dart:12`, `result_screen.dart:274` | **7.13:1** | Lulus AA |
| `white` (`#FFFFFF`) di atas `primary` (`#166534`) | `input_screen.dart:152-153` | **7.13:1** | Lulus AA |
| `primary` (`#166534`) di atas `highlight` (`#ECFDF5`) | `input_screen.dart:199`, `main.dart:25` | **6.77:1** | Lulus AA |
| `danger` (`#DC2626`) di atas `card` (`#FFFFFF`) | `main.dart:18,30,94` (error text/border) | **4.83:1** | Lulus AA |
| `textMuted` (`#64748B`) di atas `card` (`#FFFFFF`) | `app_palette.dart:14` | **4.76:1** | Lulus AA |
| `textMuted` (`#64748B`) di atas `surface` (`#F8FAFC`) | `app_palette.dart:10,14` | **4.55:1** | Lulus AA (margin tipis) |
| `textMuted` (`#64748B`) di atas `highlight` (`#ECFDF5`) | `result_screen.dart` (metode terpilih) | **4.52:1** | Lulus AA (margin tipis) |
| `safe` (`#15803D`) titik di atas `safeTint` (`#DCFCE7`) | `result_screen.dart:81` | **4.57:1** | Lulus AA & UI 3:1 |
| `white` di atas label `K1..K5` (`#2563EB`, `#C2410C`, `#7C3AED`, `#0F766E`, `#DB2777`) | `app_palette.dart:27-33` | **4.60:1 .. 5.70:1** | Lulus AA |

### B. Pasangan Non-Teks di Bawah 3.0:1

1. **Titik status "Terlambat" (`warn` `#D97706` di atas `warnTint` `#FEF3C7`, `result_screen.dart:92`):**
   - Rasio kontras: **2.86:1** (di bawah ambang 3.0:1 untuk grafis/indikator non-teks).
   - Catatan mitigasi: pil status tetap menyertakan teks `"Terlambat"` berwarna `AppPalette.text` (`16.03:1`), sehingga informasi tidak bergantung pada warna titik saja.
2. **Garis tepi `border` (`#E2E8F0` di atas `card` `#FFFFFF`, `app_palette.dart:15`, `input_screen.dart:208`, `main.dart:80-87`):**
   - Rasio kontras: **1.23:1** (di bawah 3.0:1).
   - Dampak di **Input**: batas luar `ChoiceChip` yang tidak aktif (`input_screen.dart:206-208`) dan `enabledBorder` pada `TextFormField` / `DropdownButtonFormField` (`main.dart:84-87`) sangat tipis secara visual. Saat aktif/fokus, keduanya beralih ke `primary` (`7.13:1`), sehingga fokus tetap jelas, tetapi batas idle kurang tegas bagi pengguna low-vision.
3. **Catatan `danger` (`#DC2626`) di atas `dangerTint` (`#FEE2E2`):**
   - Rasio kontras: **3.95:1** (lulus 3.0:1 untuk ikon/border, tidak lulus 4.5:1 untuk teks kecil).
   - Pemeriksaan kode memastikan seluruh teks di dalam `dangerTint` (`result_screen.dart:335,371` dan `_StatusPill` di `result_screen.dart:676`) memakai `AppPalette.text` (`14.61:1`), sedangkan `#DC2626` hanya dipakai untuk ikon peringatan, border kotak, dan titik pil (`>= 3.0:1`).

---

## 2. Audit Ukuran Target Sentuh (Input & Hasil)

Acuan: `DESIGN.md §7` mensyaratkan target sentuh minimal **48dp** (Material 3: 48×48dp; Apple HIG: 44×44pt).

| Komponen | Lokasi Kode | Spesifikasi di Kode | Status Target Sentuh |
|---|---|---|---|
| Tombol utama **Jalankan** | `input_screen.dart:150-158`, `main.dart:64` | `minimumSize: const Size.fromHeight(48)`, lebar penuh | **Memenuhi** (tinggi 48dp, lebar ~366dp pada 390dp). |
| Dropdown **Data sekolah** & **Metode** | `input_screen.dart:71-79, 137-147` | `DropdownButtonFormField` dengan `OutlineInputBorder` (`main.dart:80-101`), `isExpanded: true` | **Memenuhi** (lebar penuh kartu, tinggi input Material >= 48dp; belum diukur di render box). |
| Input angka **Jumlah kendaraan** & **Kapasitas** | `input_screen.dart:115-131` | `TextFormField` dengan `OutlineInputBorder` | **Memenuhi** (lebar penuh kartu, tinggi input Material >= 48dp). |
| Chip pilihan (**Suhu**, **Menu**, **Jalan**) | `input_screen.dart:195-210` | `ChoiceChip` tanpa override `materialTapTargetSize` | **Perlu verifikasi di render box:** `ThemeData` memakai Material 3 (`main.dart:41`) sehingga `materialTapTargetSize` default `padded` memberi area sentuh vertikal 48dp meskipun kotak visual chip lebih pendek, namun lebar chip pendek (mis. `"Panas"`, `"Macet"`) berpotensi mendekati batas 48dp horizontal. |
| Bilah navigasi bawah (**Input**, **Peta**, **Hasil**) | `app_shell.dart:49-62` | Material 3 `NavigationBar` (`NavigationDestination`) | **Memenuhi** (tinggi default Material 3 `80dp`, lebar ~130dp per tab pada 390dp). |
| Header lipat **Perbandingan metode** | `result_screen.dart:156-184` | `ExpansionTile` dengan `title` + `subtitle` | **Memenuhi** (lebar penuh kartu, tinggi >= 56dp). |
| Baris tabel jadwal & tabel banding | `result_screen.dart:115-116` | Non-interaktif (bacaan + gulir horizontal); `_rowHeight = 56`, `_headerHeight = 40` | Bukan target ketuk; tinggi baris 56dp nyaman dibaca. |

---

## Ringkasan Temuan Step 10

1. **Teks kontras aman:** seluruh pasangan teks di Input dan Hasil lulus WCAG AA (`>= 4.5:1`), meskipun `textMuted` di atas `surface` (`4.55:1`) dan `highlight` (`4.52:1`) berada di batas tipis.
2. **Non-teks di bawah 3.0:1:** titik status `"Terlambat"` (`2.86:1`) dan garis tepi `border` `#E2E8F0` di atas putih (`1.23:1`) pada chip tidak terpilih & batas field idle.
3. **Target sentuh:** tombol utama (`48dp`), dropdown, text field, `NavigationBar`, dan `ExpansionTile` memenuhi standar `48dp`; lebar horizontal `ChoiceChip` berlabel pendek perlu verifikasi render box di perangkat/test.
