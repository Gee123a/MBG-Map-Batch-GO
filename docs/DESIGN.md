# DESIGN — MBG-Map-Batch-GO visual identity

*(Seluruh bagian di bawah ini adalah **usulan desain** tim, belum ditetapkan di dokumen proposal.)*

## 1. Visual pillar (usulan)
"Bersih, operasional, cepat dibaca" — light mode Material 3 berlatar netral agar rute berwarna di peta dan tabel evaluasi langsung menonjol.

## 2. Tokens (usulan)
| Token | Value | Used for |
|---|---|---|
| `color.primary` | Material Green seed (`Colors.green`) | Aksi utama (`Jalankan`), aksen navigasi |
| `color.error` | `theme.colorScheme.error` | Peringatan kapasitas & status tidak aman |
| `map.depot` | Penanda dapur SPPG (ikon & warna berbeda dari sekolah) | Titik awal rute di `MbgMapView` |
| `map.routePalette` | Palet kontras tinggi per kendaraan (`MapConfig.routePalette`) | Polyline rute + outline putih + badge nomor urut |
| `font.body` | Font sistem Material (`Roboto` / `SF Pro`) | Teks layar Input, Peta, dan tabel Hasil |

## 3. Asset & map standards (usulan)
- **Tile peta**: OpenStreetMap (`https://tile.openstreetmap.org/{z}/{x}/{y}.png`) via `flutter_map`, wajib menyertakan atribusi `© OpenStreetMap contributors` dan `userAgentPackageName` (`com.team6.mbg_map_batch_go`).
- **Aset JSON**: disimpan di `assets/data/` dengan format `snake_case` dan flag `is_synthetic` (`true` untuk data sintetis, `false` untuk data nyata SPPG Jemur Wonosari).
- **Aksesibilitas peta**: setiap rute kendaraan dibedakan dengan warna dari `routePalette`, garis outline putih, serta badge nomor urut kunjungan (`1, 2, ...`).
