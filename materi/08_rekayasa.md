# 8. Algoritma dan rekayasa perangkat lunak

[Asinkron](07_asinkron.md) · [Daftar materi](../README.md) · [Berikutnya: integrasi dan proyek](09_proyek.md)

**Tujuan:** pilih struktur data berdasarkan pola akses, ukur biaya algoritma, lalu lindungi perilaku program dengan pengujian.

## 37 · Kompleksitas dan indeks

Sebuah truk mengirim kode paket `A, B, C, B, A`. Kita ingin menghentikan pemindaian begitu sebuah kode muncul untuk kedua kalinya. Apakah jawabannya A karena posisinya paling awal? Tidak: B sudah terulang pada posisi keempat, sedangkan A baru terulang pada posisi kelima.

[Buka contoh deteksi duplikat](../contoh/37_indeks.dart). Sebelum setiap putaran, `terlihat` berisi tepat kode yang sudah dilewati. `Set.add` mengembalikan `false` jika elemennya sudah ada. Kita tidak perlu melakukan `contains` lalu `add` secara terpisah. Jika tidak ada duplikat, hasilnya `null`, bukan kode kosong.

### Apa yang tumbuh saat masukan membesar?

Notasi O besar menjelaskan laju pertumbuhan biaya, bukan detik eksekusi. Anggap panjang kode terbatas dan ada `n` paket berbeda.

| Cara | Waktu jika semua berbeda | Ruang tambahan |
| --- | --- | --- |
| Bandingkan dengan semua posisi sebelumnya | O(n²) | O(1) |
| Simpan kode dalam set berbasis hash | O(n) rata-rata | O(n) |

Cara pertama melakukan `0 + 1 + … + (n − 1)` perbandingan. Cara kedua memakai memori untuk menghindari pemindaian ulang. Jika data tidak boleh disimpan sebanyak itu, pertimbangkan batas memori sebelum memilih.

**Latihan:** uji `['a', 'A', 'a']` dan `[]`. Hasilnya `a` dan `null`. Sekarang ubah syarat agar huruf besar dan kecil dianggap sama, tetapi laporkan kode asli yang kedua. Normalisasikan hanya nilai yang masuk ke set. Hasil kasus pertama menjadi `A`.

## 38 · Pengurutan dan pencarian biner

Pembeli ingin harga terendah yang **setidaknya** Rp5000. [Program pencarian](../contoh/38_pencarian_biner.dart) menyalin daftar dengan spread sebelum mengurutkannya. Operator cascade `..sort()` mengembalikan objek daftar untuk disimpan; `sort()` sendiri mengubah daftar dan mengembalikan `void`. Pembanding `a.compareTo(b)` memberikan urutan naik. Jangan mengandalkan urutan relatif dua elemen bernilai sama setelah `List.sort`.

Pencarian memakai selang setengah terbuka `[kiri, kanan)`. Semua posisi sebelum `kiri` sudah pasti terlalu murah. Semua posisi mulai `kanan` sudah memenuhi batas. Untuk daftar `[3000, 5000, 5000, 8000]` dan target 5000:

| Kiri | Kanan | Tengah | Langkah |
| ---: | ---: | ---: | --- |
| 0 | 4 | 2 | 5000 cukup, pindahkan kanan ke 2 |
| 0 | 2 | 1 | 5000 cukup, pindahkan kanan ke 1 |
| 0 | 1 | 0 | 3000 kurang, pindahkan kiri ke 1 |

Saat kedua batas bertemu, indeks 1 adalah jawaban pertama. Mengembalikan indeks 2 begitu menemukan kecocokan akan melewatkan duplikat sebelumnya. Pencarian membutuhkan O(log n) langkah pada daftar terurut dengan akses indeks konstan. Biaya pengurutan awal perlu dipertimbangkan jika hanya mencari sekali.

**Latihan:** uji target 6000 dan 9000. Hasilnya indeks 3 (Rp8000) dan 4 (tidak ada). Pada daftar kosong, hasilnya 0, sama dengan panjang daftar. Selalu periksa batas sebelum membaca elemen.

