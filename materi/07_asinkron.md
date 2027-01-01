# 7. Kesalahan, operasi asinkron, dan aliran data

[Desain objek](06_objek.md) · [Daftar materi](../README.md) · [Berikutnya: rekayasa](08_rekayasa.md)

**Tujuan:** bedakan kegagalan bisnis dari kesalahan program, tentukan pekerjaan yang boleh berjalan bersamaan, dan hentikan aliran data ketika tidak diperlukan.

## 31 · Exception khusus dan rethrow

[Buka pemroses pesanan](../contoh/31_domain_exception.dart). Untuk simulasi ini, daftar harga hanya memuat produk yang tersedia. Pelanggan membawa Rp3000. Teh dapat dibeli, sampo kurang Rp2000, sedangkan roti tidak tersedia. Setiap hasil memerlukan tindakan yang berbeda. Menyimpan informasi dalam `StokHabis` dan `PembayaranKurang` memungkinkan pemanggil membaca nama atau nominal tanpa mengurai teks pesan.

1. `throw` menghentikan jalur normal. Dart mencari penangan yang sesuai dengan tipe objek yang dilempar.
2. `on KesalahanGudang` di fungsi `pesan` mencatat penolakan. `rethrow` meneruskan kesalahan dengan jejak pemanggilan asli. Bila perlu melihat jejaknya, gunakan `catch (e, stack)`.
3. `finally` bekerja saat meninggalkan blok, baik lewat `return` maupun kesalahan. Karena itu `Pemeriksaan Teh selesai` tercetak sebelum `Dibayar: Teh`. Dalam aplikasi nyata bagian ini cocok untuk melepas sumber daya.
4. Di `main`, dua penangan berbeda memberi pesan kepada pelanggan. Letaknya di dalam perulangan agar kegagalan sampo tidak menggagalkan pemeriksaan roti.

Jangan menangkap semua kesalahan dan menganggapnya stok habis. Kesalahan indeks atau logika harus terlihat agar diperbaiki. Jika kegagalan adalah hasil bisnis rutin, bandingkan pendekatan ini dengan hasil `sealed` pada materi 30.

**Coba:** ubah tunai menjadi 5000. Teh dan sampo berhasil, roti masih ditolak. Catatan pemeriksaan tetap muncul tiga kali.

## 32 · Future.wait dan pekerjaan independen

[Buka pengambil harga](../contoh/32_future_wait.dart). Tiga pemasok membutuhkan waktu simulasi 60, 40, dan 30 milidetik. `await hargaSampo()` sebelum memanggil `hargaTeh()` berarti permintaan kedua baru dimulai setelah yang pertama selesai. Pada `Future.wait([hargaSampo(), hargaTeh(), hargaRoti()])`, ketiga fungsi dipanggil untuk membentuk daftar terlebih dahulu, baru hasil gabungannya ditunggu.

| Cara | Waktu tunggu ideal | Harga yang dijumlahkan |
| --- | --- | --- |
| Berurutan | 60 + 40 + 30 = 130 ms | 5000 + 3000 + 2000 |
| Bersamaan | Maksimum 60 ms | 5000 + 3000 + 2000 |

Durasi nyata dipengaruhi penjadwalan dan beban perangkat. Jangan menguji kesetaraan waktu persis. Pesan kedatangan bisa berbeda urutan, tetapi daftar hasil mengikuti **urutan Future yang diberikan**: `[5000, 3000, 2000]`. Kedua total harus Rp10000. Pekerjaan menunggu dapat bertumpang tindih tanpa menjalankan kode CPU di beberapa inti.

Secara bawaan, jika ada kegagalan, `Future.wait` menunggu semua selesai lalu melaporkan kesalahan pertama. `eagerError: true` membuat kesalahan dilaporkan lebih awal, bukan membatalkan operasi lainnya. Jangan menjalankan semua hal bersama jika langkah kedua bergantung pada hasil pertama, misalnya mengambil detail berdasarkan ID pesanan yang baru dibuat.

**Coba:** ubah urutan menjadi `[hargaRoti(), hargaTeh(), hargaSampo()]`. Daftar berubah menjadi `[2000, 3000, 5000]`, tetapi total tetap sama.

## 33 · Timeout bukan pembatalan

[Buka pelacakan kurir](../contoh/33_timeout.dart). Sebuah permintaan menghasilkan satu `Future<String>`. `timeout` membuat Future lain yang bisa selesai lebih dahulu jika sumber melewati batas. Program menunggu Future pembungkus dalam blok `try` supaya kesalahan asinkron tertangkap di tempat yang tepat.

- **Instan** butuh 80 ms. Dengan batas 150 ms, program menampilkan `Instan: paket diantar`.
- **Reguler** butuh 250 ms. Pembungkus menghasilkan `TimeoutException` dan program meminta pengguna mencoba lagi. Permintaan awal masih bisa menyelesaikan pekerjaannya, tetapi hasilnya tidak mengubah pembungkus yang sudah selesai.
- **Kargo** tidak dikenal. `ArgumentError` memberi tahu bahwa masukannya perlu diperbaiki, bukan ditunggu lebih lama.

Pilih batas waktu sesuai kebutuhan. Jika sumber menyediakan operasi pembatalan, panggil secara eksplisit untuk menghentikan pekerjaan yang tidak lagi dibutuhkan. Jangan otomatis mengirim ulang transaksi setelah batas waktu: kasir bisa belum menerima jawaban padahal pembayaran pertama sudah tercatat.

**Latihan:** ubah batas menjadi 300 ms dan sesuaikan angka dalam pesan. Kedua kurir yang dikenal sekarang berhasil. `Kargo` tetap ditolak. Coba pula batas 10 ms: dua permintaan pertama melampaui batas dan program tetap mencapai `Pelacakan selesai.`

