# 5. Fungsi, koleksi, dan tipe lanjutan

[Dart lanjutan](04_lanjutan.md) · [Objek](06_objek.md) · [Daftar materi](../README.md)

**Tujuan:** olah teks pelanggan dengan aman, jadikan fungsi sebagai data, susun pipeline koleksi yang malas, manfaatkan fitur koleksi modern, batasi tipe generik, dan tambah perilaku lewat extension. Sepanjang bab kita menetap di warung yang sama: katalog sampo dan teh, kode produk, kupon diskon, serta struk belanja.

## 18 · String, regex, dan Unicode

### Memecah kode produk menjadi aturan kecil

Kamu tidak perlu menghafal seluruh pola sekaligus. Tulis dulu bentuk yang diterima toko dalam bahasa sehari-hari: **dua huruf besar, satu tanda hubung, tiga digit**. Ekspresi reguler atau *regex* adalah cara menuliskan aturan bentuk teks itu agar dapat diperiksa komputer.

| Bagian pola | Artinya | Contoh yang cocok |
| --- | --- | --- |
| `^` | Mulai dari awal teks | Tidak boleh ada awalan tambahan |
| `[A-Z]{2}` | Ambil tepat dua huruf kapital A sampai Z | `SA` |
| `-` | Harus ada tanda hubung | `-` |
| `\d{3}` | Harus ada tepat tiga digit | `101` |
| `$` | Sampai di akhir teks | Tidak ada karakter tersisa |

Baca `SA-101` dari kiri ke kanan sambil menunjuk tiap bagian pola. Untuk `SA-1010`, pemeriksaan gagal di akhir karena masih ada satu angka yang belum terpakai. `hasMatch` memeriksa, bukan memperbaiki, teks masukan.

### Membaca contoh

[Buka validasi kode produk](../contoh/18_str_teks.dart). Sebuah kode sah jika terdiri dari dua huruf kapital, tanda hubung, lalu tepat tiga angka. Bagaimana membedakan `SA-101` dan `sa-101`? Gunakan ekspresi reguler untuk mencocokkan pola, lalu interpolasi untuk menampilkan hasilnya.

Interpolasi `$kode` menyisipkan variabel langsung ke dalam string. Untuk ekspresi seperti pemanggilan fungsi, wajib pakai kurung kurawal: `${sah(kode)}`. Menulis `$sah(kode)` hanya menyisipkan representasi fungsi, lalu `(kode)` dicetak apa adanya. Kesalahan ini licik karena program tetap berjalan, hanya keluarannya salah.

Pola ditulis sebagai string mentah: `r'^[A-Z]{2}-\d{3}$'`. Awalan `r` mempertahankan garis miring terbalik dalam `\d` dan tidak memproses interpolasi. `RegExp.hasMatch` cukup untuk validasi karena kita hanya perlu jawaban benar/salah. Tanda `^` dan `$` menjamin seluruh kode cocok, bukan sebagiannya saja: `SB-0042` ditolak karena angkanya empat, `SA-10` ditolak karena kurang.

Dart menyimpan string sebagai unit kode UTF-16. Huruf `𠮷` terdiri dari dua unit kode tetapi satu titik kode Unicode (*rune*). Karena itu `'Teh 𠮷'.length` bernilai 6, sedangkan jumlah rune adalah 5. Satu karakter yang dilihat pengguna bahkan bisa terdiri dari beberapa rune, misalnya huruf dan aksen gabungan.

**Coba:** ubah pola menjadi `r'^[A-Z]{2}-\d{3,4}$'`. Sekarang keluar `SB-0042 sah: true`, sementara `SA-10` tetap false karena hanya dua digit.

### Cek pemahaman

Tambahkan `AB-007` dan `AB-7` ke daftar `kandidat`. Mana yang diterima? Mengapa kode disimpan sebagai teks?

<details>
<summary>Buka jawaban dan alasannya</summary>

`AB-007` diterima karena bagian akhirnya tepat tiga digit. `AB-7` hanya punya satu digit. Mengubah `007` menjadi bilangan 7 akan menghilangkan dua nol yang punya arti dalam format kode produk.

</details>

## 19 · Fungsi dan closure

### Mengirim aturan, bukan langsung mengirim hasil

