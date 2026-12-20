# Step 11: Cek Animasi dan Interaksi terhadap `ui-animation`

Dasar: aturan di `~/.agents/rules/ui-animation.md` (10 aturan) dan `docs/DESIGN.md §7` ("Gerakan minimal. Tidak ada animasi dekoratif; hanya indikator memuat."). Aturan ini ditulis untuk web (CSS), jadi tiap aturan diterjemahkan ke padanan Flutter. Bukti: pencarian `grep` di `lib/` dan kode `lib/app/`, `lib/map/`, `lib/main.dart`.

Batasan: tidak ada perekaman video. Perilaku animasi default Material diambil dari kode, belum dilihat di perangkat.

## Temuan pencarian kode

- Tidak ada animasi kustom: tidak ditemukan `AnimationController`, `AnimatedContainer`, `AnimatedSwitcher`, `TweenAnimationBuilder`, `Hero`, `Transform`, `Opacity`, `FadeTransition`, atau `Curves`/`Duration` untuk animasi.
- Tidak ada pengecekan `MediaQuery.disableAnimations` (padanan `prefers-reduced-motion`).
- Tidak ada pengaturan `waitDuration` atau `TooltipTheme`.
- Tidak ada pergantian tema (`ThemeMode`), hanya terang.
- Satu-satunya dasar animasi adalah bawaan Material: ripple tombol, transisi warna chip, indikator tab `NavigationBar`, expand `ExpansionTile`, dan `CircularProgressIndicator`.

## Kesesuaian per aturan `ui-animation`

| Aturan | Terjemahan Flutter | Status | Bukti |
|---|---|---|---|
| **Entrances** dari `scale 0.97` + `opacity 0` | Tidak ada entrance kustom. Ganti layar memakai `IndexedStack` (tanpa transisi) | **Tidak berlaku** | `app_shell.dart:43-50` |
| **Buttons** scale `0.97` saat ditekan (150ms ease-out) | Tombol memakai ripple default. Tidak ada scale saat ditekan | **Tidak dipenuhi** | `input_screen.dart:150-158`, `main.dart:60-65` |
| **Errors** shake `0, -10, 10, -6, 6, -3, 0` px selama 360ms + field merah | Field merah sudah ada (`errorBorder`, `main.dart:92-94`). Shake belum ada | **Sebagian** | `main.dart:92-94` |
| **Steppers** slide dari arah navigasi | Tab bukan stepper. Tidak ada transisi | **Tidak berlaku** | `app_shell.dart:43-50` |
| **Accordions** `height: auto` animasi halus | `ExpansionTile` sudah animasi tinggi bawaan Material | **Dipenuhi (bawaan)** | `result_screen.dart:156-184` |
| **Movement** hanya `transform` | Tidak ada posisi manual. Pan peta dikelola `flutter_map` | **Tidak berlaku** | `mbg_map_view.dart` |
| **Theme switches** matikan transisi | Tidak ada pergantian tema | **Tidak berlaku** | `main.dart:13-41` |
| **Tooltips** hanya tooltip pertama yang ditunda | `Tooltip` tanpa `waitDuration`. Pola "tooltip pertama saja" belum diatur. Perilaku default perlu dicek | **Belum diverifikasi** | `mbg_map_view.dart:115, 167` |
| **Flicks & drags** lepas ke spring `bounce 0` | Pan peta mengikuti `flutter_map` | **Belum diverifikasi** | `map_screen.dart:137-141` |
| **Carousels** resistensi di ujung | Tidak ada carousel | **Tidak berlaku** | - |

## Pelanggaran terhadap `DESIGN.md §7` (gerakan minimal)

- Tidak ada animasi dekoratif. Hanya indikator memuat dan transisi Material bawaan. **Dipenuhi.**
- `CircularProgressIndicator` di `map_screen.dart:91-94` adalah satu-satunya indikator memuat di Peta, dan tidak punya teks (sudah dicatat di langkah 8, M3).

## Interaksi yang perlu diperhatikan

1. **Tombol Jalankan:** setelah ditekan, teks berubah ke "Sedang berjalan…" (`input_screen.dart:157`), tetapi tab langsung berpindah ke Peta (`app_shell.dart:31`). Perubahan tombol nyaris tidak terlihat (sudah dicatat di langkah 9).
2. **Galat validasi:** muncul tanpa animasi dan tanpa getaran. Ini melewatkan umpan balik tambahan yang diminta aturan "Errors". Tanpa getaran, field merah tetap terlihat, tetapi kurang menonjol.
3. **Ripple dan chip:** umpan balik sentuh sudah ada dari Material (ripple, perubahan warna chip). Ini cukup untuk pengguna tanpa menambah animasi.

## Rekomendasi (untuk langkah 12 dan 14, sebelum perubahan UI memerlukan persetujuan gambar)

- **Medium:** tambahkan efek tekan 0.97 pada tombol Jalankan (`AnimatedScale`, 150ms). Usulan ini perlu mockup dan persetujuan Ivan.
- **Medium:** tambahkan getaran 360ms pada field yang galatnya baru muncul saat submit. Usulan ini juga perlu mockup dan persetujuan Ivan.
- **Low:** atur `MediaQuery.disableAnimations` agar animasi tekan dan getaran dimatikan saat pengguna meminta gerakan minimal.
- **Low:** atur `waitDuration` pada `Tooltip` sesuai aturan "hanya tooltip pertama".
- **Catatan:** kedua perubahan Medium tidak wajib menurut `DESIGN.md §7` (gerakan minimal). Keputusan ada pada Ivan.

## Ringkasan

Aplikasi tidak punya animasi kustom, dan itu sesuai `DESIGN.md §7`. Dua aturan `ui-animation` yang relevan belum dipenuhi: efek tekan tombol dan getaran galat. Satu aturan (gerakan minimal untuk preferensi sistem) belum diperiksa. Aturan lain tidak berlaku pada layar ini.
