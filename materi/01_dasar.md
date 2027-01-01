# 1. Dari masukan ke keputusan

[Daftar materi](../README.md) · [Berikutnya: perulangan dan koleksi](02_pengolahan_data.md)

**Tujuan:** bedakan teks dari angka, hitung hasilnya, lalu pilih tindakan yang tepat. Jalankan contoh dari direktori utama, misalnya `dart run contoh/01_variabel.dart`.

## 01 · Variabel dan tipe data

### Bagaimana komputer menghitung belanja?

Misalkan satu botol sampo berharga Rp5000. Di keranjang sudah ada dua botol, lalu kamu menambahkan satu lagi. Kamu mungkin langsung menjawab “Rp15000”. Komputer perlu diberi tahu **angka mana yang disimpan, apa yang berubah, dan kapan total dihitung**.

Variabel adalah nama yang kita pakai untuk menyebut sebuah nilai. Bayangkan satu baris catatan kasir. Di sebelah kiri ada nama catatan, di sebelah kanan ada isinya. Tipe data menentukan jenis nilai yang boleh diisikan.

| Perintah | Baca dengan kata-kata | Keadaan setelah baris ini |
| --- | --- | --- |
| `var jumlah = 2;` | Simpan dua sebagai jumlah awal | `jumlah` bernilai 2 |
| `jumlah++;` | Tambah jumlah sebanyak satu | `jumlah` kini 3 |
| `final total = 5000 * jumlah;` | Kalikan harga dengan jumlah sekarang | `total` bernilai 15000 |

Tanda `=` berarti **simpan hasil di sebelah kanan ke nama di sebelah kiri**. Itulah sebabnya `jumlah = jumlah + 1;` masuk akal di program: baca nilai lama, tambah satu, lalu simpan nilai baru.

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

**Coba:** gunakan nilai awal `belanja(5000, 2)`. Pindahkan `jumlah++` tepat ke bawah `final total = harga * jumlah;`. Mengapa subtotal tetap Rp10000 walaupun layar menunjukkan tiga buah? Variabel `total` menyimpan hasil saat baris itu dijalankan, bukan rumus yang otomatis dihitung ulang. Kembalikan urutannya sebelum lanjut.

### Cek pemahaman

Di editor, ubah pemanggilan menjadi `belanja(4000, 3);`. Sebelum menekan **Run**, berapa jumlah akhir, subtotal, dan status bonus?

<details>
<summary>Buka jawaban dan alasannya</summary>

Jumlah akhir **4**, subtotal **Rp16000**, dan `Bonus: true`. Nilai awal 3 bertambah satu. Hasil `4000 × 4` melewati batas Rp15000. Jika jawabanmu Rp12000, periksa lagi posisi `jumlah++` sebelum perkalian.

</details>

## 02 · Terminal dan null safety

### Nama kosong dan tidak ada jawaban itu berbeda

Bayangkan kamu membagikan formulir. Ada orang yang mengembalikan formulir dengan nama “Rani”, ada yang mengembalikannya tanpa mengisi nama, dan ada yang sama sekali tidak mengembalikan formulir. Ketiganya perlu ditangani dengan cara berbeda.

- `'Rani'` adalah teks berisi empat huruf.
- `''` adalah teks yang ada, tetapi panjangnya nol. Dua tanda kutipnya hanya pembatas, bukan bagian dari isi.
- `null` berarti tidak ada nilai. Kita tidak bisa meminta panjang teks dari sesuatu yang tidak ada.

**Null safety** berarti Dart membantu memeriksa kemungkinan terakhir sebelum program dijalankan. `String` mengharuskan ada teks. Menambahkan `?` pada tipe, menjadi `String?`, mengizinkan tidak adanya nilai. Pertanyaan pertama untuk tipe ini adalah “ada nilainya?”; baru setelah itu kita menanyakan “apakah teksnya kosong?”.

### Membaca contoh

Di editor web, jalankan `sapa("Rani")`, lalu coba `sapa("   ")`. Teks di dalam kurung adalah **argumen**, yaitu nilai yang kita kirim. Di tab **Kode terminal**, program membaca nilai itu dari papan ketik. Jika memakai **Muat versi terminal ke editor**, ubah daftar `masukan` di baris atas: `[""]` berarti satu baris kosong, sedangkan `[]` berarti tidak ada baris sama sekali.

