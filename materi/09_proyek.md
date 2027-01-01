# 9. Integrasi data dan proyek akhir

[Rekayasa](08_rekayasa.md) · [Daftar materi](../README.md)

**Tujuan:** tangani data dari luar program, kendalikan perubahan keadaan, dan buktikan bahwa transaksi gagal tidak merusak persediaan.

## 43 · Menyimpan dan memulihkan data

### Membedakan data yang sedang dipakai dan data yang disimpan

Saat kamu mengubah stok di dalam `Map`, perubahan terjadi pada objek yang sedang dipakai program. Ketika program ditutup, objek di memori itu tidak otomatis tersedia lagi. Agar data bisa dibuka kembali, kita perlu mengubahnya menjadi bentuk yang dapat disimpan, menulisnya, lalu membacanya lagi.

Bayangkan kamu memotret papan stok pada pagi hari. Ketika jumlah di papan berubah siang hari, angka dalam foto tidak ikut berubah. Fungsi `simpan` bekerja seperti membuat foto itu. Ia menghasilkan teks JSON, tetapi **belum menulis berkas**. Penulisan ke disk adalah langkah lain.

| Langkah | Bentuk data |
| --- | --- |
| Sebelum disimpan | `Map` dengan nama barang dan jumlah |
| Sesudah `jsonEncode` | Teks JSON yang disertai nomor versi |
| Sesudah `jsonDecode` | Nilai Dart yang bentuknya masih perlu diperiksa |
| Sesudah `pulihkan` berhasil | `Map<String, int>` baru yang memenuhi aturan stok |

Istilah *serialisasi* berarti mengubah nilai menjadi bentuk yang dapat disimpan atau dikirim. Arah sebaliknya disebut *deserialisasi*.

### Membaca contoh

[Buka contoh penyimpanan](../contoh/43_penyimpanan.dart). `jsonEncode` mengubah data menjadi teks. Teks itu merekam keadaan **pada saat disimpan**, bukan referensi ke objek. Karena itu mengubah stok Teh menjadi 9 setelah `simpan` tidak mengubah hasil pemulihan, yaitu `{Teh: 2, Roti: 0}`.

Sediakan nomor versi agar program tidak diam-diam membaca data berformat baru dengan aturan lama. `pulihkan` memeriksa bentuk luar, lalu memastikan setiap nama tidak kosong dan setiap stok adalah bilangan bulat nonnegatif. `Map<String, dynamic>` hanya menjamin tipe kunci; belum ada jaminan nilai di dalamnya benar. Kembalikan peta baru hanya setelah **seluruh** entri lolos. Dua percobaan terakhir menghasilkan `Stok tidak sah: Teh` dan `Skema tidak didukung`.

### Praktik berkas lokal

DartPad tidak dapat membaca disk komputer secara langsung. Simpan contoh sebagai `stok.dart` di folder kosong, lalu buat berkas kedua `arsip.dart` berikut. Jalankan `dart run arsip.dart`. Program menggunakan direktori sementara miliknya sendiri agar tidak menimpa data lain.

```dart
import 'dart:io';
import 'stok.dart' show simpan, pulihkan;

Future<void> main() async {
  final folder = await Directory.systemTemp.createTemp('toko-');
  try {
    final file = File.fromUri(folder.uri.resolve('stok.json'));
    await file.writeAsString(simpan({'Teh': 7}), flush: true);
    print(pulihkan(await file.readAsString()));
  } finally {
    await folder.delete(recursive: true);
  }
}
```

Hasilnya `{Teh: 7}`. `finally` membersihkan contoh, sehingga ini latihan baca-tulis, bukan penyimpanan permanen. Di aplikasi nyata bedakan `FileSystemException` dari `FormatException`; jangan menimpa data yang gagal dibaca dengan peta kosong.

**Latihan:** coba data versi 2 dengan stok yang tampak sah, lalu versi 1 dengan stok `0`. Versi 2 harus ditolak, sedangkan nol sah. Sebelum mendukung versi baru, tulis aturan migrasi beserta contoh data lama.

### Cek pemahaman

Mengapa `pulihkan` membuat peta baru, bukan langsung menimpa stok aktif satu per satu? Bayangkan Teh bernilai 5, tetapi Roti bernilai −1.

<details>
<summary>Buka jawaban dan alasannya</summary>

Jika Teh langsung ditulis lalu Roti ditolak, stok aktif sudah terlanjur berubah sebagian. Dengan menyiapkan peta baru, kita bisa membuang keseluruhan hasil yang gagal. Ganti data aktif hanya setelah semua isinya lolos pemeriksaan.

