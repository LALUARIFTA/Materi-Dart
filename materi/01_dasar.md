# 1. Dari masukan ke keputusan

[Daftar materi](../README.md) · [Berikutnya: perulangan dan koleksi](02_pengolahan_data.md)

**Tujuan:** bedakan teks dari angka, hitung hasilnya, lalu pilih tindakan yang tepat. Jalankan contoh dari direktori utama, misalnya `dart run contoh/01_variabel.dart`.

## 01 · Variabel dan tipe data

### Program pertama

Dart adalah bahasa pemrograman. Flutter adalah salah satu kerangka kerja yang memakai Dart untuk membuat aplikasi. Di sini kita mulai dari program teks supaya alur perhitungannya mudah diamati.

Belum pernah menulis kode? Di editor di bawah, ganti seluruh contoh dengan tiga baris berikut. Tekan **Run**, lalu cari `Halo, Rani!` di hasilnya. Tekan **Kode awal** untuk mengembalikan program belanja.

```dart
void main() {
  print('Halo, Rani!'); // Ganti nama ini
}
```

- `main()` adalah titik mulai. Kurung kurawal `{ }` mengapit isi fungsi. Tanda `;` mengakhiri perintah `print`.
- Tanda kutip membedakan teks `'Rani'` dari nama variabel `Rani`. Dart membedakan huruf besar dan kecil: `Print` bukan `print`.
- `//` menandai komentar sampai akhir baris. Untuk beberapa baris, apit catatan dengan `/*` dan `*/`.
- Hapus `;` dan jalankan lagi. Di **Problems**, baca pesan paling awal dan periksa baris itu serta baris sebelumnya. Pasang kembali `;` sebelum melanjutkan.

### Membaca algoritma

Algoritma adalah urutan langkah untuk mencapai hasil. Untuk program belanja, pisahkan **masukan** (harga dan jumlah awal), **proses** (tambah satu barang, kalikan, bandingkan dengan ambang bonus), dan **keluaran** (jumlah, subtotal, status bonus). Di editor, `belanja(5000, 2)` mengirim kedua angka ke fungsi `belanja`. Ubah angka kedua menjadi `1`, bukan angka di baris `print`, untuk mencoba masukan lain.

[Buka program penghitung belanja](../contoh/01_variabel.dart). Sebelum menjalankannya, tebak berapa barang yang dibayar. Perhatikan posisi `jumlah++` terhadap perhitungan subtotal.

Dart mulai menjalankan program dari `main()`. `void` berarti pemanggil tidak menerima nilai hasil. `print()` menampilkan nilai dan mengakhiri baris. Di dalam string, gunakan `$produk` untuk satu variabel dan `${harga * jumlah}` untuk ekspresi.

| Pilihan | Kapan digunakan | Contoh di kasir |
| --- | --- | --- |
| `String` | Teks, termasuk kode yang diawali nol | `'Sampo'` |
| `int` | Bilangan bulat | `5000` rupiah |
| `double` | Bilangan pecahan | Hasil `15000 / 3` adalah `5000.0` |
| `bool` | Benar atau salah | `subtotal >= 15000` |

`var jumlah = 2` membuat Dart menyimpulkan tipe `int`. Nilainya boleh berubah, tipenya tidak bebas berganti menjadi `String`. `final` mengizinkan satu kali pengisian, termasuk hasil hitung saat program berjalan. `const` memerlukan nilai konstan yang sudah diketahui saat kompilasi.

**Coba:** pindahkan `jumlah++` ke bawah perhitungan `subtotal`. Mengapa subtotal tetap Rp10000 walaupun layar menunjukkan tiga buah? `subtotal` menyimpan hasil saat baris itu dijalankan, bukan rumus yang otomatis dihitung ulang. Kembalikan urutannya sebelum lanjut.

## 02 · Terminal dan null safety

Di editor web, jalankan `sapa("Rani")`, lalu coba `sapa("   ")`. Teks di dalam kurung adalah **argumen**, yaitu nilai yang kita kirim. Di tab **Kode terminal**, program membaca nilai itu dari papan ketik. Jika memakai **Muat versi terminal ke editor**, ubah daftar `masukan` di baris atas: `[""]` berarti satu baris kosong, sedangkan `[]` berarti tidak ada baris sama sekali.

[Buka program sapaan](../contoh/02_input.dart). `stdout.write()` membiarkan kursor pada baris pertanyaan. `stdin.readLineSync()` menunggu satu baris dan menghasilkan `String?`: teks **atau** `null` jika tidak ada baris lagi.

| Masukan | Setelah `trim()` | Hasil |
| --- | --- | --- |
| `  Rani  ` | `Rani` | `Selamat datang, Rani!` |
| Hanya spasi lalu Enter | String kosong | `Selamat datang, Tamu!` |
| Akhir masukan (EOF) | Tidak diproses | `Input berakhir.` |

Setelah `if (baris == null) return;`, Dart tahu bahwa `baris` adalah `String`. Operator `kondisi ? nilaiBenar : nilaiSalah` kemudian memilih sapaan. Jangan pakai `baris!` untuk menebak bahwa masukan selalu tersedia.

**Coba:** ubah sapaan pengganti menjadi `Pelanggan`. Uji dengan Enter saja dan dengan nama sendiri. Hanya hasil pertama yang berubah.