[Buka program sapaan](../contoh/02_input.dart). `stdout.write()` membiarkan kursor pada baris pertanyaan. `stdin.readLineSync()` menunggu satu baris dan menghasilkan `String?`: teks **atau** `null` jika tidak ada baris lagi.

| Masukan | Setelah `trim()` | Hasil |
| --- | --- | --- |
| `  Rani  ` | `Rani` | `Selamat datang, Rani!` |
| Hanya spasi lalu Enter | String kosong | `Selamat datang, Tamu!` |
| Akhir masukan (EOF) | Tidak diproses | `Input berakhir.` |

Setelah `if (baris == null) return;`, Dart tahu bahwa `baris` adalah `String`. Operator `kondisi ? nilaiBenar : nilaiSalah` kemudian memilih sapaan. Jangan pakai `baris!` untuk menebak bahwa masukan selalu tersedia.

**Coba:** ubah sapaan pengganti menjadi `Pelanggan`. Uji dengan Enter saja dan dengan nama sendiri. Hanya hasil pertama yang berubah.

### Cek pemahaman

Bandingkan `sapa("  0  ");` dengan `sapa("   ");`. Apakah keduanya akan menyapa Tamu?

<details>
<summary>Buka jawaban dan alasannya</summary>

Tidak. `trim()` membuang spasi di kedua ujung, bukan angka di tengah. Masukan pertama menyisakan teks `0`, sehingga hasilnya `Selamat datang, 0!`. Hanya masukan kedua yang menjadi string kosong dan menghasilkan `Selamat datang, Tamu!`.

</details>

## 03 · Aritmatika dan konversi

### Mengapa 7 ditambah 2 bisa menjadi 72?

Tombol angka di papan ketik mengirim **teks**. Tulisan harga pada label dan bilangan untuk menghitung harga tampak sama bagi mata kita, tetapi Dart membedakannya. Perhatikan tanda kutip: `7` adalah bilangan; `'7'` adalah teks satu karakter. Makna `+` mengikuti jenis nilai yang dipakai.

1. Untuk `'7' + '2'`, kedua potongan teks ditempel. Hasilnya `'72'`.
2. Untuk `7 + 2`, dua bilangan dijumlahkan. Hasilnya `9`.
3. Untuk `'7' + 2`, Dart tidak memilih salah satunya secara otomatis. Ubah teks ke angka jika ingin menjumlahkan, atau ubah angka ke teks jika ingin menggabungkan tulisan.

**Di editor web**, `hitung(7, 2)` sudah menerima angka. **Pada contoh terminal**, teks harus dikonversi dahulu. `tryParse` memberi kesempatan menolak input keliru tanpa menghentikan program secara mendadak.

### Membaca contoh

**Urutan operasi:** `2 + 3 * 4` menghasilkan 14 karena perkalian didahulukan. `(2 + 3) * 4` menghasilkan 20. Untuk mengujinya, sisipkan `print((2 + 3) * 4);` di dalam `main()`. `jumlah += 2` adalah bentuk ringkas dari `jumlah = jumlah + 2`. Gunakan `++` atau `--` sebagai perintah tersendiri saat menambah atau mengurangi satu.

[Buka kalkulator](../contoh/03_aritmatika.dart). Pada versi terminal, masukkan `7`, lalu `2` pada baris berikutnya. Jika tetap berupa teks, `'7' + '2'` menjadi `'72'`. `double.tryParse()` mengubah teks menjadi angka atau menghasilkan `null` bila konversi gagal. `?? ''` menyediakan teks kosong jika input berakhir. Pemeriksaan `isFinite` juga menolak `NaN` dan `Infinity`.

| Ekspresi | Hasil | Makna |
| --- | ---: | --- |
| `7 + 2` | 9 | Penjumlahan |
| `7 - 2` | 5 | Pengurangan |
| `7 * 2` | 14 | Perkalian |
| `7 / 2` | 3.5 | Pembagian |
| `7 ~/ 2` | 3 | Pembagian dengan bagian pecahan dipotong ke arah nol |
| `7 % 2` | 1 | Modulo |

Program memakai `double`, sehingga hasil bulat juga dapat tampil dengan `.0`. Untuk uang rupiah utuh, kita akan memakai `int` di [proyek kasir](03_praktikum.md).

**Coba:** bagi 17 permen kepada 5 orang. Di editor, panggil `hitung(17, 5);` dan tambahkan `print(a ~/ b);` tepat sebelum baris yang mencetak hasil bagi di dalam fungsi `hitung`. Tiap orang mendapat 3 permen dan tersisa 2. Uji lagi dengan `hitung(17, 0);`: hanya penjumlahan, pengurangan, dan perkalian yang dihitung karena fungsi berhenti lebih awal.

