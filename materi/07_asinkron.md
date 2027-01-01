# 7. Kesalahan, operasi asinkron, dan aliran data

[Desain objek](06_objek.md) · [Daftar materi](../README.md) · [Berikutnya: rekayasa](08_rekayasa.md)

**Tujuan:** bedakan kegagalan bisnis dari kesalahan program, tentukan pekerjaan yang boleh berjalan bersamaan, dan hentikan aliran data ketika tidak diperlukan.

## 31 · Exception khusus dan rethrow

### Siapa yang menangani pesanan yang gagal?

Petugas gudang tahu bahwa roti tidak tersedia. Petugas kasir tahu cara menjelaskannya kepada pembeli. Kita ingin keduanya berbagi informasi tanpa mencampur tugas. **Exception** adalah cara memberi tahu pemanggil bahwa pekerjaan tidak bisa selesai lewat jalur normal.

Saat `pesan('Sampo', 3000)` dijalankan, ikuti perjalanan datanya:

1. Harga sampo Rp5000. Uang Rp3000 kurang Rp2000, jadi program membuat `PembayaranKurang(2000)` dan melemparkannya dengan `throw`. Baris `return 'Dibayar: ...'` tidak dijalankan.
2. Penangan di dalam `pesan` mengenali keluarga `KesalahanGudang`. Ia mencetak catatan penolakan, lalu meneruskan kesalahan tersebut.
3. Sebelum keluar, `finally` mencetak bahwa pemeriksaan selesai. Selesai memeriksa tidak berarti pembayaran berhasil.
4. Di `main`, `catch (e)` memberi nama `e` pada objek yang diterima. `e.kurang` masih menyimpan angka 2000, sehingga kasir dapat mencetak jumlah yang kurang.

### Membaca contoh

[Buka pemroses pesanan](../contoh/31_domain_exception.dart). Untuk simulasi ini, daftar harga hanya memuat produk yang tersedia. Pelanggan membawa Rp3000. Teh dapat dibeli, sampo kurang Rp2000, sedangkan roti tidak tersedia. Setiap hasil memerlukan tindakan yang berbeda. Menyimpan informasi dalam `StokHabis` dan `PembayaranKurang` memungkinkan pemanggil membaca nama atau nominal tanpa mengurai teks pesan.

1. `throw` menghentikan jalur normal. Dart mencari penangan yang sesuai dengan tipe objek yang dilempar.
2. `on KesalahanGudang` di fungsi `pesan` mencatat penolakan. `rethrow` meneruskan kesalahan dengan jejak pemanggilan asli. Bila perlu melihat jejaknya, gunakan `catch (e, stack)`.
3. `finally` bekerja saat meninggalkan blok, baik lewat `return` maupun kesalahan. Karena itu `Pemeriksaan Teh selesai` tercetak sebelum `Dibayar: Teh`. Dalam aplikasi nyata bagian ini cocok untuk melepas sumber daya.
4. Di `main`, dua penangan berbeda memberi pesan kepada pelanggan. Letaknya di dalam perulangan agar kegagalan sampo tidak menggagalkan pemeriksaan roti.

Jangan menangkap semua kesalahan dan menganggapnya stok habis. Kesalahan indeks atau logika harus terlihat agar diperbaiki. Jika kegagalan adalah hasil bisnis rutin, bandingkan pendekatan ini dengan hasil `sealed` pada materi 30.

**Coba:** ubah tunai menjadi 5000. Teh dan sampo berhasil, roti masih ditolak. Catatan pemeriksaan tetap muncul tiga kali.

### Cek pemahaman

Apa yang berubah jika `rethrow;` di dalam `pesan` diganti dengan `return 'Pesanan gagal';`?

<details>
<summary>Buka jawaban dan alasannya</summary>

Penolakan tetap dicatat dan `finally` tetap berjalan. Namun `main` sekarang menerima teks biasa. Penangan `on PembayaranKurang` tidak dipanggil, jadi rincian **kurang Rp2000** tidak lagi ditampilkan. Pilih cara ini hanya jika memang ingin menangani kegagalan sepenuhnya di fungsi itu.

</details>

## 32 · Future.wait dan pekerjaan independen

### Memesan tiga barang tanpa harus menunggu satu per satu

Bayangkan kamu hendak menanyakan harga kepada tiga penjual lewat pesan. Cara pertama: hubungi penjual sampo, tunggu jawabannya, baru hubungi penjual teh, dan seterusnya. Cara kedua: kirim ketiga pertanyaan lebih dahulu, lalu tunggu semua balasan. Kedua cara masuk akal karena jawaban satu penjual tidak diperlukan untuk merumuskan pertanyaan ke penjual lain.

