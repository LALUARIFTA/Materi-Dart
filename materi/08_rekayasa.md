# 8. Algoritma dan rekayasa perangkat lunak

[Asinkron](07_asinkron.md) · [Daftar materi](../README.md) · [Berikutnya: integrasi dan proyek](09_proyek.md)

**Tujuan:** pilih struktur data berdasarkan pola akses, ukur biaya algoritma, lalu lindungi perilaku program dengan pengujian.

## 37 · Kompleksitas dan indeks

### Menghitung pekerjaan, bukan hanya melihat hasil akhir

Bayangkan kamu harus menemukan nomor paket yang pernah dipindai. Cara pertama adalah membaca ulang seluruh catatan lama setiap kali sebuah nomor datang. Cara kedua adalah membuat tempat khusus untuk menandai nomor yang sudah terlihat. **Algoritma** adalah cara menyelesaikan tugas; **struktur data** adalah cara menyimpan informasi yang dibutuhkan oleh cara itu.

Untuk empat nomor berbeda, cara pertama memerlukan nol perbandingan saat nomor pertama datang, satu saat nomor kedua, dua saat nomor ketiga, dan tiga saat nomor keempat. Totalnya `0 + 1 + 2 + 3 = 6`. Untuk delapan nomor berbeda, total menjadi 28. Data hanya dua kali lebih banyak, tetapi pekerjaan bertambah lebih dari empat kali.

Pada cara kedua kita bertanya “apakah nomor ini sudah ditandai?” sambil menambahkan nomor ke `Set`. Kita menukar sebagian ruang memori dengan berkurangnya kebutuhan membaca ulang data lama.

### Membaca contoh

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

### Cek pemahaman

Untuk `['B', 'A', 'A', 'B']`, kode mana yang dikembalikan? Berapa elemen yang sempat dibaca?

<details>
<summary>Buka jawaban dan alasannya</summary>

Hasilnya **A**, setelah membaca tiga elemen. Set mula-mula kosong, kemudian berisi B, lalu B dan A. Percobaan menambahkan A kedua menghasilkan `false`. `return` menghentikan seluruh fungsi, jadi B terakhir tidak perlu dibaca.

</details>

## 38 · Pengurutan dan pencarian biner

### Mencari harga dengan mengesampingkan separuh daftar

Saat membuka kamus, kamu tidak perlu membaca dari halaman pertama. Jika kata di tengah terlalu awal menurut abjad, seluruh bagian sebelumnya dapat diabaikan. Cara ini disebut **pencarian biner**. Ia hanya aman jika urutan daftar sudah sesuai dengan aturan pembanding.

Program di bawah mencari **batas bawah**: posisi pertama yang nilainya sama dengan atau lebih besar daripada target. Jadi untuk target 6000, harga 8000 tetap jawaban yang sah jika tidak ada harga lebih dekat di atasnya.

Baca `[kiri, kanan)` seperti pagar pembatas. Kurung siku berarti posisi `kiri` ikut diperiksa. Kurung biasa berarti posisi `kanan` tidak ikut. Pada daftar empat barang, rentang awal `[0, 4)` memuat indeks 0, 1, 2, dan 3. Nilai 4 adalah batas, bukan indeks barang yang bisa diambil. Ketika kedua pagar bertemu, tidak ada bagian tersisa untuk diperiksa.

### Membaca contoh

Pembeli ingin harga terendah yang **setidaknya** Rp5000. [Program pencarian](../contoh/38_pencarian_biner.dart) menyalin daftar dengan spread sebelum mengurutkannya. Operator cascade `..sort()` mengembalikan objek daftar untuk disimpan; `sort()` sendiri mengubah daftar dan mengembalikan `void`. Pembanding `a.compareTo(b)` memberikan urutan naik. Jangan mengandalkan urutan relatif dua elemen bernilai sama setelah `List.sort`.

Pencarian memakai selang setengah terbuka `[kiri, kanan)`. Semua posisi sebelum `kiri` sudah pasti terlalu murah. Semua posisi mulai `kanan` sudah memenuhi batas. Untuk daftar `[3000, 5000, 5000, 8000]` dan target 5000:

| Kiri | Kanan | Tengah | Langkah |
| ---: | ---: | ---: | --- |
| 0 | 4 | 2 | 5000 cukup, pindahkan kanan ke 2 |
| 0 | 2 | 1 | 5000 cukup, pindahkan kanan ke 1 |
| 0 | 1 | 0 | 3000 kurang, pindahkan kiri ke 1 |

Saat kedua batas bertemu, indeks 1 adalah jawaban pertama. Mengembalikan indeks 2 begitu menemukan kecocokan akan melewatkan duplikat sebelumnya. Pencarian membutuhkan O(log n) langkah pada daftar terurut dengan akses indeks konstan. Biaya pengurutan awal perlu dipertimbangkan jika hanya mencari sekali.

**Latihan:** uji target 6000 dan 9000. Hasilnya indeks 3 (Rp8000) dan 4 (tidak ada). Pada daftar kosong, hasilnya 0, sama dengan panjang daftar. Selalu periksa batas sebelum membaca elemen.

### Cek pemahaman

Mengapa cabang untuk harga yang terlalu kecil memakai `kiri = tengah + 1`, bukan `kiri = tengah`? Coba pikirkan satu harga `[3000]` dengan target 4000.

<details>
<summary>Buka jawaban dan alasannya</summary>

Mula-mula `kiri = 0`, `kanan = 1`, dan `tengah = 0`. Harga pada indeks 0 sudah pasti tidak cocok. Jika `kiri` tetap 0, perulangan akan mengulang keadaan yang sama tanpa akhir. Menambah satu memindahkan batas ke 1 dan pencarian selesai. Tidak perlu menjalankan versi yang macet.

</details>

## 39 · Rekursi, antrean, dan graf

### Menelusuri peta: masuk lebih dalam atau periksa sekitar?

Bayangkan kamu berdiri di pintu Toko. Ada petunjuk menuju Pangan dan Minuman. Dari Pangan, ada petunjuk lagi ke Roti dan Minuman. Peta semacam ini disebut **graf**. Satu tempat dapat dituju lewat beberapa jalur, jadi kita membutuhkan catatan tempat yang sudah dikunjungi.

Untuk memahami penelusuran melebar, bayangkan antrean tugas. Ambil tugas paling depan dan tambahkan tugas baru di belakang:

| Baru saja diproses | Antrean berikutnya |
| --- | --- |
| Belum ada | Toko |
| Toko | Pangan, Minuman |
| Pangan | Minuman, Roti |
| Minuman | Roti, Teh |

Saat memproses Pangan, Minuman tidak dimasukkan lagi karena sudah ditandai. Penelusuran mendalam bekerja berbeda: ia masuk ke cabang Pangan, menyelesaikan isinya, lalu kembali ke tugas yang tertunda. Teknik memanggil fungsi yang sama untuk cabang yang lebih kecil disebut **rekursi**.

### Membaca contoh

[Buka peta rak](../contoh/39_penelusuran.dart). Nama rak adalah **simpul**, hubungan antarrak adalah **sisi**, dan setiap nilai `Map` berisi tetangga yang bisa dicapai dalam satu langkah. Jalur dari Teh kembali ke Toko membuat siklus. Tanpa pelacakan kunjungan, program dapat berputar tanpa akhir.

- **DFS** menelusuri satu cabang sedalam mungkin. Fungsi rekursif memanggil dirinya untuk tetangga berikutnya. Kasus dasarnya adalah simpul yang sudah dilihat atau kehabisan tetangga. `yield*` meneruskan seluruh hasil anak.
- **BFS** memakai `Queue`: yang pertama masuk akan keluar pertama. Tandai simpul saat memasukkannya, bukan saat mengeluarkannya. Dua cabang bisa menunjuk simpul yang sama.

```text
Toko -> Pangan -> Roti -> Minuman -> Teh
Toko -> Pangan -> Minuman -> Roti -> Teh
```

Ini urutan kunjungan, bukan rute perjalanan tunggal. BFS mengunjungi tetangga terdekat dahulu sehingga cocok untuk mencari jumlah langkah minimum jika semua sisi berbobot sama. DFS rekursif bisa menghabiskan tumpukan pemanggilan pada rantai sangat dalam; gunakan tumpukan eksplisit untuk kasus itu. Dengan daftar tetangga dan set, biaya rata-rata keduanya O(V + E) untuk V simpul dan E sisi yang dijangkau.

