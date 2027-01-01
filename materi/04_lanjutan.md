# 4. Dari data sederhana ke program Dart 3

[Praktikum](03_praktikum.md) · [Daftar materi](../README.md)

**Tujuan:** kemas data produk, kembalikan beberapa hasil sekaligus, baca data dari luar secara aman, dan tunggu hasil operasi asinkron. Semua contoh di bab ini berjalan tanpa server.

## 14 · Kelas, objek, dan penyaringan

[Buka katalog](../contoh/14_kelas.dart). Di bab sebelumnya nama dan harga disimpan terpisah. Kelas `Barang` menyatukan keduanya dengan perilaku `subtotal(jumlah)`.

- `Barang` adalah definisi tipe. `Barang('Teh', 3000)` membuat satu objek lewat konstruktor. `this.harga` mengisi properti milik objek tersebut.
- Properti `final` tidak bisa diberi nilai baru setelah inisialisasi. Konstruktor `const` memungkinkan katalog konstan ketika semua argumennya konstan.
- `where` menerima fungsi yang menghasilkan `bool`. Ia menyediakan `Iterable` yang disaring saat ditelusuri, tanpa menghapus barang dari katalog asli.

**Coba:** jalankan `dart run contoh/14_kelas.dart`. Batas Rp4000 hanya meloloskan teh, sehingga keluar `Teh x 2 = Rp6000`. Naikkan batas ke Rp5000. Sekarang sampo ikut tampil dengan subtotal Rp10000. Ganti `<=` dengan `<` untuk melihat pengaruh batas inklusif.

## 15 · Record dan pembongkaran pola

[Buka ringkasan belanja](../contoh/15_record.dart). Fungsi `ringkas` perlu mengembalikan total dan jumlah. `({int total, int jumlah})` menyatakan tipe **record** dengan dua bidang bernama. `return (total: total, jumlah: harga.length);` mengemas hasil; `final (:total, :jumlah)` membongkarnya menjadi dua variabel lokal.

Pilih record untuk beberapa hasil yang dibawa bersama. Pilih kelas ketika data membutuhkan identitas tipe dan perilaku khusus seperti `Barang.subtotal()`.

**Coba:** `[5000, 3000, 5000]` menghasilkan total Rp13000 dan rata-rata `4333.33`. `toStringAsFixed(2)` mengatur tampilan, bukan mengubah total. Ganti daftar menjadi `[]`: jumlah dan total tetap dicetak sebagai 0, tetapi rata-rata tidak dihitung karena tidak ada pembagi yang sah.

## 16 · JSON, pola Map, dan penanganan kesalahan

[Buka pembaca produk](../contoh/16_json.dart). `jsonDecode()` mengubah teks JSON menjadi nilai Dart. Teks yang sah belum tentu memuat produk. Menyimpan hasil sebagai `Object?` membuat kita perlu memeriksa bentuk dan tipe sebelum memakainya.

| Teks masuk | Tahap yang menentukan hasil | Keluaran |
| --- | --- | --- |
| `{"nama":"Teh","harga":3000}` | Pola menemukan `String` dan `int`; `when harga > 0` benar | `Teh: Rp3000` |
| `{"harga":0}` | JSON sah, tetapi tidak cocok dengan syarat produk | `Data produk tidak sesuai.` |
| `{` | Pengurai melempar `FormatException` | `Sintaks JSON tidak valid.` |

`try` berada di dalam perulangan agar satu teks rusak tidak membatalkan pemrosesan data berikutnya. `on FormatException` menangani jenis kesalahan yang diharapkan, bukan menyembunyikan semua kesalahan program.

**Coba:** tambahkan `{"nama":"Teh","harga":"3000"}`. Harga bertanda kutip adalah `String`, bukan `int`. Uji pula `{"nama":"Teh","harga":0}` agar pola cocok tetapi syarat `when` gagal. Keduanya masuk cabang data tidak sesuai.

## 17 · Future, async, dan await

[Buka simulasi stok](../contoh/17_asinkron.dart). `Future<int>` mewakili satu hasil bertipe `int` yang akan tersedia kemudian, atau sebuah kesalahan. `async` memungkinkan fungsi memakai `await`. `Future.delayed` di sini hanya menyimulasikan waktu tunggu.

```text
Meminta stok
Menyiapkan tampilan
Stok tersedia: 12
```

`ambilStok()` memulai permintaan. Selama hasil belum dibutuhkan, program bisa menyiapkan tampilan. `await permintaan` menunda kelanjutan fungsi `main` sampai hasil tersedia tanpa memblokir seluruh proses. Bila sebuah `Future` bisa gagal, letakkan `await` di dalam `try` dan tangani jenis kesalahan yang relevan.

**Coba:** pindahkan `print('Menyiapkan tampilan');` ke bawah baris yang mencetak stok. Keluaran stok sekarang mendahului penyiapan tampilan. Yang menentukan urutan adalah letak `await` dan `print`, bukan tebakan lamanya jeda.

## Proyek akhir: cek stok sebelum membayar

Gabungkan katalog bab ini dengan [kasir UTS](03_praktikum.md). Tulis fungsi asinkron yang menerima nama produk dan mengembalikan `Future<int?>` dari data lokal. Bedakan `null` (produk tidak dikenal) dari `0` (produk dikenal tetapi habis). Periksa jumlah positif dan ketersediaan stok **sebelum** mencetak tagihan.

| Katalog awal | Permintaan | Hasil yang diharapkan |
| --- | --- | --- |
| Sampo Rp5000, stok 2 | 2 sampo, tunai Rp12000 | Total Rp11000, kembalian Rp1000 |
| Sampo stok 2 | 3 sampo | Stok tidak cukup, tanpa tagihan |
| Teh stok 0 | 1 teh | Stok habis |
| Roti tidak terdaftar | 1 roti | Produk tidak dikenal |

Uji tiap baris dari keadaan awal yang sama. Sebagai pengembangan, kurangi stok hanya jika pembayaran berhasil dan uji dua transaksi berturut-turut.
