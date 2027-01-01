# 9. Integrasi data dan proyek akhir

[Rekayasa](08_rekayasa.md) · [Daftar materi](../README.md)

**Tujuan:** tangani data dari luar program, kendalikan perubahan keadaan, dan buktikan bahwa transaksi gagal tidak merusak persediaan.

## 43 · Menyimpan dan memulihkan data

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

## 44 · Respons HTTP dan kontrak API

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

## 45 · Respons yang datang terlambat

Pengguna mengetik “Teh”, lalu “Teh hijau”. Permintaan A dimulai lebih dahulu tetapi selesai setelah B. Jika setiap `await` langsung menulis ke layar, hasil lama akan menggantikan hasil terbaru. Ini contoh *race condition* meskipun kode berjalan dalam satu isolate: saat menunggu, pemanggilan lain boleh mengubah keadaan.

[Buka simulasi pencarian](../contoh/45_pencarian_async.dart). Setiap pemanggilan `cari` menaikkan `_versi` **sebelum** menunggu. Variabel lokal `versiSaya` menyimpan nomor untuk satu permintaan, sedangkan `_versi` selalu menunjuk permintaan terbaru. Hanya nomor yang masih sama boleh memperbarui hasil. Aturan itu berlaku juga pada jalur kesalahan.

`Completer` membuat kita bisa memilih urutan selesai tanpa menebak waktu jaringan. B diselesaikan lebih dulu dan menulis `Teh hijau`. Saat A menyusul, versinya sudah lama. Kedua baris keluaran harus tetap berakhir dengan `Teh hijau`. Pemeriksaan ini **tidak** membatalkan pekerjaan di server; ia hanya menolak hasil yang sudah tidak relevan.

**Latihan:** ganti `awal.complete('Teh');` dengan `awal.completeError(TimeoutException('A'));`. Hasil layar tidak berubah. Pindahkan kesalahan ke B dan biarkan A sukses: hasil akhir harus `Waktu habis`. Jangan memakai strategi ini untuk pembayaran; transaksi yang sudah dikirim perlu diketahui statusnya meskipun pemakai berganti layar.

## 46 · Proyek akhir: transaksi kasir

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