**Latihan:** tambahkan `Teh` sebagai tetangga langsung terakhir Toko. Pada BFS, Teh kini muncul sebelum Roti dan tetap hanya sekali. Mengapa? Teh sudah tercatat saat Toko diproses.

### Cek pemahaman

Jika petunjuk dari Teh kembali ke Toko dihapus, apakah urutan keluaran dua penelusuran pada contoh ikut berubah?

<details>
<summary>Buka jawaban dan alasannya</summary>

Tidak. Dalam kedua cara, Toko sudah ditandai sebelum mencapai Teh. Petunjuk balik tersebut memang diperiksa, tetapi tidak menyebabkan kunjungan kedua. Perbedaannya baru berbahaya jika pencatatan kunjungan dihilangkan.

</details>

## 40 · Library, paket, dan alat Dart

### Memindahkan rumus tanpa kehilangan cara memakainya

Satu berkas cukup untuk mencoba rumus ongkir. Ketika rumus yang sama dibutuhkan di kasir, halaman pesanan, dan pengujian, menyalinnya ke tiga tempat membuat perubahan tarif sulit dijaga. Kita dapat menyimpan satu definisi, lalu membukanya untuk dipakai di tempat lain melalui `import`.

- **Library** menyediakan kumpulan nama seperti `ongkir` yang bisa digunakan oleh kode lain. Di latihan ini satu berkas mewakili satu library.
- **Paket** adalah satu proyek dengan nama dan konfigurasi sendiri. Berkas `pubspec.yaml` mencatat nama paket serta pustaka lain yang dibutuhkannya.
- **SDK** berisi alat untuk menjalankan, memformat, dan memeriksa kode. Terminal adalah tempat mengetik perintah alat tersebut, bukan tempat menempelkan isi fungsi Dart.

Mulailah dengan menekan **Run** di editor. Setelah paham rumusnya, ikuti bagian praktik lokal jika kamu memiliki SDK. Perintah seperti `dart create` tidak ditulis di dalam `main()`.

Rumus `(gram + 999) ~/ 1000` membulatkan berat positif ke kilogram tagihan berikutnya. Untuk 1000 g, hasilnya `1999 ~/ 1000 = 1`. Untuk 1001 g, hasilnya `2000 ~/ 1000 = 2`.

### Membaca contoh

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

### Cek pemahaman

Jika tarif berubah dari Rp6000 menjadi Rp7500 per kilogram, bagian mana yang harus diubah? Berapa ongkir untuk 2001 g?

<details>
<summary>Buka jawaban dan alasannya</summary>

Ubah tarif di fungsi `ongkir` pada `lib/tarif.dart`. Pengguna fungsi tidak perlu menyalin rumus baru. Berat 2001 g dikenakan tiga tarif, jadi **Rp22500**. Perbarui juga nilai harapan pengujian jika aturan tarif memang sengaja diubah.

</details>

## 41 · Uji unit dan kasus batas

### Mengapa contoh yang terlihat benar masih perlu diuji?

Bayangkan kamu memperbaiki tarif paket besar. Setelah itu, kamu perlu tahu apakah paket kecil masih dikenai tarif lama yang benar. **Uji unit** memeriksa satu bagian kecil, misalnya fungsi `ongkir`, dengan masukan serta hasil yang sudah ditentukan. Kamu bisa menjalankan pemeriksaan yang sama setiap selesai mengubah program.

Telusuri satu pasangan `(1001, 12000)` pada daftar `kasus`:

1. **Siapkan** masukan 1001 gram dan nilai harapan Rp12000. Hitung harapan dari aturan tarif, bukan dengan menyalin rumus program.
2. **Jalankan** `ongkir(1001)`. Nilai yang betul-betul dikembalikan disebut hasil aktual.
3. **Bandingkan** hasil aktual dengan harapan. Jika keduanya tidak sama, pesan kegagalan menyebutkan masukan dan kedua angka agar kamu bisa mencari sumber kesalahannya.

Menolak masukan yang tidak sah juga termasuk keberhasilan. Uji berat nol justru gagal jika fungsi mengembalikan angka biasa.

### Membaca contoh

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

### Cek pemahaman

Mengapa mencoba 500 g dan 700 g saja belum cukup untuk menemukan kesalahan pada pembulatan tepat satu kilogram?