Dalam program, pemanggilan seperti `hargaTeh()` **memulai** pekerjaan dan menghasilkan `Future`. Kata `await` menentukan kapan fungsi pemanggil perlu berhenti sejenak untuk menunggu. `Future.wait` mengumpulkan hasil sejumlah Future menjadi satu daftar.

Ikuti urutan waktu ideal pada cara kedua. Di sekitar 30 ms roti siap, 40 ms teh siap, lalu 60 ms sampo siap. Walaupun roti datang lebih dahulu, posisi harganya di daftar hasil mengikuti posisi yang kamu berikan saat memulai permintaan.

### Membaca contoh

[Buka pengambil harga](../contoh/32_future_wait.dart). Tiga pemasok membutuhkan waktu simulasi 60, 40, dan 30 milidetik. `await hargaSampo()` sebelum memanggil `hargaTeh()` berarti permintaan kedua baru dimulai setelah yang pertama selesai. Pada `Future.wait([hargaSampo(), hargaTeh(), hargaRoti()])`, ketiga fungsi dipanggil untuk membentuk daftar terlebih dahulu, baru hasil gabungannya ditunggu.

| Cara | Waktu tunggu ideal | Harga yang dijumlahkan |
| --- | --- | --- |
| Berurutan | 60 + 40 + 30 = 130 ms | 5000 + 3000 + 2000 |
| Bersamaan | Maksimum 60 ms | 5000 + 3000 + 2000 |

Durasi nyata dipengaruhi penjadwalan dan beban perangkat. Jangan menguji kesetaraan waktu persis. Pesan kedatangan bisa berbeda urutan, tetapi daftar hasil mengikuti **urutan Future yang diberikan**: `[5000, 3000, 2000]`. Kedua total harus Rp10000. Pekerjaan menunggu dapat bertumpang tindih tanpa menjalankan kode CPU di beberapa inti.

Secara bawaan, jika ada kegagalan, `Future.wait` menunggu semua selesai lalu melaporkan kesalahan pertama. `eagerError: true` membuat kesalahan dilaporkan lebih awal, bukan membatalkan operasi lainnya. Jangan menjalankan semua hal bersama jika langkah kedua bergantung pada hasil pertama, misalnya mengambil detail berdasarkan ID pesanan yang baru dibuat.

**Coba:** ubah urutan menjadi `[hargaRoti(), hargaTeh(), hargaSampo()]`. Daftar berubah menjadi `[2000, 3000, 5000]`, tetapi total tetap sama.

### Cek pemahaman

Mengapa menulis `[await hargaSampo(), await hargaTeh(), await hargaRoti()]` masih membuat pekerjaan berurutan, walaupun ketiganya berada di dalam satu daftar?

<details>
<summary>Buka jawaban dan alasannya</summary>

Dart menyelesaikan ekspresi pertama sebelum melanjutkan ke elemen kedua. `await` pertama menahan pemanggilan `hargaTeh()`. Untuk menumpangtindihkan waktu tunggu, buat daftar **Future** tanpa `await` di setiap elemen, lalu tunggu kumpulannya dengan `await Future.wait(...)`.

</details>

## 33 · Timeout bukan pembatalan

### Batas menunggu bukan perintah berhenti

Misalkan kamu menelepon kurir dan memutuskan hanya akan menunggu jawaban selama dua menit. Setelah dua menit, kamu boleh melanjutkan pekerjaan lain. Keputusan itu tidak membatalkan perjalanan kurir. Prinsip yang sama berlaku pada `timeout`.

Satu milidetik adalah seperseribu detik. Contoh memakai jeda singkat agar kamu tidak perlu menunggu lama. Bayangkan penghitung waktu baru dimulai setiap kali satu kurir diperiksa:

| Sesudah permintaan Reguler | Apa yang terjadi? |
| --- | --- |
| 0 ms | `lacak` mulai bekerja dan batas 150 ms dipasang |
| Sekitar 150 ms | Batas tercapai, pemanggil menerima `TimeoutException` |
| Sekitar 250 ms | Sumber menyelesaikan pekerjaannya, tetapi hasilnya tidak menggantikan pesan batas waktu |

Kata `on` memilih jenis kesalahan. Program bisa menyarankan “coba lagi nanti” untuk keterlambatan dan memberi saran berbeda untuk nama kurir yang salah.

### Membaca contoh

