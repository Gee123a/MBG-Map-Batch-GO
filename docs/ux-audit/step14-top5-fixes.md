# Step 14: 5 Perbaikan Teratas

Dasar: `docs/UX_AUDIT.md` (`a985e6b`) dengan koreksi dari review silang langkah 13 (`e0502b0`). Urutan berdasarkan tingkat keparahan, lalu dampak ke pengguna dan biaya perubahan.

Aturan pemilik (`AGENTS.md §1`): `lib/app/` milik Wesley, `lib/map/` milik Nicholas, `lib/main.dart` milik koordinator. Semua perbaikan di bawah dibatasi ke `lib/app/`. Jika ada yang menyentuh file lain, itu ditandai sebagai butuh izin pemilik.

Aturan Ivan (chat): setiap perubahan UI wajib mockup dan persetujuan Ivan sebelum diimplementasikan. Langkah 15 hanya dikerjakan setelah ada persetujuan.

## Daftar

| # | Temuan | Keparahan | File (dalam `lib/app/`) | Perubahan | Perlu mockup | Perlu keputusan |
|---|---|---|---|---|---|---|
| 1 | C-1: ukuran teks tetap | Critical | `screens/result_screen.dart`, `screens/map_screen.dart`, `screens/input_screen.dart` | Uji dulu dengan `textScaler` 1.5 dan 2.0 untuk menemukan overflow. Perbaikan menyusul setelah daftar overflow ada | Tidak (tanpa perubahan visual dulu) | Tidak |
| 2 | H-4: galat hanya saat submit | High | `screens/input_screen.dart:45` | Tambah `autovalidateMode: AutovalidateMode.onUserInteraction` pada field kendaraan | Ya (field muncul merah saat mengetik) | Tidak |
| 3 | H-3: default kapasitas dan kendaraan | High | `screens/input_screen.dart:28-29` | Kapasitas default 800 (sudah disetujui di chat). Jumlah kendaraan 2 (belum disetujui) | Tidak (hanya nilai default) | **Ya**: jumlah kendaraan 2 atau 3 |
| 4 | H-1: tabel Hasil terpotong | High | `screens/result_screen.dart:107-111`, tabel di sekitar baris 686 | Lipat kolom Umur dan Status di bawah nama sekolah pada layar sempit, atau pindah jam ke baris kartu | **Ya** | Ya: pilih desain (lipat atau pindah) |
| 5 | H-2: tap marker tidak berfungsi | High | `screens/map_screen.dart:137-141` (meneruskan `onSchoolTap`) | Tap marker membuka kartu kecil: nama sekolah, urutan kendaraan, jam tiba. Kartu dibuat di `lib/app/` | **Ya** | Ya: bentuk kartu (bottom sheet atau kartu mengambang) |

Catatan:
- `mbg_map_view.dart` (milik Nicholas) sudah menerima `onSchoolTap`. Tidak perlu diubah.
- Item 5 dan item 1 saling terkait: tap marker yang membuka kartu bisa menjadi tempat teks besar diuji.

## Urutan kerja setelah persetujuan

1. Item 1 (uji teks besar, tanpa perubahan visual). Hasilnya dilaporkan dulu.
2. Item 2 (galat dini). Mockup, lalu setelah disetujui, diterapkan.
3. Item 3 (default). Menunggu keputusan jumlah kendaraan.
4. Item 4 dan 5 dikerjakan terpisah. Masing-masing butuh mockup.

Langkah 15 (terapkan satu perbaikan di branch sendiri) memakai item 2 karena paling kecil dan tidak mengubah tata letak. Mockup harus disetujui dulu.

## Di luar lima besar (catat, tidak dikerjakan sekarang)

- M-2: spinner di Peta tanpa teks (`map_screen.dart:91-94`). Kecil, bisa menyusul.
- M-3 dan M-4: efek tekan dan getaran. Bertentangan dengan `DESIGN.md §7`, perlu keputusan Ivan.
- M-5: kontras batas field (`app_palette.dart`, milik Wesley dan koordinator). Di luar `lib/app/` untuk nilai warna, jadi perlu izin.
- M-1: legenda peta. Menunggu hasil item 5.

## Keputusan yang diminta dari Ivan

1. Setujui urutan 1 sampai 5, atau ganti.
2. Jumlah kendaraan default: 2 (usulan) atau 3 (sekarang).
3. Item 4 dan 5: pilih desain setelah melihat mockup.