Bayangkan dua pelanggan membawa kupon berbeda: satu mendapat potongan tetap, satu lagi mendapat potongan berdasarkan persentase. Langkah mencetak struk tetap sama. Yang berubah hanya **cara menghitung potongan**. Dart mengizinkan sebuah fungsi menjadi nilai yang dikirim kepada fungsi lain.

Bedakan tiga penulisan ini:

- `flat` menunjuk fungsi yang belum dijalankan. Kita dapat menyimpannya di dalam daftar.
- `flat(150000)` menjalankan fungsi sekarang dan menghasilkan angka `10000`.
- `cetak('Sampo 3x', 150000, flat)` menyerahkan fungsi itu kepada `cetak`. Saat membutuhkan angka potongan, `cetak` memanggil `aturan(total)`. Fungsi yang diserahkan untuk dipanggil oleh penerima disebut **callback**.

Ada juga fungsi yang membuat fungsi lain. `bertingkat(120000)` menghasilkan aturan dengan ambang Rp120000. Meski pemanggilan pembuatnya sudah selesai, aturan itu masih bisa memakai `batas`. Itulah contoh **closure**.

### Membaca contoh

[Buka aturan diskon](../contoh/19_fungsi_closure.dart). Tiap kupon warung punya rumus potongan berbeda. Alih-alih if-else panjang, simpan rumus sebagai nilai: `typedef Diskon = int Function(int total);` menyatakan tipe fungsi. Fungsi `flat`, `persen`, dan hasil `bertingkat` semuanya bertipe itu, sehingga bisa dikumpulkan dalam satu daftar dan dikirim ke `cetak` sebagai callback.

`bertingkat(120000)` memperlihatkan closure: fungsi di dalam fungsi yang "membawa" variabel `batas` dari lingkungannya. Closure tidak menyalin nilai; ia membaca variabel terkini. Ini terlihat pada kupon yang membaca variabel `bonus` bernilai awal 2000, lalu variabel itu diubah menjadi 3000 sebelum kupon dipanggil. Hasilnya potongan Rp3000, bukan Rp2000.

| Kupon | Dipanggil dengan Rp150000 | Bayar |
| --- | --- | --- |
| flat | potongan Rp10000 | Rp140000 |
| persen | potongan Rp15000 | Rp135000 |
| bertingkat(120000) | potongan Rp5000 | Rp145000 |

Kesalahan umum: mengirim fungsi dengan tanda tangan berbeda, misalnya `int Function(String)`, sehingga analisis menolaknya — tipe fungsi memang ada untuk menangkap ini sebelum program berjalan. Kesalahan lain: menyangka closure menyimpan salinan nilai, padahal yang tersimpan adalah akses ke variabel itu.

**Coba:** buat kupon gabungan `(total) => flat(total) + persen(total)` dan cetak dengan Rp150000. Jawaban: bayar Rp125000 karena potongan Rp10000 dan Rp15000 berkurang sekaligus.

### Cek pemahaman

Ganti `bertingkat(120000)` menjadi `bertingkat(160000)` tanpa mengubah total belanja Rp150000. Baris mana yang berubah?

<details>
<summary>Buka jawaban dan alasannya</summary>

Hanya hasil kupon bertingkat. Belanja Rp150000 belum mencapai ambang Rp160000, jadi potongannya nol dan jumlah bayar tetap **Rp150000**. Aturan `flat` dan `persen` tidak membaca batas tersebut.

</details>

## 20 · Pipeline Iterable yang malas

### Menelusuri satu harga dari awal sampai akhir

`Iterable` adalah sesuatu yang nilainya bisa kita baca satu per satu. Bayangkan harga berjalan melewati tiga meja. Meja `map` mengubah nilai. Meja `where` memilih nilai yang boleh lewat. Meja `fold` menggabungkan nilai yang lolos menjadi satu hasil. Rangkaian ini sering disebut *pipeline*.

| Masuk | Sesudah `beriBonus` | Apakah `h > 3000`? | Jumlah sementara |
| ---: | ---: | --- | ---: |
| 6000 | 5000 | Ya | 5000 |
| 3000 | 3000 | Tidak | 5000 |
| 7000 | 6000 | Ya | 11000 |

`(h) => h > 3000` adalah fungsi kecil tanpa nama. Ia menerima satu harga dan mengembalikan benar atau salah. Perhatikan bahwa `where` melihat **harga setelah diubah**, bukan nilai awal. Harga 3000 ditolak karena tanda `>` tidak mencakup nilai yang sama.