</details>

## 44 · Respons HTTP dan kontrak API

### Membaca jawaban layanan seperti membaca surat balasan

Aplikasi kasir bertanya kepada layanan gudang: “Berapa stok Teh?” **API** adalah kesepakatan tentang cara mengajukan pertanyaan dan membaca jawabannya. **HTTP** adalah aturan pertukaran pesan yang sering dipakai. Alamat tujuan untuk operasi tertentu disebut *endpoint*.

Dalam contoh, satu jawaban diwakili oleh dua bidang: `status` dan `isi`. Status mirip keterangan di bagian luar surat. Isinya adalah pesan yang mungkin perlu kita baca. Urutan pemeriksaan penting karena tidak setiap surat berisi format yang sama.

Telusuri `(status: 200, isi: '{"stok":0}')`. Status 200 mengizinkan kita lanjut membaca. `jsonDecode` menghasilkan objek yang memiliki kunci `stok`. Nilainya berupa bilangan bulat dan tidak negatif. Jadi hasilnya **angka nol**, bukan `null`. Produk dikenal meskipun saat ini habis.

Latihan editor tidak menghubungi server. Kita bisa mengubah jawaban contoh sendiri untuk mempelajari berbagai kemungkinan tanpa perlu membuat akun atau memasang server.

### Membaca contoh

[Buka pembaca respons](../contoh/44_respons_api.dart). Aplikasi perlu membedakan **produk habis**, **produk tidak dikenal**, **layanan gagal**, dan **data rusak**. Mengganti semuanya dengan angka nol membuat kasir melaporkan kondisi yang salah. Di sini kita menetapkan kontrak untuk satu endpoint stok; tidak semua API menggunakan aturan yang sama.

| Kondisi | Keputusan |
| --- | --- |
| HTTP 200 dan stok 0 | Produk ada, tampilkan `Stok: 0` |
| HTTP 404 | Kembalikan `null`, tampilkan `Tidak ditemukan` |
| HTTP 503 | Laporkan `HTTP 503`, jangan uraikan teks kesalahan sebagai JSON |
| HTTP 200 dan stok berupa teks | Tolak dengan `Stok tidak valid` |

Contoh memakai respons lokal agar keempat jalur dapat diulang tanpa internet. Untuk menghubungkannya dengan layanan, pisahkan pengambilan dari penguraian. Dalam proyek lokal, salin contoh menjadi `lib/respons.dart`, jalankan `dart pub add http`, dan buat `lib/api.dart`:

```dart
import 'package:http/http.dart' as http;
import 'respons.dart' show bacaStok;

Future<int?> ambilStok(http.Client klien, Uri alamat) async {
  final r = await klien.get(alamat).timeout(const Duration(seconds: 5));
  return bacaStok((status: r.statusCode, isi: r.body));
}
```

Pemilik `http.Client` menutupnya dengan `close()` setelah semua permintaan selesai. Bangun alamat dengan `Uri.https` dan parameter kueri, bukan menggabungkan teks mentah. Satu permintaan bisa gagal sebelum ada status HTTP, misalnya karena koneksi terputus. Di browser, server juga harus mengizinkan akses lintas origin jika alamatnya berbeda.

**Latihan:** berikan respons 200 dengan isi `{"stok":-3}`, lalu respons 404 berisi HTML. Yang pertama ditolak, yang kedua tetap `null`. Jelaskan mengapa urutan pengecekan status dan JSON penting.

### Cek pemahaman

Bagaimana hasil program untuk `(status: 200, isi: '{}')` dan `(status: 404, isi: '{}')`? Mengapa teks yang sama menghasilkan dua keputusan?

<details>
<summary>Buka jawaban dan alasannya</summary>

Status 200 berarti program mengharapkan data stok. Objek kosong tidak mempunyai bidang itu sehingga muncul `Stok tidak valid`. Status 404 ditangani lebih dahulu sebagai produk tidak ditemukan; keluaran menjadi `Tidak ditemukan`. Makna respons berasal dari status **dan** aturan isi, bukan teks saja.

</details>

## 45 · Respons yang datang terlambat

### Pesanan terakhir belum tentu selesai terakhir

Kamu meminta dua orang mencari barang. Orang pertama mencari semua jenis teh. Beberapa saat kemudian kamu mempersempit permintaan menjadi teh hijau. Jika jawaban pertama datang paling akhir, apakah daftar semua teh masih layak menggantikan hasil terbaru? Untuk kotak pencarian ini, jawabannya tidak.

Kita bisa memberi nomor urut saat permintaan dimulai. Nomor yang dibawa setiap permintaan tetap, sedangkan nomor terbaru di layar terus berubah.

