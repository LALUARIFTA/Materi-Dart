# Materi Dart — Algoritma dan Pemrograman

Materi ALPRO UKM PC, dikembangkan dari latihan kelas A 2022 dan UTS kelas A–B. Mulai dari menghitung harga satu barang sampai membuat struk belanja, lalu lanjutkan ke katalog, JSON, dan stok asinkron. Setiap contoh adalah program Dart mandiri dengan `main()` sendiri.

## Belajar di browser

[Buka DartLab](https://laluarifta.github.io/Materi-Dart/) untuk langsung mencoba demo dan kuis. Untuk belajar tanpa internet, unduh [berkas HTML](docs/index.html) melalui **Download raw file** di GitHub, lalu buka `index.html` di browser.

1. Pilih materi dari daftar. Di ponsel, buka menu di kiri atas.
2. Ubah nilai pada **Demo interaktif**, perhatikan argumen di kode, lalu tekan **Jalankan**. Tombol panah melingkar mengembalikan nilai awal.
3. Pilih **Edit kode** untuk membuka [DartPad](https://dartpad.dev/) di halaman yang sama. Ubah program, misalnya ganti `jumlah++` dengan `jumlah += 2`, lalu tekan **Run**. Periksa keluaran di konsol atau pesan kesalahan di **Problems**. **Kode awal** mengembalikan contoh yang dibuka.
4. Buka **Materi** untuk penjelasan, **Kode terminal** untuk program lengkap, atau **Kuis** untuk menguji pemahaman. Jawaban benar menambah progres di browser ini jika penyimpanan lokal diizinkan.

Demo cepat dan kuis bisa digunakan tanpa internet. Editor memerlukan koneksi untuk memuat DartPad. Perubahan di editor tidak mengubah contoh asli; salin pekerjaan sebelum berpindah materi, mengganti contoh atau nilai demo, atau memuat ulang halaman.

Di tab **Kode terminal**, pilih **Edit dan jalankan di browser**. Karena browser tidak menyediakan `dart:io`, contoh yang membaca terminal menggunakan daftar `masukan` di awal kode editor. Ubah isinya untuk menguji masukan lain. Kode yang ditampilkan di tab tetap versi asli untuk Dart SDK.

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

Baca modul dari kiri ke kanan: buka penjelasan, prediksi keluaran, jalankan contoh, lalu ubah satu hal sesuai latihan. Setiap modul menyertakan hasil pembanding.

| Modul | Contoh yang dapat dijalankan | Target |
| --- | --- | --- |
| [1. Dari masukan ke keputusan](materi/01_dasar.md) | [01 Variabel](contoh/01_variabel.dart) · [02 Input dan null safety](contoh/02_input.dart) · [03 Aritmatika](contoh/03_aritmatika.dart) · [04 Logika](contoh/04_logika.dart) · [05 Grade](contoh/05_grade.dart) · [06 Switch](contoh/06_switch.dart) | Memilih tipe data, menolak input keliru, dan menentukan cabang. |
| [2. Mengolah banyak data](materi/02_pengolahan_data.md) | [07 Perulangan](contoh/07_perulangan.dart) · [08 List](contoh/08_list.dart) · [09 Set dan Map](contoh/09_set_map.dart) · [10 Fungsi](contoh/10_fungsi.dart) · [11 Late](contoh/11_late.dart) | Menghitung frekuensi, menjumlahkan subtotal, dan menelusuri urutan eksekusi. |
| [3. Praktikum UKM PC](materi/03_praktikum.md) | [12 Pertemuan kedua](contoh/12_daftar_barang.dart) · [13 UTS kasir](contoh/13_uts_kasir.dart) | Membuat daftar barang dan menguji struk, termasuk saat uang kurang. |
| [4. Dart lanjutan](materi/04_lanjutan.md) | [14 Kelas](contoh/14_kelas.dart) · [15 Record](contoh/15_record.dart) · [16 JSON dan exception](contoh/16_json.dart) · [17 Asinkron](contoh/17_asinkron.dart) | Memodelkan produk, memeriksa data, dan menunggu hasil pengecekan stok. |

## Cara memeriksa latihan

Untuk mencoba program interaktif, jalankan `dart run contoh/05_grade.dart`. Ketik `85` lalu Enter untuk mendapat `Grade: A`. Jalankan lagi dengan `90` untuk melihat batas `A+`.

Setelah mengubah kode, gunakan `dart analyze contoh` untuk menemukan masalah tipe atau sintaks. Analisis tidak memeriksa kebenaran rumus; cocokkan hasil dengan [kasus uji kasir](materi/03_praktikum.md#kasus-uji-sebelum-mengumpulkan). Jika perintah `dart` tidak dikenali, tambahkan direktori `bin` SDK ke `PATH` dan buka terminal baru.

Rujukan resmi: [Bahasa Dart](https://dart.dev/language) · [Pustaka inti](https://dart.dev/libraries) · [Perintah Dart](https://dart.dev/tools/dart-tool).

## Memperbarui website

Gunakan Node.js 22.12+ dan Dart SDK 3.7+. Edit modul di `materi/`, contoh di `contoh/`, atau demo dan kuis di `web/`. Pertahankan nomor topik yang sama. Jalankan dari direktori utama:

```sh
npm ci
dart analyze contoh web test
dart run test/demo_test.dart
npm run build
```

Hasilnya `docs/index.html`. Sertakan berkas tersebut saat memperbarui `main`. GitHub Pages menerbitkan website dari direktori `/docs` di cabang itu.