### Membaca contoh

[Buka pipeline bonus](../contoh/20_iterable_pipeline.dart). `map` dan `where` tidak segera bekerja. Keduanya mengembalikan `Iterable` yang baru menghitung saat ditelusuri. Karena itu baris pertama keluaran menunjukkan fungsi dipanggil 0 kali: pipeline sudah dibangun, belum ada data mengalir. Baru ketika `fold` meminta satu per satu, `beriBonus` dipanggil tiga kali dan pembanding `where` dipanggil untuk tiap hasilnya.

Perhitungan yang ditunda ini menghemat kerja saat kamu mengambil sebagian saja (`take`, `first`), tetapi menipu ketika pipeline ditelusuri dua kali: seluruh fungsi dijalankan ulang. Simpan hasil dengan `toList()` bila data akan dipakai berulang.

Untuk menjumlah, `fold(0, (jumlah, nilai) => jumlah + nilai)` membawa nilai awal. Nilai awal itulah yang menyelamatkan daftar kosong: hasilnya 0, bukan kesalahan. Sebaliknya `reduce` tanpa nilai awal melempar `StateError` saat daftar kosong; contoh menangkapnya agar program tetap berjalan.

```text
Pipeline dibuat, fungsi dipanggil 0 kali
Total: Rp11000, fungsi dipanggil 3 kali
Daftar kosong: 0
reduce gagal: daftar kosong tanpa nilai awal
```

Kesalahan umum: menganggap `map` mengubah daftar asal. Ia tidak pernah mengubahnya; daftar `harga` tetap [6000, 3000, 7000].

**Coba:** tambahkan 2000 ke daftar harga, prediksikan dulu, baru jalankan. Jawaban: total tetap Rp11000 karena penyaring menolak nilai itu, tetapi fungsi dipanggil 4 kali — elemen baru tetap melewati `map`.

### Cek pemahaman

Ubah syarat menjadi `h >= 3000`. Apa yang berubah pada total dan penghitung `panggilan`?

<details>
<summary>Buka jawaban dan alasannya</summary>

Total menjadi **Rp14000** karena harga 3000 kini ikut dijumlahkan. `panggilan` tetap 3 karena semua masukan tetap melewati `beriBonus`. Jumlah yang diproses dan jumlah yang lolos adalah dua hal berbeda.

</details>

## 21 · Koleksi modern dan operator null-aware

### Menyusun struk ketika beberapa bagian boleh hilang

Struk selalu punya baris barang, tetapi belum tentu punya voucher atau hadiah. Kita ingin baris yang tidak relevan benar-benar tidak ada, bukan tercetak sebagai kata `null` atau baris kosong.

Pada `cetak(bonus: ['Stiker', 'Kantong'])`, ikuti apa yang masuk ke daftar `struk`:

1. Masukkan judul sekali. `for` di dalam daftar menambahkan satu teks untuk tiap barang.
2. Pemeriksaan `if (voucher != null)` gagal karena voucher tidak dikirim. Tidak ada baris baru pada langkah ini.
3. `...?bonus` membuka daftar hadiah dan menyisipkan isinya satu per satu. Ini disebut **spread**. Tanpa spread, seluruh daftar akan menjadi satu elemen bersarang.
4. Saat menghitung total, `voucher ?? 0` memberi angka pengganti nol. Nilai asli `voucher` masih `null` sampai program menjalankan `??=`.

Perhatikan posisi tanda tanya. `??` memilih nilai, `??=` bisa mengisi variabel, dan `...?` menyisipkan isi koleksi bila ada.

### Membaca contoh

[Buka penyusun struk](../contoh/21_koleksi_modern.dart). Struk berisi baris wajib dan baris bersyarat: voucher mungkin belum dipilih, promo bisa berubah. Menyusunnya dengan banyak `add` dan `if` membuat kode berserakan. Di dalam literal list, Dart menyediakan collection `for`, collection `if`, spread `...`, dan spread aman `...?`.

