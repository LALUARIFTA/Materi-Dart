# 4. Dari data sederhana ke program Dart 3

[Praktikum](03_praktikum.md) · [Daftar materi](../README.md) · [Berikutnya: fungsi dan koleksi](05_fungsi_koleksi.md)

**Tujuan:** kemas data produk, kembalikan beberapa hasil sekaligus, baca data dari luar secara aman, dan tunggu hasil operasi asinkron. Semua contoh di bab ini berjalan tanpa server.

## 14 · Kelas, objek, dan penyaringan

### Bedakan cetakan, benda, dan tindakan

Bayangkan formulir produk yang memiliki dua kolom: nama dan harga. Bentuk formulirnya sama untuk semua barang, tetapi isi tiap lembar berbeda. **Kelas** mendefinisikan bentuk tersebut. **Objek** adalah satu contoh nyata yang sudah berisi data.

Di Dart, `Barang('Teh', 3000)` memanggil **konstruktor**, yaitu bagian kelas yang menyiapkan objek baru. Jika objek itu disimpan sebagai `teh`, kita dapat membaca `teh.nama` untuk mendapatkan teks `Teh`. Tanda titik berarti kita meminta sesuatu dari objek di sebelah kirinya.

Bandingkan `teh.harga` dengan `teh.subtotal(2)`. Yang pertama membaca data. Yang kedua menjalankan fungsi milik objek, biasa disebut **method**, dengan jumlah dua. Keduanya memakai objek yang sama, tetapi menjawab pertanyaan berbeda: berapa harga satu buah dan berapa biaya dua buah?

### Dari dua variabel menjadi objek

Dua daftar terpisah untuk nama dan harga mudah tertukar saat salah satunya diurutkan. Dengan objek, setiap nama bergerak bersama harganya. Properti `nama` dan `harga` menyimpan **keadaan**. Method `subtotal` menjelaskan **perilaku** yang menggunakan keadaan itu.

```dart
class Barang {
  final String nama;
  final int harga;
  const Barang(this.nama, this.harga);
  int subtotal(int jumlah) => harga * jumlah;
}

void main() {
  const teh = Barang('Teh', 3000);
  const roti = Barang('Roti', 4000);
  print(teh.subtotal(2) + roti.subtotal(1));
}
```

Kedua objek menggunakan definisi method yang sama, tetapi `harga` diambil dari objek sebelum tanda titik. Hasilnya `6000 + 4000 = 10000`. Bandingkan dengan versi editor yang memilih produk berdasarkan batas harga.

[Buka katalog](../contoh/14_kelas.dart). Di bab sebelumnya nama dan harga disimpan terpisah. Kelas `Barang` menyatukan keduanya dengan perilaku `subtotal(jumlah)`.

- `Barang` adalah definisi tipe. `Barang('Teh', 3000)` membuat satu objek lewat konstruktor. `this.harga` mengisi properti milik objek tersebut.
- Properti `final` tidak bisa diberi nilai baru setelah inisialisasi. Konstruktor `const` memungkinkan katalog konstan ketika semua argumennya konstan.
- `where` menerima fungsi yang menghasilkan `bool`. Ia menyediakan `Iterable` yang disaring saat ditelusuri, tanpa menghapus barang dari katalog asli.

**Coba:** tekan **Run** pada editor dengan `saring(4000)`. Batas Rp4000 hanya meloloskan teh, sehingga keluar `Teh x 2 = Rp6000`. Naikkan batas ke Rp5000. Sekarang sampo ikut tampil dengan subtotal Rp10000. Ganti `<=` dengan `<` untuk melihat apakah produk yang harganya tepat di batas masih dipilih.

### Cek pemahaman

Dalam editor, coba `saring(3000)` lalu `saring(2999)`. Mengapa selisih satu rupiah mengubah jumlah baris yang tampil?

<details>
<summary>Buka jawaban dan alasannya</summary>

Pada batas 3000, teh masih ikut karena syarat memakai `<=`. Hasilnya `Teh x 2 = Rp6000`. Pada batas 2999 tidak ada produk yang memenuhi syarat. Penyaringan memakai **harga satuan**, bukan harga dua buah.

</details>

## 15 · Record dan pembongkaran pola

### Bagaimana satu fungsi mengirim dua hasil?

Kasir ingin menyerahkan catatan kecil kepada pemilik toko: total penjualan dan jumlah barang. Kita bisa mengirim daftar `[13000, 3]`, tetapi pembaca harus mengingat arti posisi pertama dan kedua. **Record** dapat memberi nama pada setiap bagian, misalnya `(total: 13000, jumlah: 3)`.

Coba baca `final data = (total: a + b + c, jumlah: 3);`. Di sebelah kiri titik dua adalah nama bidang. Di kanannya adalah perhitungan atau nilai yang disimpan. Kita bisa membaca `data.total` dan `data.jumlah` satu per satu.

