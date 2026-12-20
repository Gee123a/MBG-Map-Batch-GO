# Step 9: Cek Alur Pengguna terhadap `PRD.md` dan `DESIGN.md` §4

Dasar pemeriksaan: kode aktual (`lib/app/app_shell.dart`, `lib/app/input_selection.dart`, `lib/app/screens/input_screen.dart`, `lib/app/screens/map_screen.dart`, `lib/app/screens/result_screen.dart`, `lib/map/mbg_map_view.dart`) serta screenshot Step 2 (`docs/ux-audit/screenshots/1-input.png`, `2-peta.png`, `3-hasil.png`), dibandingkan terhadap `docs/PRD.md` dan `docs/DESIGN.md` (§1, §3, §4, §5, §6).

---

## 1. Alur Navigasi 3 Layar (`AppShell`)

- **Sesuai PRD §2 & DESIGN §4:**
  - Tiga tab navigasi bawah (`Input`, `Peta`, `Hasil`) dengan ikon + label (`lib/app/app_shell.dart:49-62`), tanpa menonaktifkan tab Peta/Hasil sebelum skenario dijalankan.
  - Satu `Future<ScenarioRun>` dibagikan ke `MapScreen` dan `ResultScreen` (`app_shell.dart:23-36`) sehingga skenario hanya berjalan sekali per klik.
  - Keadaan kosong pada Peta dan Hasil menampilkan pesan yang jelas (`map_screen.dart:67-72`, `result_screen.dart:20-25`).
- **Celah alur:**
  - Saat **Jalankan** ditekan, `_onSubmit` langsung memindahkan tab aktif ke indeks `1` (`Peta`) (`app_shell.dart:31`). Akibatnya, perubahan teks tombol Input menjadi `'Sedang berjalan…'` (`input_screen.dart:157`) nyaris tidak sempat terlihat pengguna, dan pengguna langsung melihat `CircularProgressIndicator()` tanpa teks penjelas di `MapScreen` (`map_screen.dart:91-94`), berbeda dari `ResultScreen` yang menampilkan `'Menghitung rute dan jadwal…'` (`result_screen.dart:49-53`).

---

## 2. Layar Input (`InputScreen` & `InputValidation`)

- **Sesuai PRD §2 & DESIGN §4:**
  - Tiga kartu terstruktur: **Skenario**, **Kendaraan**, dan **Metode** (`input_screen.dart:68-148`).
  - Label selalu berada di atas field (`_fieldDecoration` di `input_screen.dart:73, 117, 125, 139`, `_ChoiceRow` di `183-188`).
  - Pilihan 2–3 opsi (`Suhu makanan`, `Jenis menu`, `Kondisi jalan`) memakai `ChoiceChip` dengan centang + tepi `primary`, sedangkan `Data sekolah` dan `Metode` memakai `DropdownButtonFormField` (`input_screen.dart:71-147`).
  - Tombol utama `FilledButton` tinggi `48dp` lebar penuh (`input_screen.dart:150-158`).
- **Celah terhadap PRD & alur pengguna:**
  - **Ketidaksinkronan dokumen `PRD.md` §3:** `docs/PRD.md` §3 masih mencatat *"opsi metode utama masih nonaktif menunggu integrasi akhir"*, padahal di kode `MethodChoice.integrated` sudah aktif dan menjadi default (`input_screen.dart:35`).
  - **Validasi tertunda & tanpa pratinjau kapasitas:** Validasi angka (`InputValidation.vehicleCount` 1..20, `vehicleCapacity` > 0) hanya dipanggil saat `_submit` (`input_screen.dart:45`), tanpa `autovalidateMode`. Selain itu, tidak ada peringatan dini di Input ketika `jumlahKendaraan × kapasitas < totalPorsi` (misalnya 2 Gran Max × 800 = 1.600 < 1.920 porsi pada data nyata 6 sekolah).
  - **Default armada belum sinkron:** `_vehicleCountController = '3'` dan `_capacityController = '1100'` (`input_screen.dart:28-29`) masih mengacu pada kapasitas sebelum keputusan Gran Max standar (800).

---