[Buka pelacakan kurir](../contoh/33_timeout.dart). Sebuah permintaan menghasilkan satu `Future<String>`. `timeout` membuat Future lain yang bisa selesai lebih dahulu jika sumber melewati batas. Program menunggu Future pembungkus dalam blok `try` supaya kesalahan asinkron tertangkap di tempat yang tepat.

- **Instan** butuh 80 ms. Dengan batas 150 ms, program menampilkan `Instan: paket diantar`.
- **Reguler** butuh 250 ms. Pembungkus menghasilkan `TimeoutException` dan program meminta pengguna mencoba lagi. Permintaan awal masih bisa menyelesaikan pekerjaannya, tetapi hasilnya tidak mengubah pembungkus yang sudah selesai.
- **Kargo** tidak dikenal. `ArgumentError` memberi tahu bahwa masukannya perlu diperbaiki, bukan ditunggu lebih lama.

Pilih batas waktu sesuai kebutuhan. Jika sumber menyediakan operasi pembatalan, panggil secara eksplisit untuk menghentikan pekerjaan yang tidak lagi dibutuhkan. Jangan otomatis mengirim ulang transaksi setelah batas waktu: kasir bisa belum menerima jawaban padahal pembayaran pertama sudah tercatat.

**Latihan:** ubah batas menjadi 300 ms dan sesuaikan angka dalam pesan. Kedua kurir yang dikenal sekarang berhasil. `Kargo` tetap ditolak. Coba pula batas 10 ms: dua permintaan pertama melampaui batas dan program tetap mencapai `Pelacakan selesai.`

### Cek pemahaman

Bila batas dinaikkan menjadi satu detik, apakah nama `Kargo` otomatis diterima? Apa yang harus diperbaiki jika ingin mendukungnya?

<details>
<summary>Buka jawaban dan alasannya</summary>

Tidak. Kargo ditolak karena tidak ada cabang yang mengenal nama itu, bukan karena lambat. Tambahkan aturan `case` untuk Kargo atau gunakan nama yang didukung. Memperpanjang waktu tunggu hanya membantu pekerjaan yang memang dapat menghasilkan jawaban.

</details>

## 34 · Generator sinkron dan asinkron

### Satu hasil, beberapa hasil, atau beberapa hasil yang datang nanti?

Pilih bentuk hasil berdasarkan cara pemanggil menerimanya, bukan banyaknya baris kode. Gunakan contoh kiriman paket:

| Kebutuhan | Bentuk hasil | Cara membaca |
| --- | --- | --- |
| Satu kode yang sudah diketahui | `String` | Pakai nilainya langsung |
| Satu kode yang masih ditunggu | `Future<String>` | `await` satu kali |
| Beberapa kode yang bisa dibuat saat diminta | `Iterable<String>` | `for` |
| Banyak pembaruan lokasi yang datang bertahap | `Stream<String>` | `await for` |

**Generator** adalah fungsi yang bisa menghasilkan beberapa nilai secara bertahap. `return` biasanya mengakhiri fungsi. `yield` menyerahkan satu nilai dan memungkinkan fungsi melanjutkan pekerjaan pada kesempatan berikutnya. Pada contoh resi, nomor yang sedang dihitung tidak kembali ke satu setelah tiap `yield`; perulangan melanjutkan langkah berikutnya.

### Membaca contoh

[Buka pembuat resi](../contoh/34_generator_stream.dart). Apa bedanya menghasilkan sekumpulan nilai sekaligus dengan menyediakannya saat dibutuhkan? `sync*` mengembalikan `Iterable`. Setiap `yield` menghasilkan satu elemen dan menangguhkan pekerjaan sampai pemanggil meminta elemen berikutnya. `take(2)` pada sumber tiga resi hanya memerlukan dua perhitungan, bukan tiga perhitungan lalu satu pembuangan.

`async*` mengembalikan `Stream`. Produsen bisa `await` di antara nilai. Konsumen memakai `await for` untuk memproses posisi paket satu per satu hingga aliran ditutup. Ini berbeda dari `Future<List<String>>`, yang menghasilkan satu daftar lengkap pada satu waktu. Untuk meneruskan seluruh nilai dari generator lain gunakan `yield*`, bukan `yield` satu daftar sebagai elemen tunggal.

Perhatikan dua urutan di konsol. Setiap pesan `Menghitung resi` langsung diikuti `Diproses`. Setelah itu posisi tiba berurutan: Depot, Pusat sortir, Pasar, Toko. Pesan akhir muncul setelah penyedia posisi selesai.