Baris `final (:total, :jumlah) = data;` melakukan hal yang sama sekaligus. Proses mengambil bagian nilai menurut bentuk tertentu disebut **pencocokan pola**. Tanda `:` di depan nama menunjukkan kita mengambil bidang bernama itu dan membuat variabel dengan nama yang sama. Record aslinya tidak berubah.

### Membaca contoh

[Buka ringkasan belanja](../contoh/15_record.dart). Pada versi terminal, fungsi `ringkas` perlu mengembalikan total dan jumlah. `({int total, int jumlah})` menyatakan tipe **record** dengan dua bidang bernama. `return (total: total, jumlah: harga.length);` mengemas hasil; `final (:total, :jumlah)` membongkarnya menjadi dua variabel lokal.

Pilih record untuk beberapa hasil yang dibawa bersama. Pilih kelas ketika data membutuhkan identitas tipe dan perilaku khusus seperti `Barang.subtotal()`.

**Coba:** `[5000, 3000, 5000]` menghasilkan total Rp13000 dan rata-rata `4333.33`. `toStringAsFixed(2)` mengatur tampilan, bukan mengubah total. Pada versi terminal, ganti daftar menjadi `[]`: jumlah dan total tetap dicetak sebagai 0, tetapi rata-rata tidak dihitung karena tidak ada pembagi yang sah.

### Cek pemahaman

Ubah contoh editor menjadi `ringkasan(2000, 2000, 5000);`. Berapa total dan rata-ratanya? Apakah dua harga yang sama hanya dihitung satu kali?

<details>
<summary>Buka jawaban dan alasannya</summary>

Ketiganya tetap dihitung. Record menyimpan `total: 9000` dan `jumlah: 3`, sehingga rata-rata tampil sebagai `3000.00`. Dua angka desimal berasal dari `toStringAsFixed(2)`, bukan dari pembelian barang tambahan.

</details>

## 16 · JSON, pola Map, dan penanganan kesalahan

### Teks yang bisa dibaca belum tentu data yang bisa dipakai

Bayangkan pemasok mengirim pesan `{"nama":"Teh","harga":3000}`. Bagi penerima, pesan itu awalnya hanya deretan karakter. Program perlu memahami susunannya sebelum bisa menghitung harga dua teh.

1. **Baca bentuknya.** `jsonDecode` memeriksa apakah susunan tanda kutip, koma, dan kurung benar. Jika kurung penutup hilang, pembacaan berhenti dengan `FormatException`.
2. **Periksa isinya.** Apakah ada kunci `nama` dan `harga`? Apakah nama bertipe teks dan harga bertipe bilangan bulat? Contohnya, `{"nama":"Teh"}` dapat dibaca sebagai JSON, tetapi belum bisa dipakai untuk menghitung tagihan.
3. **Periksa aturan toko.** `when harga > 0` memastikan harga masuk akal untuk toko ini. Tipe yang benar saja belum cukup.

`try` menandai bagian yang mungkin gagal. `on FormatException` menjelaskan kegagalan mana yang sudah kita antisipasi dan bagaimana mengatasinya.

### Membaca contoh

JSON adalah format teks untuk pertukaran data. Objek JSON memakai `{}` dan nama bidang dalam tanda kutip ganda. Array memakai `[]`. Nilai `3000` berbeda dari `"3000"`. Di Dart, `import 'dart:convert';` menyediakan `jsonDecode` untuk membaca teks serta `jsonEncode` untuk arah sebaliknya. Hasil decode dapat berupa peta, daftar, angka, teks, boolean, atau `null`. Periksa bentuknya sebelum mengakses bidang.

Untuk mengulangi semua kasus sekaligus, buka **Kode terminal**. Di editor ringkas, ganti argumen `bacaProduk` dengan satu teks JSON per percobaan, misalnya `bacaProduk('{"nama":"Teh","harga":0}');`.

[Buka pembaca produk](../contoh/16_json.dart). `jsonDecode()` mengubah teks JSON menjadi nilai Dart. Teks yang sah belum tentu memuat produk. Menyimpan hasil sebagai `Object?` membuat kita perlu memeriksa bentuk dan tipe sebelum memakainya.

| Teks masuk | Tahap yang menentukan hasil | Keluaran |
| --- | --- | --- |
| `{"nama":"Teh","harga":3000}` | Pola menemukan `String` dan `int`; `when harga > 0` benar | `Teh: Rp3000` |
| `{"harga":0}` | JSON sah, tetapi tidak cocok dengan syarat produk | `Data produk tidak sesuai.` |
| `{` | Pengurai melempar `FormatException` | `Sintaks JSON tidak valid.` |

`try` berada di dalam perulangan agar satu teks rusak tidak membatalkan pemrosesan data berikutnya. `on FormatException` menangani jenis kesalahan yang diharapkan, bukan menyembunyikan semua kesalahan program.