### Cek pemahaman

Jika 23 roti dikemas ke dalam kotak berkapasitas 5, berapa kotak yang benar-benar penuh dan berapa roti tersisa? Apa bedanya dengan `23 / 5`?

<details>
<summary>Buka jawaban dan alasannya</summary>

`23 ~/ 5` menghasilkan **4** kotak penuh, sedangkan `23 % 5` menghasilkan **3** roti sisa. Periksa dengan `4 × 5 + 3 = 23`. Nilai `23 / 5` adalah `4.6`; angka itu tidak langsung menjawab berapa kotak yang penuh.

</details>

## 04 · Logika dan perbandingan

### Menerjemahkan aturan promo menjadi benar atau salah

Sebuah toko memberikan promo jika pembeli **anggota dan** belanjanya minimal Rp15000. Kata “dan” menentukan apakah satu syarat saja cukup. Supaya tidak bingung, beri nama pada setiap pertanyaan yang jawabannya hanya ya atau tidak.

| Pertanyaan | Contoh perhitungan | Hasil |
| --- | --- | --- |
| Apakah pembeli anggota? | `a = true` | Ya |
| Apakah nominal memenuhi batas? | `b = 12000 >= 15000` | Tidak |
| Apakah keduanya terpenuhi? | `a && b` | Tidak |
| Bagaimana jika syaratnya salah satu saja? | `a \|\| b` | Ya |

Di editor, `logika(true, false)` mengirim dua jawaban pertama. `true` dan `false` tidak memakai tanda kutip. Jika ditulis `'false'`, nilainya menjadi teks dan tidak bisa langsung dipakai sebagai syarat `if`.

### Membaca contoh

[Buka tabel kebenaran](../contoh/04_logika.dart). Anggap `a` berarti kartu anggota aktif dan `b` berarti belanja memenuhi batas promo. Versi terminal mencoba seluruh pasangan, sedangkan di editor kamu bisa mengganti satu pasangan setiap kali menjalankan program.

- `a && b`: kedua syarat wajib benar. Hanya satu pasangan yang lolos.
- `a || b`: minimal satu syarat benar. Tiga pasangan lolos.
- `!a`: membalik nilai `a`, apa pun nilai `b`.

`=` mengisi variabel, sedangkan `==` membandingkan dua nilai. `!=`, `<`, `<=`, `>` dan `>=` juga menghasilkan `bool`. Pada `nilai == null || nilai < 0`, Dart tidak mengevaluasi bagian kanan jika bagian kiri sudah benar. Pada `&&`, bagian kanan dilewati bila bagian kiri salah.

**Coba:** tulis syarat promo untuk pembeli bukan anggota yang memenuhi batas belanja. Jawabannya `!a && b`; hanya pasangan `false, true` yang lolos.

### Cek pemahaman

Ubah contoh menjadi `logika(false, false);`. Apakah `!a` juga `false` karena kedua masukan salah?

<details>
<summary>Buka jawaban dan alasannya</summary>

Tidak. `!a` hanya membalik masukan pertama. Hasilnya `true`, sementara `a && b` dan `a || b` sama-sama `false`. Tanda `!` di depan variabel bukan berarti “salah”; artinya **balik nilai saat ini**.

</details>

## 05 · Percabangan berdasarkan rentang

### Bagaimana program memilih satu nilai huruf?

Bayangkan guru memeriksa lembar nilai dari kategori tertinggi ke terendah. Setiap baris adalah pertanyaan. Jawaban “tidak” berarti lanjut memeriksa; jawaban “ya” berarti gunakan kategori tersebut dan hentikan rangkaian pemeriksaan.

Untuk `tentukanGrade(75)`, ikuti jejak berikut tanpa menjalankan kode dahulu:

1. `75 >= 90` salah. Lewati isi blok `if`.
2. `75 >= 80` juga salah. Lanjut ke `else if` berikutnya.
3. `75 >= 70` benar. Cetak `Grade: B+`. Cabang untuk nilai 60 dan seterusnya dilewati.

Mengapa tidak perlu menuliskan `nilai < 80` lagi? Kita hanya sampai ke langkah ketiga jika pemeriksaan 80 tadi gagal. Jika semua syarat ditulis sebagai `if` yang berdiri sendiri, satu nilai bisa lolos beberapa pemeriksaan dan mencetak banyak grade. `else` adalah pilihan terakhir saat tidak ada kondisi sebelumnya yang cocok.