| Peristiwa | Nomor terbaru | Keputusan |
| --- | ---: | --- |
| A meminta Teh | 1 | A menyimpan 1 |
| B meminta Teh hijau | 2 | B menyimpan 2 |
| B selesai | 2 | 2 sama dengan 2, tampilkan hasil |
| A selesai | 2 | 1 berbeda dari 2, abaikan hasil lama |

`++_versi` berarti naikkan angka dahulu, baru gunakan nilai barunya. `versiSaya` dibuat tersendiri untuk setiap pemanggilan fungsi. Dengan demikian, kedua pekerjaan bisa mengingat nomor yang berbeda meski memakai objek layar yang sama.

### Membaca contoh

Pengguna mengetik “Teh”, lalu “Teh hijau”. Permintaan A dimulai lebih dahulu tetapi selesai setelah B. Jika setiap `await` langsung menulis ke layar, hasil lama akan menggantikan hasil terbaru. Ini contoh *race condition* meskipun kode berjalan dalam satu isolate: saat menunggu, pemanggilan lain boleh mengubah keadaan.

[Buka simulasi pencarian](../contoh/45_pencarian_async.dart). Setiap pemanggilan `cari` menaikkan `_versi` **sebelum** menunggu. Variabel lokal `versiSaya` menyimpan nomor untuk satu permintaan, sedangkan `_versi` selalu menunjuk permintaan terbaru. Hanya nomor yang masih sama boleh memperbarui hasil. Aturan itu berlaku juga pada jalur kesalahan.

`Completer` membuat kita bisa memilih urutan selesai tanpa menebak waktu jaringan. B diselesaikan lebih dulu dan menulis `Teh hijau`. Saat A menyusul, versinya sudah lama. Kedua baris keluaran harus tetap berakhir dengan `Teh hijau`. Pemeriksaan ini **tidak** membatalkan pekerjaan di server; ia hanya menolak hasil yang sudah tidak relevan.

**Latihan:** ganti `awal.complete('Teh');` dengan `awal.completeError(TimeoutException('A'));`. Hasil layar tidak berubah. Pindahkan kesalahan ke B dan biarkan A sukses: hasil akhir harus `Waktu habis`. Jangan memakai strategi ini untuk pembayaran; transaksi yang sudah dikirim perlu diketahui statusnya meskipun pemakai berganti layar.

### Cek pemahaman

Bagaimana jika A selesai sebelum B, tetapi B sudah dimulai? Apakah program boleh menampilkan hasil A sementara sambil menunggu B?

<details>
<summary>Buka jawaban dan alasannya</summary>

Dalam kebijakan contoh ini **tidak**. Begitu B dimulai, nomor terbaru sudah 2. A membawa 1 sehingga diabaikan, meskipun B belum memberi jawaban. Jika belum pernah ada hasil, layar tetap menampilkan `Belum ada` hingga B selesai. Bandingkan nomor saat permintaan dimulai, bukan saat jawaban diterima.

</details>

## 46 · Proyek akhir: transaksi kasir

### Memecah proyek besar menjadi keputusan kecil

Jika program kasir lengkap terasa panjang, mulai dari satu pertanyaan: **kapan stok boleh berkurang?** Jawabannya bukan saat barang masuk keranjang, melainkan setelah semua barang tersedia dan pembayaran cukup. Gunakan aturan itu untuk menentukan susunan kode sebelum memikirkan tampilan struk.

Kenali bagian program dari sudut pandang satu pesanan:

1. `Toko()` membuat satu toko. `_harga` menjawab “berapa rupiah per barang?”, sedangkan `_stok` menjawab “berapa yang masih tersedia?”. Kuncinya sama, tetapi satuan nilainya berbeda.
2. `{'Sampo': 2, 'Teh': 1}` adalah **permintaan pembeli**, bukan data persediaan. Mengubah isi keranjang tidak boleh langsung mengubah stok toko.
3. `bayar` membaca setiap pasangan nama dan jumlah. `MapEntry(key: nama, value: jumlah)` mengambil kunci sebagai `nama` dan nilai sebagai `jumlah`. `return Ditolak(...)` keluar dari fungsi tanpa meneruskan langkah pembayaran.
4. Bila semua pemeriksaan berhasil, perbarui stok dan kembalikan `Lunas`. Fungsi `coba` mengubah jawaban itu menjadi pesan yang dibaca pembeli.

Untuk percobaan pertama, baca bagian `main()` dari bawah editor. Cari tiga pemanggilan `coba`, lalu ikuti hanya satu transaksi sampai selesai. Setelah memahami satu jalur, baru bandingkan dengan dua lainnya.

