# Step 13: Review Silang `docs/UX_AUDIT.md`

Dasar review: `docs/UX_AUDIT.md` (`a985e6b` di `ux-audit/step1-claude-code`), dibandingkan terhadap `docs/ux-audit/step6-app-flows.md` (`c08bb7c`), `step7-comparison-matrix.md` (`2ae99d4`), `step9-user-flow-check.md` (`633e636`), `step10-wcag-touch-targets.md` (`a9a3503`), `step11-animation-check.md` (`1278cae`), serta kode Flutter di `lib/`.

---

## 1. Temuan / Klaim yang Tidak Terbukti atau Perlu Koreksi

### C-1. Ukuran teks tetap, tidak mengikuti pengaturan teks sistem
- **Status review silang:** **Klaim dampak tidak terbukti (perlu koreksi teknis).**
- **Alasan:** Di Flutter, `TextStyle(fontSize: ...)` secara bawaan tetap ikut diskalakan oleh `MediaQuery.textScalerOf(context)` ketika pengguna mengubah ukuran font sistem, kecuali bila `textScaler: TextScaler.noScaling` dipasang secara eksplisit (dan di `lib/app/` maupun `lib/map/` tidak ada penonaktifan tersebut).
- **Yang sebenarnya berisiko:** bukan teks gagal membesar, melainkan **risiko overflow atau teks terpotong** pada `textScaler` 1.5 hingga 2.0, terutama di komponen berukuran tetap seperti `_headerHeight = 40`, `_rowHeight = 56`, dan lebar kolom tetap di `result_screen.dart:107-116`. Hal ini masih **belum diuji**.

### H-2. Tap pada marker sekolah tidak melakukan apa pun (bagian Pembanding)
- **Status review silang:** **Bukti kode aplikasi kita terbukti; rujukan pembanding TIDAK TERBUKTI.**
- **Alasan:** `docs/UX_AUDIT.md` baris 45 mengutip *"Spoke dan RoadWarrior membuka info stop saat pin diketuk (`docs/ux-audit/step6-app-flows.md`, poin 2)"*. Kutipan itu berasal dari draf lama `de7484b` yang sudah dicabut di Review 6. Pada `step6-app-flows.md` versi final (`c08bb7c`), interaksi tap pin pada Spoke dan RoadWarrior berstatus **`[belum diverifikasi langsung]`**.
- **Rekomendasi:** Pertahankan temuan H-2 berdasarkan bukti kode (`map_screen.dart:137-141`, `mbg_map_view.dart:166-168`) dan `gestures.md`, tetapi hapus klaim pembanding Spoke/RoadWarrior atau tandai sebagai belum diverifikasi.

### M-1. Legenda mengambang menutupi sudut peta (bagian Pembanding)
- **Status review silang:** **Bukti kode & screenshot aplikasi kita terbukti; rujukan pembanding TIDAK TERBUKTI.**
- **Alasan:** `docs/UX_AUDIT.md` baris 64 mengutip *"Upper dan OptimoRoute menaruh daftar di bottom sheet atau header (`step6-app-flows.md`, ringkasan poin 3)"*. Kutipan itu juga berasal dari draf lama `de7484b` dan sudah dihapus di `c08bb7c`. `step7-comparison-matrix.md` (`2ae99d4`, Temuan #3) sendiri menegaskan bahwa pembanding belum menunjukkan pola legenda tersebut sehingga tidak bisa dijadikan dasar.
- **Rekomendasi:** Pertahankan temuan M-1 berdasarkan `screenshots/2-peta.png` dan `mbg_map_view.dart:218-221`, dan hapus rujukan pembanding Upper/OptimoRoute.

---

## 2. Catatan Konflik Aturan & Batasan Bukti

- **M-3 & M-4 (efek tekan `0.97` & getaran galat `360ms`):** Fakta kode bahwa efek tekan dan getaran tidak ada memang **terbukti**, tetapi aturan `ui-animation.md` bertentangan dengan `docs/DESIGN.md §7` (*"Gerakan minimal. Tidak ada animasi dekoratif; hanya indikator memuat"*) dan `§8` (animasi khusus di luar cakupan). Keduanya bukan cacat yang wajib diubah tanpa persetujuan Ivan.
- **M-6 (pola Upper dari App Store):** Keberadaan fitur validasi alamat dan pin berkode warna **terbukti tertulis di deskripsi App Store Upper**, tetapi perilaku UI dan teks error-nya belum diverifikasi lewat instalasi/screenshot.
- **L-6 (lebar `ChoiceChip` pendek):** Belum terbukti memenuhi atau gagal 48dp horizontal karena belum diukur lewat render box di test/perangkat.

---

## 3. Verifikasi Temuan Lain & Temuan yang Terlewat

- **Terbukti dari kode, screenshot, atau hitungan:** `H-1` (tabel `548dp` terpotong di `390dp`), `H-2` (bagian kode `onSchoolTap`), `H-3` (`input_screen.dart:28-29`), `H-4` (`input_screen.dart:45`), `M-1` (bagian screenshot & kode legenda), `M-2` (`map_screen.dart:91-94`), `M-5` (`border` `1.23:1`), `L-1` (`warn` dot `2.86:1`), `L-2` (`Brightness.light`, memang di luar cakupan `DESIGN.md §8`), `L-3` (`NavigationBar`), `L-4` (`Tooltip` tanpa `waitDuration`), `L-5` (`disableAnimations` tidak dicek).
- **Tambahan dari Step 9 yang belum masuk ke `docs/UX_AUDIT.md`:**
  1. `docs/PRD.md` §3 (baris 17) masih menulis bahwa opsi metode utama nonaktif menunggu integrasi akhir, padahal sudah aktif di `input_screen.dart:35`.
  2. Skala jarak `12dp` dan `6dp` dipakai di `input_screen.dart`, `map_screen.dart`, dan `result_screen.dart`, berbeda dari kelipatan `8dp` yang ditetapkan di `docs/DESIGN.md §3`.