<details>
<summary>Buka jawaban dan alasannya</summary>

Keduanya berada di tengah rentang tarif pertama. Rumus yang salah pada kelipatan 1000 masih bisa memberi hasil benar pada dua angka itu. Coba tiga tetangga batas: **999, 1000, dan 1001 gram**. Dua yang pertama harus satu tarif dan yang terakhir dua tarif.

</details>

## 42 · Debugging dan pengukuran

### Menemukan bagian yang menghabiskan pekerjaan

Sebelum mempercepat kode, jawab dua pertanyaan berbeda: “Apakah hitungannya benar?” dan “Berapa banyak pekerjaan yang dibutuhkan?” Menemukan penyebab hasil salah disebut **debugging**. Mengamati bagian yang menyerap waktu atau memori disebut **profiling**.

Ambil satu pesanan berkode 4. Pada katalog `[1, 2, 3, 4]`, cara pertama harus memeriksa 1, 2, 3, lalu 4. Saat bertemu `break`, program hanya keluar dari perulangan katalog. Ia tetap memproses pesanan berikutnya. Variabel `perbandingan` bertambah setiap kali ada kode yang diperiksa, termasuk yang tidak cocok.

Cara kedua menyiapkan `Map` sekali sehingga pencarian `indeks[4]` langsung meminta harga untuk kunci 4. Membuat tabel ini juga butuh pekerjaan. Kesimpulan yang adil harus memperhitungkan biaya persiapan dan seberapa sering tabel itu digunakan kembali.

### Membaca contoh

Kasir melakukan enam pencarian terhadap empat barang. Apakah `Map` pasti lebih cepat? [Program pengukuran](../contoh/42_profil.dart) membandingkan jumlah operasi terlebih dahulu, bukan menebak dari satu pembacaan jam.

1. Cocokkan hasil kedua versi: `2 + 4 + 4 + 1 + 4 + 2 = 17`, sehingga total Rp17000. Jika hasil berbeda, hentikan perbandingan kecepatan.
2. Versi pindai membandingkan kode 17 kali. Versi berindeks membuat 4 entri, lalu melakukan 6 pencarian. Satu pencarian hash tidak sama biayanya dengan satu perbandingan. Angka itu menjelaskan pola kerja, bukan rasio waktu.
3. Ubah urutan katalog menjadi `[4, 1, 2, 3]`. Banyaknya perbandingan turun menjadi 11, total tidak berubah. Ini menunjukkan distribusi permintaan juga memengaruhi biaya.

### Menyelidiki selisih hasil

Tambahkan kode 9 ke pesanan, lalu pasang *breakpoint* pada baris `hasil += ...` di IDE. Jalankan dalam mode debug dan periksa `id`, `indeks[id]`, serta `hasil` sebelum dan setelah langkah itu. Kedua algoritma mengabaikan kode yang tidak ada. Apakah itu kebijakan yang diinginkan? Jika tidak, tulis kasus uji yang meminta transaksi ditolak.

Untuk mengukur durasi gunakan `Stopwatch`, lakukan pemanasan, ulangi dengan masukan setara, dan pisahkan biaya pembuatan indeks dari pencarian. Jangan ikut mengukur `print`. Gunakan [DevTools](https://dart.dev/tools/dart-devtools) untuk melihat waktu CPU dan alokasi, bukan menyimpulkan performa aplikasi dari demo kecil.

**Latihan:** ganti seluruh pesanan dengan enam kode 1 dan kembalikan katalog awal. Kini pemindaian hanya memerlukan enam perbandingan. Jelaskan kapan menyimpan indeks tambahan tidak sepadan.

### Cek pemahaman

Hapus `break` pada salinan contoh dan gunakan katalog asli yang tidak mengandung kode ganda. Apa yang terjadi pada total dan jumlah perbandingan?

<details>
<summary>Buka jawaban dan alasannya</summary>

Total tetap **Rp17000** karena setiap kode cocok tepat sekali. Namun semua enam pesanan memeriksa empat posisi penuh sehingga terjadi **24 perbandingan**, bukan 17. Kasus ini menunjukkan bahwa dua program dengan hasil sama bisa melakukan jumlah pekerjaan berbeda.

</details>