## 34 · Generator sinkron dan asinkron

[Buka pembuat resi](../contoh/34_generator_stream.dart). Apa bedanya menghasilkan sekumpulan nilai sekaligus dengan menyediakannya saat dibutuhkan? `sync*` mengembalikan `Iterable`. Setiap `yield` menghasilkan satu elemen dan menangguhkan pekerjaan sampai pemanggil meminta elemen berikutnya. `take(2)` pada sumber tiga resi hanya memerlukan dua perhitungan, bukan tiga perhitungan lalu satu pembuangan.

`async*` mengembalikan `Stream`. Produsen bisa `await` di antara nilai. Konsumen memakai `await for` untuk memproses posisi paket satu per satu hingga aliran ditutup. Ini berbeda dari `Future<List<String>>`, yang menghasilkan satu daftar lengkap pada satu waktu. Untuk meneruskan seluruh nilai dari generator lain gunakan `yield*`, bukan `yield` satu daftar sebagai elemen tunggal.

Perhatikan dua urutan di konsol. Setiap pesan `Menghitung resi` langsung diikuti `Diproses`. Setelah itu posisi tiba berurutan: Depot, Pusat sortir, Pasar, Toko. Pesan akhir muncul setelah penyedia posisi selesai.

**Latihan:** hapus `.take(2)` dan perbarui pesan tentang resi ketiga. Sekarang `ALPRO-3` ikut diproses. Lalu tambahkan `if (posisi == 'Pasar') break;` setelah pencetakan posisi. `Toko` tidak lagi tercetak. Sesuaikan pesan akhir agar tidak mengklaim paket tiba jika pemantauan dihentikan lebih dulu.

## 35 · Siklus hidup langganan Stream

[Buka papan harga](../contoh/35_langganan_stream.dart). `await for` cocok untuk satu rangkaian pekerjaan. Ketika perlu menyimpan kendali untuk menjeda, melanjutkan, atau membatalkan aliran, `listen` mengembalikan `StreamSubscription`. Pemanggilan `map` sebelumnya mengubah setiap nilai menjadi teks rupiah tanpa mengubah sumber.

Di sini sumber asinkron menghasilkan harga pertama setelah jeda. Pada `Rp4000`, pelanggan tidak membutuhkan pemberitahuan lagi. `cancel()` mengembalikan Future yang selesai setelah pembersihan. `Completer<void>` memberi `main` satu titik tunggu untuk dua kemungkinan: pembatalan oleh pelanggan atau akhir alami lewat `onDone`. Pada pembatalan, jangan mengandalkan `onDone` untuk menyelesaikan pekerjaan pelanggan.

```text
Rp3000
Rp4000
Sumber ditutup
Langganan berakhir
```

`finally` pada generator membantu melihat kapan sumber dibersihkan. Untuk sumber yang dapat gagal, tentukan juga kebijakan `onError` dan selesaikan penantian pada jalur gagal. Stream yang dibuat fungsi `async*` hanya untuk satu langganan per objek stream. Panggil fungsi generator lagi untuk memperoleh aliran baru, atau pilih stream broadcast bila satu sumber perlu dibagikan kepada banyak pendengar.

**Latihan:** ubah ambang pembatalan menjadi `Rp9000`. Keempat harga muncul, lalu `Sumber ditutup`, `Semua harga terkirim`, dan `Langganan berakhir`. Mengapa tidak ada `Rp9000`? Konsumen tidak menambah data yang tidak pernah dikirim sumber.

## 36 · Event loop dan isolate

[Buka penjumlahan bertahap](../contoh/36_kerja_cpu.dart). Kata `async` tidak otomatis memindahkan perulangan berat ke inti CPU lain. Satu isolate memproses kode Dart secara bergantian. Pekerjaan sinkron panjang bisa membuat aplikasi terlambat memproses interaksi. `await` pada pekerjaan yang benar-benar menunggu memberi kesempatan pekerjaan lain berjalan.

Di editor, 10000 berat dibagi menjadi potongan berukuran 3000. Potongan pertama dijumlahkan sebelum `await` pertama, sehingga `Diproses: 3000 dari 10000` mendahului `Menunggu sisa paket`. `Future.delayed(Duration.zero)` memberi kesempatan giliran lain di antrean peristiwa. Potongan terakhir hanya memuat 1000 data. Batas `min` mencegah akses melewati akhir daftar. Total harus **1009999 gram**, berapa pun ukuran potongannya. Pendekatan ini bertujuan menjaga respons aplikasi, bukan mempercepat perhitungan keseluruhan.

### Praktik khusus Dart VM

Untuk kerja CPU besar di terminal, simpan kode ini sebagai `hitung.dart` dan jalankan `dart run hitung.dart`. `dart:isolate` tidak tersedia untuk target web DartPad. Isolate baru memiliki ruang memori sendiri. Hindari menangkap lebih banyak objek daripada yang diperlukan dan pertimbangkan biaya memulai isolate serta pengiriman data.

```dart
import 'dart:isolate';

int hitung() {
  var total = 0;
  for (var i = 0; i < 10000; i++) {
    total += 100 + i % 3;
  }
  return total;
}

Future<void> main() async {
  final hasil = await Isolate.run(hitung);
  print('Total: $hasil gram');
}
```

**Latihan:** gunakan ukuran potongan 4000 di editor. Kemajuan menjadi 4000, 8000, dan 10000. Pastikan hasilnya sama dengan versi VM. Coba ukuran nol; `ArgumentError` mencegah perulangan yang tidak pernah maju.