## 03 · Aritmatika dan konversi

**Urutan operasi:** `2 + 3 * 4` menghasilkan 14 karena perkalian didahulukan. `(2 + 3) * 4` menghasilkan 20. Untuk mengujinya, sisipkan `print((2 + 3) * 4);` di dalam `main()`. `jumlah += 2` adalah bentuk ringkas dari `jumlah = jumlah + 2`. Gunakan `++` atau `--` sebagai perintah tersendiri saat menambah atau mengurangi satu.

[Buka kalkulator](../contoh/03_aritmatika.dart). Masukkan `7`, lalu `2` pada baris berikutnya. Jika tetap berupa teks, `'7' + '2'` menjadi `'72'`. `double.tryParse()` mengubah teks menjadi angka atau menghasilkan `null` bila konversi gagal. `?? ''` menyediakan teks kosong jika input berakhir. Pemeriksaan `isFinite` juga menolak `NaN` dan `Infinity`.

| Ekspresi | Hasil | Makna |
| --- | ---: | --- |
| `7 + 2` | 9 | Penjumlahan |
| `7 - 2` | 5 | Pengurangan |
| `7 * 2` | 14 | Perkalian |
| `7 / 2` | 3.5 | Pembagian |
| `7 ~/ 2` | 3 | Pembagian dengan bagian pecahan dipotong ke arah nol |
| `7 % 2` | 1 | Modulo |

Program memakai `double`, sehingga hasil bulat juga dapat tampil dengan `.0`. Untuk uang rupiah utuh, kita akan memakai `int` di [proyek kasir](03_praktikum.md).

**Coba:** bagi 17 permen kepada 5 orang. Tambahkan `print(a ~/ b);` setelah pemeriksaan pembagi nol. Tiap orang mendapat 3 permen dan tersisa 2. Uji lagi dengan `b = 0`: hanya penjumlahan, pengurangan, dan perkalian yang dihitung.

## 04 · Logika dan perbandingan

[Buka tabel kebenaran](../contoh/04_logika.dart). Anggap `a` berarti kartu anggota aktif dan `b` berarti belanja memenuhi batas promo. Dua perulangan di program hanya bertugas mencoba semua pasangan.

- `a && b`: kedua syarat wajib benar. Hanya satu pasangan yang lolos.
- `a || b`: minimal satu syarat benar. Tiga pasangan lolos.
- `!a`: membalik nilai `a`, apa pun nilai `b`.

`=` mengisi variabel, sedangkan `==` membandingkan dua nilai. `!=`, `<`, `<=`, `>` dan `>=` juga menghasilkan `bool`. Pada `nilai == null || nilai < 0`, Dart tidak mengevaluasi bagian kanan jika bagian kiri sudah benar. Pada `&&`, bagian kanan dilewati bila bagian kiri salah.

**Coba:** tulis syarat promo untuk pembeli bukan anggota yang memenuhi batas belanja. Jawabannya `!a && b`; hanya pasangan `false, true` yang lolos.

## 05 · Percabangan berdasarkan rentang

Ada tiga jenis kegagalan yang perlu dibedakan: **sintaks atau tipe** membuat program gagal dikompilasi, **kesalahan saat berjalan** menghentikan program yang sudah mulai, dan **kesalahan logika** menghasilkan jawaban yang salah tanpa pesan apa pun. Misalnya, menulis `nilai > 90` alih-alih `nilai >= 90` tetap sah secara sintaks. Kasus uji 90 yang mengungkap kesalahannya.

[Buka program grade](../contoh/05_grade.dart). Jalankan `dart run contoh/05_grade.dart`, masukkan `85`. Kondisi `>= 90` salah, `>= 80` benar, sehingga hasilnya `Grade: A`. Cabang berikutnya tidak dijalankan meskipun `85 >= 70` juga benar.

| Nilai | 0–19 | 20–29 | 30–39 | 40–49 | 50–59 | 60–69 | 70–79 | 80–89 | 90–100 |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Grade | F | E | D | C | C+ | B | B+ | A | A+ |

**Coba:** uji `89`, `90`, `100`, `101` dan `abc`. Tiga yang pertama menghasilkan A, A+, A+. Dua sisanya ditolak, bukan diberi F. Menguji tepat di sebelah batas membantu menemukan kesalahan `>` versus `>=`.

## 06 · Memilih satu dari beberapa menu

[Buka menu kasir](../contoh/06_switch.dart). Berbeda dengan rentang grade, kode menu cocok dibandingkan dengan nilai tertentu. Di Dart 3, `switch` dapat menghasilkan nilai yang langsung disimpan ke `pesan`. Pola pertama yang cocok dipakai. `_` mencakup pilihan yang belum ditangani.

`stdin.readLineSync()?.trim()` hanya memanggil `trim()` jika ada teks. Akibatnya, Enter kosong masuk ke `_`, sedangkan akhir masukan masuk ke `null`.

**Latihan bab:** tambahkan pilihan `'3' => 'Lihat stok.',` sebelum `_` dan perbarui teks menu. Pastikan `3` menampilkan stok, `0` tetap keluar, dan `9` tetap ditolak. Program ini membaca satu pilihan per eksekusi; di bab berikutnya kita belajar mengulang pekerjaan.
