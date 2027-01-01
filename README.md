# Materi Dart — Algoritma dan Pemrograman

Kurikulum ALPRO UKM PC dari program pertama hingga kasir multi-produk. Ada **46 materi dalam 9 modul**. Setiap topik menyediakan program Dart mandiri dengan `main()`, latihan, serta kuis dengan pembahasan. Jalur ini dikembangkan dari latihan kelas A 2022 dan UTS kelas A–B.

## Belajar di browser

[Buka DartLab](https://laluarifta.github.io/Materi-Dart/) untuk langsung mencoba demo dan kuis. Untuk belajar tanpa internet, unduh [berkas HTML](docs/index.html) melalui **Download raw file** di GitHub, lalu buka `index.html` di browser.

1. Pilih materi dari daftar. Di ponsel, buka menu di kiri atas.
2. Baca **Materi** dari atas. Ikuti perubahan nilai pada contoh, lalu jawab **Cek pemahaman** dengan kata-katamu sendiri. Pilih **Buka jawaban dan alasannya** untuk membandingkan penalaranmu.
3. Ketik langsung di editor [DartPad](https://dartpad.dev/), misalnya ganti `jumlah++` dengan `jumlah += 2`, lalu tekan **Run**. Periksa hasil di **Output** atau pesan kesalahan di **Problems**. **Kode awal** mengembalikan contoh yang dibuka.
4. Buka **Kode terminal** untuk program lengkap atau **Kuis** untuk menguji pemahaman. Membuka pembahasan tidak mengubah progres. Jawaban kuis yang benar menambah progres di browser ini jika penyimpanan lokal diizinkan.

Materi dan kuis bisa digunakan tanpa internet. Editor memerlukan koneksi untuk memuat DartPad. Perubahan di editor tidak mengubah contoh asli; salin pekerjaan sebelum berpindah materi, mengganti contoh, atau memuat ulang halaman.

Tab **Kode terminal** berisi program lengkap. Jika versi web berbeda, pilih **Muat versi terminal ke editor** untuk membandingkannya. Karena browser tidak menyediakan `dart:io`, contoh yang membaca terminal menggunakan daftar `masukan` di awal kode editor. Ubah isinya untuk menguji masukan lain. Praktik khusus SDK seperti isolate dan berkas lokal ditandai di dalam materi.

## Praktik lewat terminal

Pasang [Dart SDK versi 3.x](https://dart.dev/get-dart). Buka terminal di direktori utama repositori, lalu jalankan:

```sh
dart --version
dart run contoh/01_variabel.dart
```

```text
Sampo: 3 buah
Subtotal: Rp15000
Rata-rata per buah: Rp5000.0
Dapat bonus: true
```

Coba ubah `jumlah` dari `2` ke `1` dan jalankan lagi. Apakah bonus masih diperoleh? Ingat, program menambah satu barang sebelum menghitung subtotal.

Tidak perlu Flutter atau paket tambahan. Tanpa instalasi, salin **satu** contoh ke [DartPad](https://dartpad.dev/) dan tekan **Run**. Contoh 02, 03, 05, 06, 12, dan 13 memerlukan terminal lokal karena menggunakan `dart:io`.

## Jalur belajar

Pilih titik awal sesuai kemampuan. Baca penjelasan, prediksi keluaran, jalankan contoh, lalu ubah satu hal sesuai latihan. Sebelum naik tingkat, coba selesaikan target tanpa menyalin solusi.

| Tingkat | Mulai | Target sebelum lanjut |
| --- | --- | --- |
| Pemula | [01–13](https://laluarifta.github.io/Materi-Dart/#1) | Membuat struk satu produk dan menguji pembayaran kurang, pas, serta berlebih. |
| Menengah | [14–23](https://laluarifta.github.io/Materi-Dart/#14) | Memodelkan katalog, memeriksa JSON, dan mengolah koleksi dengan fungsi bertipe. |
| Lanjutan | [24–36](https://laluarifta.github.io/Materi-Dart/#24) | Menyusun kontrak objek, menangani operasi asinkron, serta memilih stream atau isolate. |
| Mahir | [37–46](https://laluarifta.github.io/Materi-Dart/#37) | Menilai biaya algoritma, menguji paket, mengolah respons API, dan menjaga konsistensi stok. |

| Modul | Contoh yang dapat dijalankan | Target |
| --- | --- | --- |
| [1. Dari masukan ke keputusan](materi/01_dasar.md) | [01 Variabel](contoh/01_variabel.dart) · [02 Input dan null safety](contoh/02_input.dart) · [03 Aritmatika](contoh/03_aritmatika.dart) · [04 Logika](contoh/04_logika.dart) · [05 Grade](contoh/05_grade.dart) · [06 Switch](contoh/06_switch.dart) | Memilih tipe data, menolak input keliru, dan menentukan cabang. |
| [2. Mengolah banyak data](materi/02_pengolahan_data.md) | [07 Perulangan](contoh/07_perulangan.dart) · [08 List](contoh/08_list.dart) · [09 Set dan Map](contoh/09_set_map.dart) · [10 Fungsi](contoh/10_fungsi.dart) · [11 Late](contoh/11_late.dart) | Menghitung frekuensi, menjumlahkan subtotal, dan menelusuri urutan eksekusi. |
| [3. Praktikum UKM PC](materi/03_praktikum.md) | [12 Pertemuan kedua](contoh/12_daftar_barang.dart) · [13 UTS kasir](contoh/13_uts_kasir.dart) | Membuat daftar barang dan menguji struk, termasuk saat uang kurang. |
| [4. Model dan data](materi/04_lanjutan.md) | [14 Kelas](contoh/14_kelas.dart) · [15 Record](contoh/15_record.dart) · [16 JSON dan exception](contoh/16_json.dart) · [17 Asinkron](contoh/17_asinkron.dart) | Memodelkan produk, memeriksa data, dan menunggu hasil pengecekan stok. |
| [5. Fungsi dan koleksi](materi/05_fungsi_koleksi.md) | 18–23: teks, closure, iterable, spread, generics, extension | Membuat fungsi yang dapat dipakai ulang dan memilih kapan data dihitung. |
| [6. Desain objek](materi/06_objek.md) | 24–30: konstruktor, enkapsulasi, pewarisan, interface, mixin, enum, sealed class | Melindungi aturan objek dan menangani seluruh variasi hasil. |
| [7. Pemrograman asinkron](materi/07_asinkron.md) | 31–36: exception, Future, timeout, generator, Stream, isolate | Mengelola operasi bersamaan, kegagalan, dan penghentian aliran data. |
| [8. Algoritma dan rekayasa](materi/08_rekayasa.md) | 37–42: [indeks](contoh/37_indeks.dart), [pencarian biner](contoh/38_pencarian_biner.dart), [graf](contoh/39_penelusuran.dart), [paket](contoh/40_modul.dart), [uji](contoh/41_pengujian.dart), [pengukuran](contoh/42_profil.dart) | Membuktikan kebenaran dan membandingkan biaya solusi. |
| [9. Integrasi dan proyek](materi/09_proyek.md) | 43–46: [penyimpanan](contoh/43_penyimpanan.dart), [HTTP](contoh/44_respons_api.dart), [urutan respons](contoh/45_pencarian_async.dart), [kasir](contoh/46_kasir.dart) | Menangani data luar, respons terlambat, dan transaksi gagal tanpa merusak stok. |

## Cara memeriksa latihan

Untuk mencoba program interaktif, jalankan `dart run contoh/05_grade.dart`. Ketik `85` lalu Enter untuk mendapat `Grade: A`. Jalankan lagi dengan `90` untuk melihat batas `A+`.

Setelah mengubah kode, gunakan `dart analyze contoh` untuk menemukan masalah tipe atau sintaks. Analisis tidak memeriksa kebenaran rumus; cocokkan hasil dengan [kasus uji kasir](materi/03_praktikum.md#kasus-uji-sebelum-mengumpulkan). Jika perintah `dart` tidak dikenali, tambahkan direktori `bin` SDK ke `PATH` dan buka terminal baru.

Rujukan resmi: [Bahasa Dart](https://dart.dev/language) · [Pustaka inti](https://dart.dev/libraries) · [Perintah Dart](https://dart.dev/tools/dart-tool).

## Memperbarui website

Gunakan Node.js 22.12+ dan Dart SDK stabil terbaru. Edit modul di `materi/`, contoh di `contoh/`, serta pengantar dan kuis di `web/lessons.js`. Nomor topik menentukan tautan dan progres; pertahankan urutannya. Untuk contoh baru yang berjalan langsung di DartPad, gunakan `[]` sebagai daftar argumen agar editor memakai sumber dari `contoh/`. Jalankan dari direktori utama:

```sh
npm ci
dart analyze contoh web test
dart run test/demo_test.dart
dart run test/kasir_test.dart
npm run build
```

Hasilnya `docs/index.html`. Sertakan berkas tersebut saat memperbarui `main`. GitHub Pages menerbitkan website dari direktori `/docs` di cabang itu.