## 3. Layar Peta (`MapScreen` & `MbgMapView`)

- **Sesuai PRD §2, DESIGN §4 & §6:**
  - Menampilkan marker depot SPPG, marker sekolah bernomor urut, rute berwarna (`K1..Kn`), legenda di pojok kiri bawah (`mbg_map_view.dart:218-221`), dan atribusi OSM (`© OpenStreetMap contributors`).
  - Header Peta menampilkan metode terpilih, label `Data sintetis` bila sintetis (`map_screen.dart:108`), serta keterangan dinamis status OSRM/garis lurus + catatan `TravelMatrix` (`map_screen.dart:112-123, 152-180`).
- **Celah alur & visual (`screenshots/2-peta.png`):**
  - **Pin tidak interaktif pada tap biasa:** `map_screen.dart:137-141` tidak meneruskan `onSchoolTap` ke `MbgMapView`, padahal `MbgMapView` sudah menyediakan callback tersebut (`mbg_map_view.dart:166`). Pengguna layar sentuh hanya bisa mengandalkan `Tooltip` (tekan lama) untuk mengetahui nama sekolah.
  - **Tumpang tindih visual di `2-peta.png`:** Marker biru `1` tertutup di bawah marker `2` pada jarak dekat, dan kartu legenda mengambang di pojok kiri bawah menutupi area peta serta mepet dengan teks atribusi OSM.
  - **State memuat skenario:** `map_screen.dart:91-94` hanya menampilkan `CircularProgressIndicator()` tanpa teks status, berbeda dari `result_screen.dart:49-53`.

---

## 4. Layar Hasil (`ResultScreen`)

- **Sesuai DESIGN §4 (hierarki operasional baru):**
  - Urutan layar sudah mengikuti hierarki operasional yang disetujui di `DESIGN.md` §4:
    1. `_SummaryCard` di paling atas (`result_screen.dart:131`): `%` porsi aman, kendaraan terpakai (`2/3`), mulai masak paling awal, total porsi vs kapasitas total, porsi melebihi kapasitas, dan peringatan `danger` bila kapasitas kurang.
    2. Kartu jadwal per kendaraan (`_VehicleCard` untuk `K1..Kn`, `result_screen.dart:141-150`): jam mulai masak, selesai, berangkat, muatan, serta daftar sekolah.
    3. Tabel perbandingan metode di dalam `ExpansionTile` (`comparison-expansion`, `result_screen.dart:156-184`, default tertutup), menyorot metode terpilih dengan latar `#ECFDF5` + centang, kolom Metode tetap diam saat angka digulir, dan catatan jarak matriks perkiraan.
- **Celah alur baca (`screenshots/3-hasil.png`):**
  - **Kolom jadwal terpotong pada lebar `390dp`:** Lebar total kolom pada tabel jadwal per kendaraan adalah `150 + 72 + 72 + 84 + 170 = 548dp` (`result_screen.dart:107-111`). Pada `3-hasil.png`, judul dan isi kolom **"Umur (menit)"** terpotong di tepi kanan, sedangkan kolom **Status** (yang memuat pil status aman/terlambat/tidak aman sesuai DESIGN §4) tidak tampak sama sekali tanpa menggulir horizontal, dan tidak ada indikator visual bahwa tabel bisa digulir. Hal ini menghambat tujuan utama di `DESIGN.md` §1 (*"Layar dipakai untuk membaca jadwal"*).

---

## 5. Konsistensi Skala Jarak (`DESIGN.md` §3)

- `DESIGN.md` §3 menetapkan skala jarak kelipatan `8dp` (`8, 16, 24, 32`).
- Di kode saat ini masih banyak dipakai `12dp` dan `6dp`, antara lain `padding: EdgeInsets.all(12)` dan `SizedBox(height: 12)` (`input_screen.dart:66, 81, 111, 133, 238, 250`, `result_screen.dart:130, 211`), `SizedBox(height: 6)` (`input_screen.dart:189`, `result_screen.dart:140, 662`), serta `EdgeInsets.fromLTRB(12, 8, 12, 4)` (`map_screen.dart:108`).