### Membaca contoh

**Tugas:** kelola beberapa produk dalam satu transaksi. Gabungkan peta stok, validasi, kelas, pola objek, dan pengujian batas. Baca spesifikasi terlebih dahulu, tulis rancangan sendiri, lalu bandingkan dengan [implementasi lengkap](../contoh/46_kasir.dart).

### Kontrak transaksi

- Katalog awal: 2 sampo @Rp5000 dan 3 teh @Rp3000. Satu nama mewakili satu jenis. Jika barang dipindai berulang kali, jumlahkan dulu kuantitasnya seperti pada materi 09.
- Tolak keranjang kosong, produk asing, jumlah tidak positif, stok kurang, atau pembayaran kurang. **Setiap penolakan harus membiarkan seluruh stok tetap sama.**
- Hitung subtotal semua baris, tambahkan pajak simulasi 10% sekali dengan pembulatan setengah ke atas. Jika lunas, kurangi stok dan kembalikan total serta kembalian.

### Mengapa dua tahap?

Jika langsung mengurangi stok saat menelusuri keranjang, produk kedua yang tidak tersedia akan membuat stok produk pertama ikut hilang. Pisahkan **pemeriksaan** dan **perubahan**. Kode `bayar` hanya menulis stok setelah semua pemeriksaan berhasil. Operator `!` di sini bergantung pada aturan internal bahwa setiap nama dalam daftar harga memiliki entri stok. Jika katalog kelak berasal dari berkas, periksa kesesuaian itu saat memuatnya.

`Hasil` bertipe `sealed`, sehingga `switch` memaksa pemanggil menangani `Lunas` dan `Ditolak`. Lapisan perhitungan tidak memanggil `print`; penyajian struk menjadi tanggung jawab pemanggil.

### Uji penerimaan berurutan

Jalankan tiga transaksi berikut pada **objek toko yang sama**. Membuat objek baru di tengah pengujian akan menyembunyikan kesalahan pembaruan stok.

| Pesanan | Tunai | Hasil | Sisa sampo / teh |
| --- | ---: | --- | --- |
| 2 sampo, 1 teh | 14000 | Kurang Rp300 | 2 / 3 |
| 2 sampo, 1 teh | 15000 | Total Rp14300, kembali Rp700 | 0 / 2 |
| 1 teh, 1 sampo | 10000 | Stok Sampo kurang | 0 / 2 |

**Uji lokal:** dari direktori utama repositori, jalankan `dart run test/kasir_test.dart`. Pengujian berakhir tanpa pesan jika semua syarat terpenuhi. Untuk membuktikan uji ini bekerja, pada salinan proyek ubah pemeriksaan `tunai < total` menjadi `tunai <= total`. Uji pembayaran pas harus gagal karena uang yang tepat ditolak. Kembalikan operator setelah percobaan.

**Tantangan mandiri:** tambahkan diskon anggota 5% sebelum pajak, dibulatkan sekali ke rupiah terdekat. Uji pesanan kedua di toko baru. Diskon Rp650, dasar pajak Rp12350, pajak Rp1235, total Rp13585, kembali Rp1415. Periksa juga pembayaran pas dan Rp1 kurang.

**Kriteria selesai:** ketiga transaksi lulus, setiap penolakan tidak mengubah stok, perhitungan dapat diuji tanpa terminal, dan kamu dapat menjelaskan kapan dua tahap ini tidak cukup. Dalam program satu isolate tanpa `await` di antara kedua tahap, tindakan lain tidak menyela fungsi. Untuk dua kasir yang memakai basis data bersama, gunakan transaksi pada penyimpanan bersama dan identitas transaksi unik untuk mencegah pembayaran ganda.

### Cek pemahaman

Setelah tiga transaksi bawaan selesai, tambahkan `coba({'Teh': 2}, 6600);` di akhir `main`. Berapa kembalian dan stok akhir? Bagaimana jika tunainya Rp6599?

<details>
<summary>Buka jawaban dan alasannya</summary>

Tersisa dua teh sebelum percobaan tambahan. Subtotal Rp6000 dan pajak Rp600 menghasilkan total **Rp6600**. Jika dibayar pas, kembaliannya Rp0 dan stok kedua produk menjadi nol. Jika baris itu **diganti** dengan pembayaran Rp6599 lalu program dijalankan dari awal, pembayaran kurang Rp1. Stok tetap nol sampo dan dua teh. Jangan menambahkan kedua percobaan sekaligus, karena transaksi yang berhasil sudah menghabiskan teh.

</details>