**Coba:** tambahkan `{"nama":"Teh","harga":"3000"}`. Harga bertanda kutip adalah `String`, bukan `int`. Uji pula `{"nama":"Teh","harga":0}` agar pola cocok tetapi syarat `when` gagal. Keduanya masuk cabang data tidak sesuai.

### Cek pemahaman

Ganti baris pemanggilan di editor menjadi `bacaProduk('[{"nama":"Teh","harga":3000}]');`. Mengapa data ini tidak menghasilkan harga teh?

<details>
<summary>Buka jawaban dan alasannya</summary>

Tanda `[]` membungkus produk dalam **daftar**. JSON-nya sah, tetapi pola program meminta satu objek langsung. Keluaran yang tepat adalah `Data produk tidak sesuai.`, bukan pesan bahwa sintaks rusak. Untuk banyak produk, periksa daftar lalu periksa setiap elemen.

</details>

## 17 · Future, async, dan await

### Menunggu stok seperti menunggu nomor antrean

Saat kamu memesan minuman, kasir memberi nomor antrean. Nomor itu bukan minumannya, tetapi menandakan ada pesanan yang nanti selesai. Demikian pula `Future<int>` bukan angka stok yang sudah bisa dijumlahkan. Ia mewakili pekerjaan yang kelak memberi sebuah `int` atau berakhir dengan kesalahan.

Pada versi terminal, ikuti tiga baris penting ini:

| Potongan | Apa yang tersedia sekarang? |
| --- | --- |
| `final permintaan = ambilStok();` | Sebuah Future. Permintaan sudah dimulai. |
| `print('Menyiapkan tampilan');` | Pekerjaan lain yang tidak membutuhkan angka stok bisa dikerjakan. |
| `final stok = await permintaan;` | Jika berhasil, `stok` sekarang berisi angka yang bisa dipakai. |

`async` menandai fungsi yang bisa menunggu dengan `await`. Jeda itu berlaku pada kelanjutan fungsi tersebut. Ia tidak berarti komputer berhenti mengerjakan semua hal lain.

### Membaca contoh

[Buka simulasi stok](../contoh/17_asinkron.dart). `Future<int>` mewakili satu hasil bertipe `int` yang akan tersedia kemudian, atau sebuah kesalahan. `async` memungkinkan fungsi memakai `await`. `Future.delayed` di sini hanya menyimulasikan waktu tunggu. Di editor, `cekStok(12)` menyatukan permintaan dan tampilan dalam satu fungsi.

```text
Meminta stok
Menyiapkan tampilan
Stok tersedia: 12
```

`ambilStok()` memulai permintaan. Selama hasil belum dibutuhkan, program bisa menyiapkan tampilan. `await permintaan` menunda kelanjutan fungsi `main` sampai hasil tersedia tanpa memblokir seluruh proses. Bila sebuah `Future` bisa gagal, letakkan `await` di dalam `try` dan tangani jenis kesalahan yang relevan.

**Coba:** pindahkan `print('Menyiapkan tampilan');` ke bawah baris yang mencetak stok. Keluaran stok sekarang mendahului penyiapan tampilan. Yang menentukan urutan adalah letak `await` dan `print`, bukan tebakan lamanya jeda.

### Proyek antara: cek stok sebelum membayar

Gabungkan katalog bab ini dengan [kasir UTS](03_praktikum.md). Tulis fungsi asinkron yang menerima nama produk dan mengembalikan `Future<int?>` dari data lokal. Bedakan `null` (produk tidak dikenal) dari `0` (produk dikenal tetapi habis). Periksa jumlah positif dan ketersediaan stok **sebelum** mencetak tagihan.

| Katalog awal | Permintaan | Hasil yang diharapkan |
| --- | --- | --- |
| Sampo Rp5000, stok 2 | 2 sampo, tunai Rp12000 | Total Rp11000, kembalian Rp1000 |
| Sampo stok 2 | 3 sampo | Stok tidak cukup, tanpa tagihan |
| Teh stok 0 | 1 teh | Stok habis |
| Roti tidak terdaftar | 1 roti | Produk tidak dikenal |

Uji tiap baris dari keadaan awal yang sama. Sebagai pengembangan, kurangi stok hanya jika pembayaran berhasil dan uji dua transaksi berturut-turut.

### Cek pemahaman

Di editor, ganti `cekStok(12)` menjadi `cekStok(0)`. Apakah nol membuat permintaan dianggap gagal?

<details>
<summary>Buka jawaban dan alasannya</summary>

Tidak. `0` tetap hasil `int` yang sah. Setelah dua pesan pertama, hasilnya `Stok tersedia: 0`. Bedakan barang habis dari permintaan gagal: pada kasus pertama ada jawaban yang jelas, pada kasus kedua kita belum mengetahui jumlah barang.

</details>