## 39 · Rekursi, antrean, dan graf

[Buka peta rak](../contoh/39_penelusuran.dart). Nama rak adalah **simpul**, hubungan antarrak adalah **sisi**, dan setiap nilai `Map` berisi tetangga yang bisa dicapai dalam satu langkah. Jalur dari Teh kembali ke Toko membuat siklus. Tanpa pelacakan kunjungan, program dapat berputar tanpa akhir.

- **DFS** menelusuri satu cabang sedalam mungkin. Fungsi rekursif memanggil dirinya untuk tetangga berikutnya. Kasus dasarnya adalah simpul yang sudah dilihat atau kehabisan tetangga. `yield*` meneruskan seluruh hasil anak.
- **BFS** memakai `Queue`: yang pertama masuk akan keluar pertama. Tandai simpul saat memasukkannya, bukan saat mengeluarkannya. Dua cabang bisa menunjuk simpul yang sama.

```text
Toko -> Pangan -> Roti -> Minuman -> Teh
Toko -> Pangan -> Minuman -> Roti -> Teh
```

Ini urutan kunjungan, bukan rute perjalanan tunggal. BFS mengunjungi tetangga terdekat dahulu sehingga cocok untuk mencari jumlah langkah minimum jika semua sisi berbobot sama. DFS rekursif bisa menghabiskan tumpukan pemanggilan pada rantai sangat dalam; gunakan tumpukan eksplisit untuk kasus itu. Dengan daftar tetangga dan set, biaya rata-rata keduanya O(V + E) untuk V simpul dan E sisi yang dijangkau.

**Latihan:** tambahkan `Teh` sebagai tetangga langsung terakhir Toko. Pada BFS, Teh kini muncul sebelum Roti dan tetap hanya sekali. Mengapa? Teh sudah tercatat saat Toko diproses.

## 40 · Library, paket, dan alat Dart

[Program ongkir](../contoh/40_modul.dart) memisahkan dua keputusan. `ongkir` hanya menerima berat sah dan menghitung tarif. `main` bertanggung jawab membaca teks, memberi pesan, dan menentukan apakah perhitungan dilanjutkan. Fungsi tarif tidak perlu tahu apakah data berasal dari terminal atau halaman web.

### Praktik lokal dengan SDK

Editor memakai satu berkas. Untuk berlatih membagi kode, gunakan direktori baru di terminal:

```sh
dart create -t console toko
cd toko
```

1. Buat `lib/tarif.dart` berisi fungsi `ongkir` dari contoh. Jangan sertakan `main`.
2. Buat `bin/kirim.dart`, tambahkan `import 'package:toko/tarif.dart';` di baris teratas, lalu salin `main`. Nama `toko` berasal dari `name` pada `pubspec.yaml`, sedangkan jalur setelahnya relatif terhadap `lib/`.
3. Jalankan perintah berikut dari folder `toko`:

```sh
dart pub get
dart format lib/tarif.dart bin/kirim.dart
dart analyze lib/tarif.dart bin/kirim.dart
dart run bin/kirim.dart
```

Secara umum satu berkas Dart merupakan satu library. Nama berawalan `_` privat terhadap library, bukan hanya terhadap satu kelas. Untuk menghindari tabrakan nama, pakai `import 'package:toko/tarif.dart' as tarif;` dan panggil `tarif.ongkir(gram)`.

`pubspec.yaml` memuat batas versi SDK dan dependensi. Tambahkan paket yang dipakai aplikasi dengan `dart pub add nama_paket`, alat pengembangan dengan `dart pub add --dev nama_paket`. Untuk aplikasi, simpan `pubspec.lock` agar pemasangan berikutnya memakai versi resolusi yang sama.

**Latihan:** ubah harga per kilogram menjadi Rp7000 di library saja. Untuk 1000 g dan 1001 g, hasil harus Rp7000 dan Rp14000. Teks `nol` tetap ditolak. Kembalikan tarif ke Rp6000 sebelum bab uji.

## 41 · Uji unit dan kasus batas