### Membaca contoh

Ada tiga jenis kegagalan yang perlu dibedakan: **sintaks atau tipe** membuat program gagal dikompilasi, **kesalahan saat berjalan** menghentikan program yang sudah mulai, dan **kesalahan logika** menghasilkan jawaban yang salah tanpa pesan apa pun. Misalnya, menulis `nilai > 90` alih-alih `nilai >= 90` tetap sah secara sintaks. Kasus uji 90 yang mengungkap kesalahannya.

[Buka program grade](../contoh/05_grade.dart). Di editor, ubah angka dalam `tentukanGrade(85)`. Untuk mencoba validasi input, jalankan `dart run contoh/05_grade.dart` di terminal dan masukkan `85`. Kondisi `>= 90` salah, `>= 80` benar, sehingga hasilnya `Grade: A`. Cabang berikutnya tidak dijalankan meskipun `85 >= 70` juga benar.

| Nilai | 0–19 | 20–29 | 30–39 | 40–49 | 50–59 | 60–69 | 70–79 | 80–89 | 90–100 |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Grade | F | E | D | C | C+ | B | B+ | A | A+ |

**Coba:** uji `89`, `90`, `100`, `101` dan `abc`. Tiga yang pertama menghasilkan A, A+, A+. Dua sisanya ditolak, bukan diberi F. Menguji tepat di sebelah batas membantu menemukan kesalahan `>` versus `>=`.

### Cek pemahaman

Pindahkan syarat `nilai >= 80` beserta hasilnya ke atas syarat `nilai >= 90`. Apa masalahnya untuk nilai 95?

<details>
<summary>Buka jawaban dan alasannya</summary>

Nilai 95 langsung memenuhi syarat 80 sehingga mendapat **A**, bukan A+. Setelah cabang pertama cocok, cabang berikutnya tidak diperiksa. Untuk rentang yang saling mencakup seperti ini, periksa batas tertinggi dahulu.

</details>

## 06 · Memilih satu dari beberapa menu

### Memilih menu dengan satu kode

Saat kasir menekan tombol 2, program harus memilih tindakan “bayar”. Kita tidak sedang menilai apakah 2 lebih besar daripada 1. Kita hanya perlu mencocokkan satu kode dengan salah satu pilihan, seperti mencari nomor di daftar menu.

Baca cabang `'2' => 'Siapkan uang tunai.',` dari kiri ke kanan. Di kiri ada **pola** yang diuji. Di kanan ada **nilai hasil** bila cocok. Tanda `=>` memisahkan keduanya. Koma mengakhiri pilihan itu. Nilai hasil disimpan ke `pesan`; baris `print(pesan)` yang menampilkannya.

Di contoh ini kode menu berupa teks. Itu sebabnya pemanggilan ditulis `menu("2")`, bukan `menu(2)`. Pemanggilan kedua mengirim `int` ke fungsi yang meminta `String`.

### Membaca contoh

[Buka menu kasir](../contoh/06_switch.dart). Berbeda dengan rentang grade, kode menu cocok dibandingkan dengan nilai tertentu. Di Dart 3, `switch` dapat menghasilkan nilai yang langsung disimpan ke `pesan`. Pola pertama yang cocok dipakai. `_` mencakup pilihan yang belum ditangani.

Pada versi terminal, `stdin.readLineSync()?.trim()` hanya memanggil `trim()` jika ada teks. Akibatnya, Enter kosong masuk ke `_`, sedangkan akhir masukan masuk ke `null`.

**Latihan bab:** tambahkan pilihan `'3' => 'Lihat stok.',` sebelum `_` dan perbarui teks menu. Pastikan `3` menampilkan stok, `0` tetap keluar, dan `9` tetap ditolak. Program ini membaca satu pilihan per eksekusi; di bab berikutnya kita belajar mengulang pekerjaan.

### Cek pemahaman

Jalankan `menu(" 2 ");` lalu `menu("02");`. Keduanya terlihat seperti angka dua. Apakah hasilnya sama?

<details>
<summary>Buka jawaban dan alasannya</summary>

Tidak. `trim()` menghapus spasi pada `" 2 "` sehingga cocok dengan `"2"`. Nol pada `"02"` tetap ada karena bukan spasi. Pola `"2"` tidak cocok dan cabang `_` menghasilkan `Menu tidak tersedia.`

</details>