- `for (final item in keranjang) '...'` menghasilkan satu baris per elemen.
- `if (voucher != null) 'Voucher: -Rp$voucher'` menyisipkan baris hanya saat syarat benar; saat voucher masih null, barisnya hilang tanpa if-else di luar daftar.
- `...?bonus` menyisipkan seluruh isi bonus, atau tidak menyisipkan apa pun bila bonus null. Spread biasa `...bonus` ditolak oleh analyzer bila tipe koleksi masih nullable.
- `voucher ?? 0` menghasilkan nilai pengganti untuk perhitungan saat ini tanpa mengubah isi variabel.
- `voucher ??= 1000` mengisi variabel hanya bila masih null. Jika pelanggan sudah memilih Rp1500, nilainya utuh.

Struk pertama menampilkan dua bonus dan total Rp8000. Pengisian voucher berikutnya tidak mengubah teks struk yang sudah dibentuk. Pada struk kedua, `bonus` tidak diberikan, tetapi voucher Rp1500 menghasilkan total Rp6500.

**Coba:** ganti panggilan kedua menjadi `cetak(voucher: 0);`. Keluaran memuat baris voucher bernilai nol dan total Rp8000. Voucher berikutnya tetap Rp0 karena nol bukan `null`.

### Cek pemahaman

Coba tambahkan `cetak();` tanpa argumen. Apakah struk pertama ini otomatis mendapat potongan Rp1000?

<details>
<summary>Buka jawaban dan alasannya</summary>

Tidak. Tanpa argumen, tidak ada baris voucher atau hadiah. Total tetap **Rp8000**. `voucher ??= 1000` baru dijalankan sesudah struk dicetak sehingga hanya pesan `Voucher berikutnya` yang berisi Rp1000.

</details>

## 22 · Generik dengan batasan tipe

### Apa arti huruf T di antara tanda sudut?

Kamu sudah mengenal `List<String>`: sebuah daftar yang menerima teks. Kita juga bisa membuat wadah sendiri dan membiarkan pengguna memilih tipe isinya. **Generik** adalah cara menuliskan sebuah aturan yang berlaku untuk lebih dari satu tipe tanpa kehilangan pemeriksaan tipe.

Bayangkan `T` sebagai tempat kosong pada label kardus. Ketika kita menulis `Kardus<Buah>()`, baca semua kemunculan `T` di kelas itu seolah-olah diganti dengan `Buah`:

| Bentuk di kelas | Arti untuk kardus buah |
| --- | --- |
| `List<T>` | Daftar berisi buah |
| `masukkan(T barang)` | Hanya menerima objek yang cocok dengan tipe Buah |
| `T? terakhir()` | Menghasilkan buah terakhir, atau `null` jika kosong |

Sekarang ada syarat tambahan: setiap isi harus bisa ditimbang. `Terukur` adalah kesepakatan bahwa suatu benda menyediakan fungsi `berat()`. Dengan menulis `T extends Terukur`, kita memastikan kardus dapat menghitung berat apa pun tipe yang dipilih selama memenuhi kesepakatan itu.

### Membaca contoh

[Buka kardus serbaguna](../contoh/22_generik.dart). Satu `Kardus` harus bisa menyimpan buah maupun alat tanpa menulis dua kelas. Tanpa generik, kita tergoda memakai `List<Object>` lalu cast di tiap pemakaian — kesalahan tipe baru ketahuan saat program berjalan. `class Kardus<T extends Terukur>` menyelesaikan dua masalah sekaligus: pemanggil menetapkan tipe isinya, dan batasan `extends Terukur` menjamin setiap isi punya `berat()`.

Batasan itulah yang membuat `totalBerat()` sah: compiler tahu `b.berat()` ada pada setiap `T`. Tanpa batasan eksplisit, `T` memiliki batas atas `Object?`, dan pemanggilan `berat()` gagal dianalisis.

Karena `Kardus<Buah>` menolak `Alat`, kesalahan salah masuk terdeteksi sebelum program berjalan — baris yang mencoba memasukkan `Alat` ke kardus buah sengaja dikomentari di contoh. `terakhir()` mengembalikan `T?`: kardus kosong tidak punya isi, dan pemanggil memakai `?.nama`.

| Pemanggilan | Isi | totalBerat() |
| --- | --- | --- |
| `Kardus<Buah>` | Apel 150 g, Jeruk 120 g | 270 |
| `Kardus<Alat>` | Obeng 80 g | 80 |

Kesalahan umum: tanpa sadar menulis `Kardus<Terukur>`, sehingga buah dan alat bercampur — sah menurut compiler, tetapi tidak sesuai maksud. Generik menegakkan maksudmu, bukan sekadar menghapus cast.

