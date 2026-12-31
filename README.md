# Materi Dart — Algoritma dan Pemrograman

Kumpulan latihan terminal dan materi UTS UKM PC, kelas A 2022. Setiap berkas berisi program Dart tersendiri dengan fungsi `main()`, bukan satu aplikasi Flutter.

## Coba satu program

Pasang [Dart SDK](https://dart.dev/get-dart). Nama berkas latihan belum memiliki ekstensi `.dart`. Salin satu latihan ke berkas `.dart` baru agar materi asli tetap utuh. Contoh dari direktori repo, menggunakan Bash atau PowerShell:

```sh
dart --version
cp "PERCABANGAN IF ELSE" grade.dart
dart run grade.dart
```

Masukkan `85` saat diminta. Hasilnya `Grade: A`. Coba `90` untuk melihat batas nilai `A+`.

Beberapa latihan lain diawali judul seperti `# list dart`. Pada **salinan** yang akan dijalankan, ubah baris judul berawalan `#` menjadi komentar `//` agar dapat dibaca sebagai kode Dart. Gunakan terminal untuk contoh yang memakai `dart:io`.

## Urutan belajar

| Materi | Yang dicoba |
| --- | --- |
| [Aritmatika](ARITMATIKA) | Masukkan dua angka untuk melihat hasil operasi dan sisa bagi. Gunakan pembagi selain nol. |
| [Operator logika](OPERATOR%20LOGIKA) | Bandingkan hasil AND, OR, dan negasi. |
| [Percabangan](PERCABANGAN%20IF%20ELSE) | Ubah nilai angka menjadi grade dengan `if` dan `else if`. |
| [List](LIST) | Tambahkan nama dan periksa panjang daftar. |
| [Late](LATE) | Amati kapan fungsi pengisi nilai dipanggil. |
| [Pertemuan kedua](ALPRO%20MATERI%20PERTEMUAN%202%20OFFLINE) | Tambahkan dua barang lewat terminal, lalu tampilkan isi daftar dengan perulangan. |
| [UTS kelas A–B](UTS%20ALPRO%20A-B%20UKM%20PC) | Masukkan uang tunai, jumlah barang, dan harga untuk mencetak contoh struk. |

Contoh UTS menggunakan angka latihan, bukan perhitungan kasir lengkap. Dalam kode saat ini jumlah barang dicetak, tetapi kembalian dihitung dari uang tunai dikurangi satu harga masukan.
