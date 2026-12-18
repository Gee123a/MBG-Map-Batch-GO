# Product — MBG-Map-Batch-GO

Proyek mahasiswa mata kuliah Artificial Intelligence (ALP), bukan aplikasi resmi Badan Gizi Nasional (BGN).

## Platform
- Mobile app Flutter (Android & iOS; Chrome untuk dev/preview).
- Berjalan lokal di perangkat **tanpa server**.

## Users
- Tim operasional dapur MBG (perencana masak & pengantaran, studi kasus SPPG Jemur Wonosari, Surabaya) yang membutuhkan jadwal masak dan rute pengantaran yang langsung terbaca tanpa jargon AI berlebihan.

## Product purpose
- Merencanakan jadwal batch masak mundur dari jam makan sekaligus rute pengantaran ke sekolah agar porsi tetap **aman** (tiba paling lambat 10 menit sebelum jam makan dan umur makanan paling lama 240 menit) serta meminimalkan risiko porsi dan jarak tempuh.

## Positioning
- Menggabungkan pengelompokan sekolah (k-means), optimasi rute & jadwal masak mundur (Simulated Annealing), dan estimasi risiko porsi (Bayesian Network) dalam satu fungsi biaya eksak, lalu diuji secara terukur terhadap tiga pembanding: **B1 Greedy**, **B2 SA rute saja**, dan **B3 rute lalu jadwal**.

## Operating context
- Perencanaan harian dapur MBG & evaluasi/demo proyek ALP.
- Matriks waktu tempuh OpenRouteService disimpan sebagai JSON lokal di `assets/data/` agar aplikasi berjalan offline tanpa panggilan API saat runtime.

## Capabilities and constraints
- Tim 3 orang (Ivan, Wesley, Nicholas), target 12 Jan.
- Tanpa server; API key OpenRouteService tidak masuk repo (disimpan di file lokal tidak ter-commit).
- Data sintetis (10, 15, 20 sekolah dalam radius 6 km) wajib berlabel `is_synthetic: true`; 6 sekolah nyata berasal dari wilayah SPPG Jemur Wonosari.
- Tabel peluang (CPT) Bayesian Network diisi asumsi tim (bukan dilatih dari data historis).

## Brand commitments
- Bahasa Indonesia operasional yang jelas dan jujur terhadap data sintetis, asumsi tim, serta hasil uji hipotesis (H1–H4 dicatat apa adanya).
- Tidak pernah menyembunyikan pelanggaran jam makan, umur makanan > 240 menit, atau kelebihan muatan kendaraan.

## Product principles (usulan)
1. Tunjukkan dampak di peta dan jadwal, bukan sekadar angka mentah.
2. Setiap perubahan skenario (kapasitas, macet, menu, suhu) langsung terlihat akibatnya pada rute, jam mulai masak, dan biaya.

## Accessibility & inclusion (usulan)
- Kontras tinggi di atas tile OpenStreetMap (polyline rute disertai outline putih dan badge nomor urut kunjungan).
- Warna kendaraan dibedakan juga dengan label (`K1`, `K2`, dst.) dan nomor urut agar tetap terbaca bagi pengguna buta warna.