Tarif Rp6000 berlaku untuk setiap kilogram **atau bagiannya**. Karena itu 1000 g dan 1001 g harus memberi hasil berbeda. [Buka pengujian mandiri](../contoh/41_pengujian.dart). Empat berat sah diperiksa terhadap angka yang dihitung manual. Dua masukan lain harus melempar `ArgumentError`. Jika program menerima nol, pengujian sengaja melempar `StateError`, yang tidak akan tertangkap oleh `on ArgumentError`.

**Coba rusak rumusnya:** ubah `+ 999` menjadi `+ 1000`. Kasus 1000 g harus gagal dengan hasil aktual 12000. Perbaiki rumus, bukan harapannya. Jangan menghitung nilai harapan dengan rumus yang sama dengan fungsi yang diuji. Jangan pula hanya memakai `assert` untuk validasi masukan pengguna karena pemeriksaan itu bisa dinonaktifkan.

### Menggunakan package:test di proyek lokal

Lanjutkan proyek `toko` dari materi 40. Jalankan `dart pub add --dev test`, kemudian buat `test/tarif_test.dart`:

```dart
import 'package:test/test.dart';
import 'package:toko/tarif.dart';

void main() {
  test('satu gram di atas satu kilogram dikenai dua tarif', () {
    expect(ongkir(1000), 6000);
    expect(ongkir(1001), 12000);
  });
  test('paket tanpa berat ditolak', () {
    expect(() => ongkir(0), throwsArgumentError);
  });
}
```

Jalankan `dart test test/tarif_test.dart`. Perhatikan pembungkus `() => ongkir(0)`: penguji harus menerima fungsi agar dapat menangkap kesalahan saat memanggilnya. Untuk hasil `Future`, gunakan `await expectLater(future, completion(nilai))` sehingga pengujian menunggu operasi selesai.

**Latihan:** tambahkan uji 2000 g dan 2001 g. Harapannya Rp12000 dan Rp18000. Dua kasus ini menangkap implementasi yang hanya benar untuk dua kilogram pertama.

## 42 · Debugging dan pengukuran

Kasir melakukan enam pencarian terhadap empat barang. Apakah `Map` pasti lebih cepat? [Program pengukuran](../contoh/42_profil.dart) membandingkan jumlah operasi terlebih dahulu, bukan menebak dari satu pembacaan jam.

1. Cocokkan hasil kedua versi: `2 + 4 + 4 + 1 + 4 + 2 = 17`, sehingga total Rp17000. Jika hasil berbeda, hentikan perbandingan kecepatan.
2. Versi pindai membandingkan kode 17 kali. Versi berindeks membuat 4 entri, lalu melakukan 6 pencarian. Satu pencarian hash tidak sama biayanya dengan satu perbandingan. Angka itu menjelaskan pola kerja, bukan rasio waktu.
3. Ubah urutan katalog menjadi `[4, 1, 2, 3]`. Banyaknya perbandingan turun menjadi 11, total tidak berubah. Ini menunjukkan distribusi permintaan juga memengaruhi biaya.

### Menyelidiki selisih hasil

Tambahkan kode 9 ke pesanan, lalu pasang *breakpoint* pada baris `hasil += ...` di IDE. Jalankan dalam mode debug dan periksa `id`, `indeks[id]`, serta `hasil` sebelum dan setelah langkah itu. Kedua algoritma mengabaikan kode yang tidak ada. Apakah itu kebijakan yang diinginkan? Jika tidak, tulis kasus uji yang meminta transaksi ditolak.

Untuk mengukur durasi gunakan `Stopwatch`, lakukan pemanasan, ulangi dengan masukan setara, dan pisahkan biaya pembuatan indeks dari pencarian. Jangan ikut mengukur `print`. Gunakan [DevTools](https://dart.dev/tools/dart-devtools) untuk melihat waktu CPU dan alokasi, bukan menyimpulkan performa aplikasi dari demo kecil.

**Latihan:** ganti seluruh pesanan dengan enam kode 1 dan kembalikan katalog awal. Kini pemindaian hanya memerlukan enam perbandingan. Jelaskan kapan menyimpan indeks tambahan tidak sepadan.