**Coba:** buat `final campur = Kardus<Terukur>();`, isi apel, jeruk, dan obeng. Jawaban: `totalBerat()` menghasilkan 350 gram dan `terakhir()` adalah Obeng; compiler menerima semuanya karena ketiganya Terukur.

### Cek pemahaman

Jika semua pemanggilan `kardus.masukkan(...)` dihapus, berapa `kardus.totalBerat()` dan apa hasil `kardus.terakhir()`?

<details>
<summary>Buka jawaban dan alasannya</summary>

Total berat **0** karena `fold` dimulai dari nol dan tidak ada yang ditambahkan. `terakhir()` menghasilkan `null` karena tidak ada buah terakhir. Angka nol adalah hasil pengukuran, bukan objek buah pengganti.

</details>

## 23 · Extension method dan promosi null-safety

### Menambahkan cara membaca nilai yang sudah ada

Misalkan banyak bagian aplikasi harus menampilkan rupiah. Menulis format yang sama berulang kali mudah menghasilkan tulisan yang tidak konsisten. Dengan **extension**, kita mendefinisikan cara tambahan untuk menggunakan tipe yang sudah ada tanpa mengubah pustaka Dart.

Baca `extension Rupiah on int` sebagai “aturan bernama Rupiah untuk bilangan bulat”. Di dalam aturan itu, `this` menunjuk nilai di sebelah kiri titik. Saat membaca `8000.rp`, nilai `this` adalah 8000. `get rp` adalah **getter**, yaitu perhitungan yang bisa dibaca seperti properti tanpa `()`.

Pada `harga.rata?.rp`, jalankan dari kiri. Hitung rata-rata dahulu. Jika hasilnya angka, format menjadi teks rupiah. Jika hasilnya `null`, `?.` menghentikan akses dan hasil akhirnya tetap `null`. Bilangan yang dipakai saat menghitung tidak berubah menjadi teks di dalam daftar aslinya.

### Membaca contoh

[Buka utilitas warung](../contoh/23_extension.dart). Tipe dari pustaka inti kadang butuh perilaku tambahan tanpa boleh diubah. Extension menambah anggota seolah-olah milik tipe aslinya: `8000.rp`, `harga.total`, `'Dodi Prasetyo'.inisial`. Extension `on Iterable<int>` bahkan merapikan pipeline bab sebelumnya menjadi satu properti `total`.

Dart memilih extension saat kompilasi berdasarkan **tipe statis**, yaitu tipe yang diketahui saat kode diperiksa, sebelum dijalankan. Karena itu ia bukan polimorfisme: tidak ada pencarian saat berjalan, dan tidak menimpa anggota asli bila namanya bentrok. Perilaku yang benar-benar berganti menurut objek dibahas di bab objek berikutnya lewat pewarisan.

Pada extension `on String?`, penerima bisa null. `this` tidak bisa dipromosikan langsung, jadi contoh menyalinnya ke lokal `s`; setelah `s == null` terpangkas, `s` diketahui bukan null dan boleh dipakai. Pola sama berlaku di `main`: di dalam `if (pembeli != null)`, variabel lokal `pembeli` dipromosikan menjadi `String`, sehingga `toUpperCase()` dipanggil tanpa `!`.

Jika penerima bertipe `Object`, analyzer tidak menemukan extension khusus `String`. Dengan `dynamic`, pemeriksaan justru ditunda hingga program berjalan, tetapi metode extension tidak ikut dicari. Panggilan `inisial` pada string lewat `dynamic` dapat menghasilkan `NoSuchMethodError`.

**Coba:** cetak `print(<int>[].rata);`. Jawaban: keluar `null` — `isEmpty` mengembalikan true sebelum pembagian dijalankan, tanpa kesalahan.

### Cek pemahaman

Ganti daftar harga dengan `[3000, 5001]`. Mengapa hasil `rata` bukan Rp4000,50?

<details>
<summary>Buka jawaban dan alasannya</summary>

Totalnya 8001. Getter `rata` menggunakan `~/` sehingga bagian pecahan dari `8001 / 2` dipotong dan hasilnya **Rp4000**. Yang membuang pecahan adalah operasi pembagian, bukan extension `rp`. Untuk menyimpan pecahan, ubah operasi dan tipe hasil lalu sesuaikan pemformatannya.

</details>