**Latihan:** hapus `.take(2)` dan perbarui pesan tentang resi ketiga. Sekarang `ALPRO-3` ikut diproses. Lalu tambahkan `if (posisi == 'Pasar') break;` setelah pencetakan posisi. `Toko` tidak lagi tercetak. Sesuaikan pesan akhir agar tidak mengklaim paket tiba jika pemantauan dihentikan lebih dulu.

### Cek pemahaman

Apa yang terjadi bila `.take(2)` diubah menjadi `.take(0)`? Apakah pelacakan posisi ikut hilang?

<details>
<summary>Buka jawaban dan alasannya</summary>

Tidak ada resi yang diminta, jadi generator sinkron tidak menghitung satu resi pun. Aliran lokasi tetap berjalan karena dipanggil oleh perulangan lain. Pesan yang ditulis langsung dengan `print` di luar generator juga tetap muncul.

</details>

## 35 · Siklus hidup langganan Stream

### Berlangganan harga dan tahu kapan harus berhenti

Membaca satu harga dari papan dan mendaftar agar diberi tahu setiap kali harga berubah adalah dua tindakan berbeda. `Stream` adalah sumber pemberitahuan. `listen` mendaftarkan penerima. Hasil dari `listen` adalah **langganan**, yaitu pegangan yang bisa dipakai untuk mengatur penerimaan itu.

Coba kenali tiga peran pada kode:

- `papanHarga()` menyediakan bilangan 3000, 4000, 5000, dan 6000 secara bertahap.
- `map` mengubah setiap angka menjadi teks yang diawali `Rp`. Karena itu, di dalam `listen` kita membandingkan teks dengan `'Rp4000'`, bukan bilangan 4000.
- `selesai` adalah `Completer`. Bayangkan ia sebagai penanda yang bisa dinyalakan satu kali. `main` menunggu `selesai.future`, sedangkan kode di dalam langganan menentukan kapan penantian berakhir.

Perhatikan bahwa `listen` tidak menunggu seluruh daftar harga keluar sebelum kembali. Tanpa penantian di akhir, pesan penutup dari `main` dapat tercetak sebelum harga pertama datang.

### Membaca contoh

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

### Cek pemahaman

Ubah pembanding dari `Rp4000` menjadi `Rp3000`. Berapa harga yang sempat diterima? Mengapa pesan `Semua harga terkirim` tidak muncul?

<details>
<summary>Buka jawaban dan alasannya</summary>

Hanya satu harga, yaitu **Rp3000**. Pelanggan membatalkan langganan segera setelah menerima harga pertama. Generator membersihkan sumber dan `main` menunggu pembatalan selesai. `onDone` dipakai saat aliran selesai secara alami, bukan sebagai pemberitahuan pembatalan.

</details>

## 36 · Event loop dan isolate

### Mengapa menambahkan async belum tentu membuat layar responsif?

Bayangkan satu petugas harus menimbang barang sekaligus menjawab pertanyaan pelanggan. Jika ia menimbang 10000 paket tanpa jeda, pertanyaan tertunda. Ada dua strategi berbeda: berhenti sebentar setelah beberapa paket agar bisa melayani antrean, atau menyerahkan penghitungan kepada petugas lain.

Strategi pertama menyerupai **event loop**, mekanisme yang mengambil pekerjaan yang siap dikerjakan secara bergantian. Strategi kedua menyerupai penggunaan **isolate** lain, yaitu lingkungan eksekusi dengan memorinya sendiri. Kedua strategi tidak sama: memberi kesempatan pekerjaan lain berjalan tidak otomatis membuat dua perhitungan berjalan paralel.

Perhatikan rentang indeks ketika `ukuran` bernilai 3000. Potongan pertama memakai 0–2999, berikutnya 3000–5999, lalu 6000–8999 dan 9000–9999. Variabel `total` dibuat sebelum perulangan sehingga hasil potongan sebelumnya tetap tersimpan.

### Membaca contoh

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

### Cek pemahaman

Ubah ukuran potongan menjadi 10000. Berapa kali progres dicetak, dan apakah masih ada jeda di antara potongan?

<details>
<summary>Buka jawaban dan alasannya</summary>

Hanya satu kali. `akhir` langsung sama dengan panjang daftar, sehingga syarat `akhir < berat.length` salah dan tidak ada jeda antarpotongan. Totalnya tetap **1009999 gram**. Yang berubah adalah pembagian pekerjaannya, bukan data yang dijumlahkan.

</details>
