# 6. Objek: kelas, pewarisan, dan pola

[Fungsi dan koleksi](05_fungsi_koleksi.md) · [Daftar materi](../README.md) · [Berikutnya: asinkron](07_asinkron.md)

**Tujuan:** kembangkan `Barang` dari [bab 4](04_lanjutan.md) menjadi data yang menolak nilai tidak sah, menutup detailnya, lalu kembangkan lewat pewarisan, abstraksi, mixin, enum, dan kelas sealed. Semua contoh tetap berjalan tanpa server.

## 24 · Konstruktor, factory, dan data yang tervalidasi

### Mengapa pembuatan produk perlu satu pintu pemeriksaan?

Sebuah produk dapat muncul dari hasil ketikan, impor katalog, atau perhitungan promo. Jika tiap tempat memeriksa harga dengan aturan berbeda, satu produk bisa dianggap sah di kasir tetapi ditolak saat mencetak struk. Kita ingin objek yang berhasil dibuat sudah memenuhi aturan yang sama.

Telusuri `Produk.buat('  Teh Kotak  ', 4000)`:

1. `trim()` menghapus spasi di tepi. Teks di tengah tetap mengandung spasi antara Teh dan Kotak.
2. Nama tidak kosong dan harga lebih besar dari nol. Jika salah satu syarat gagal, `throw` menghentikan proses sebelum ada hasil yang dikembalikan.
3. `Produk._` menerima data yang sudah bersih. `this.nama` dan `this.harga` mengisi properti pada objek tersebut.
4. Saat diberi diskon, program membentuk objek kedua. Objek pertama tetap menyimpan harga lama.

`Produk.buat` disebut **konstruktor bernama** karena memiliki nama tambahan sesudah titik. Kata `factory` menjelaskan bagaimana hasil konstruktornya dipilih. Keduanya bukan istilah untuk hal yang sama.

### Membaca contoh

[Buka pabrik produk](../contoh/24_konstruktor_factory.dart). Konstruktor biasa bisa melakukan validasi di badan konstruktor. Mengapa memilih **factory**? Kita ingin membersihkan nama dan memeriksa beberapa syarat sebelum menentukan objek yang akan dikembalikan. Factory juga dapat mengembalikan objek yang sudah ada atau objek subtipe. Ia tidak memiliki akses ke `this`.

- `Produk._(this.nama, this.harga)` adalah konstruktor bernama yang privat bagi library ini. Pemanggil dari library lain memakai `Produk.buat`. Nama dan harga bersifat `final`.
- Validasi melempar `ArgumentError.value(nilai, 'namaParameter', 'pesan')` sehingga pemanggil tahu parameter mana yang salah. Menyimpan nama hasil `trim()` menjamin setiap objek sah sejak lahir.
- Metode `denganDiskon(persen)` tidak mengubah objek; ia mengembalikan produk baru. Data yang tidak bisa berubah membuat program mudah dipikirkan.

**Coba:** jalankan `dart run contoh/24_konstruktor_factory.dart`. Nama `'  Teh Kotak  '` keluar sebagai `Teh Kotak`. Diskon 25 persen dari Rp4000 menjadi Rp3000, dan objek lama tetap Rp4000. Dua data uji ditolak: nama kosong dan harga 0, masing-masing dengan pesan berbeda. Tambahkan `Produk.buat('Roti', -500)` dan baca pesan kesalahannya.

### Cek pemahaman

Ubah diskon dari 25 menjadi 0. Apakah `promo` harus menunjuk objek yang sama dengan `teh` karena harganya kini sama?

<details>
<summary>Buka jawaban dan alasannya</summary>

Tidak. Pada kode ini `denganDiskon` memanggil `Produk.buat` lagi. Harga keduanya Rp4000, tetapi dua objek dibuat secara terpisah. Tambahkan `print(identical(teh, promo));` untuk memeriksa identitasnya. Hasilnya `false`.

</details>

## 25 · Enkapsulasi: variabel privat, getter, dan invarian

### Mengapa stok boleh dibaca tetapi tidak bebas ditulis?

Bayangkan sebuah rak berkapasitas 60 botol. Pelanggan boleh melihat papan jumlah stok, tetapi barang hanya bisa masuk atau keluar melalui petugas. **Enkapsulasi** berarti objek menyediakan cara yang jelas untuk membaca dan mengubah datanya, sambil menjaga aturan yang tidak boleh dilanggar.

**Invarian** adalah aturan yang harus benar setelah objek dibuat dan setelah setiap operasi selesai. Untuk rak ini, jumlah tidak boleh negatif atau melebihi 60. Telusuri keadaan, bukan hanya pesan yang dicetak:

| Permintaan | Sebelum | Sesudah | Alasan |
| --- | ---: | ---: | --- |
| Tambah 30 | 0 | 30 | Masih muat |
| Tambah 20 | 30 | 50 | Masih muat |
| Ambil 10 | 50 | 40 | Stok cukup |
| Ambil 100 | 40 | 40 | Permintaan ditolak sebelum pengurangan |

Kalau stok sudah berubah menjadi −60 baru kemudian program menampilkan pesan penolakan, data telanjur salah. Posisi pemeriksaan dalam kode sama pentingnya dengan isi syaratnya.

### Membaca contoh

[Buka stok](../contoh/25_enkapsulasi.dart). Jika `_jumlah` bisa diubah dari mana saja, kode lain bisa melewati pemeriksaan batas. Awalan `_` membatasi akses pada library yang mendeklarasikannya, bukan pada kelas. Berkas yang digabung dengan `part` masih termasuk library yang sama.

- Invarian kelas ini: `0 <= jumlah <= batas`. `tambah()` dan `ambil()` memeriksa syaratnya sebelum mengubah `_jumlah`, bukan setelahnya.
- Pembacaan lewat `get`: `jumlah`, `kosong`, dan `penuh` terlihat seperti properti tetapi dihitung. Tidak perlu setter bila perubahan harus melalui langkah tertentu.
- `StateError` untuk operasi yang melanggar keadaan, `ArgumentError` untuk argumen yang salah. Keduanya berbeda pesan pada contoh: coba ambil melebihi sisa, lalu tambah nol.

**Coba:** jalankan `dart run contoh/25_enkapsulasi.dart`. Stok berakhir 40 setelah diambil 10. Kedua aksi di akhir gagal dengan pesan berbeda. Tambahkan `stok.tambah(20);` dan cetak `stok.penuh`: hasilnya `true`. Coba `stok.jumlah = 61;`. Analyzer menolak penugasan karena hanya ada getter. Jika ingin menerima penugasan, definisikan `set jumlah(int nilai)` dengan validasi sebelum menulis `_jumlah`. Berbeda dari `jumlah`, akses `_jumlah` dari `main` di library yang sama tetap diizinkan.

### Cek pemahaman

Dengan sisa stok 40 dan batas 60, bandingkan `tambah(21)` dengan `tambah(0)`. Jalankan masing-masing di dalam blok penanganan kesalahan. Apakah alasannya sama?

<details>
<summary>Buka jawaban dan alasannya</summary>

Keduanya ditolak dan stok tetap 40. `21` adalah jumlah positif, tetapi tidak muat di rak saat ini, sehingga muncul `StateError`. Nilai `0` tidak sah untuk operasi tambah berapa pun isi raknya, sehingga muncul `ArgumentError`.

</details>

## 26 · Pewarisan, `super`, dan polimorfisme

### Satu perintah, cara menghitung yang berbeda

Kasir dan manajer sama-sama punya nama, gaji pokok, dan slip. Yang berbeda adalah tambahan gajinya. **Pewarisan** memungkinkan kita menaruh bagian yang sama di kelas induk `Pegawai` dan aturan khusus di kelas turunan, seperti `Kasir`.

Ikuti pemanggilan `orang.slip()` ketika `orang` menunjuk Dewi:

1. Objek sebenarnya adalah `Kasir`. Dart memakai `slip()` versi kasir.
2. `super.slip()` meminta format dasar milik `Pegawai`. Saat format itu membaca `totalGaji`, Dart tetap memakai perhitungan untuk objek Dewi, yaitu versi `Kasir`.
3. Bonus 40 transaksi adalah `40 × 500 = 20000`. Gaji pokok Rp3000000 menjadi Rp3020000. Keterangan jumlah transaksi ditambahkan di belakangnya.

Ketika giliran manajer, format dasar tetap dipakai, tetapi bonus dihitung dengan aturan manajer. Kemampuan memanggil operasi yang sama pada beberapa jenis objek seperti ini disebut **polimorfisme**.

### Membaca contoh

[Buka daftar pegawai](../contoh/26_pewarisan.dart). Kasir dan manajer **adalah** pegawai, tetapi gajinya dihitung beda. `extends Pegawai` mewarisi properti dan perilaku; `@override` mengganti bagian yang berbeda.

- `super.gajiPokok` pada konstruktor meneruskan data ke induk sebelum badan konstruktor berjalan. Tanpa itu, `nama` dan `gajiPokok` tidak pernah terisi.
- `totalGaji` dihitung ulang oleh tiap turunan; `slip()` menambah keterangan dengan tetap memanggil `super.slip()`.
- Inilah polimorfisme: daftar bertipe `List<Pegawai>` memanggil `slip()` dan `totalGaji` satu baris yang sama, tetapi isi objek menentukan hasilnya. Menambah jenis pegawai baru tidak mengubah perulangan di `main`.

**Coba:** jalankan `dart run contoh/26_pewarisan.dart`. Dewi keluar Rp3020000 dari gaji Rp3000000 plus 40 × Rp500, Budi Rp5500000, dan total Rp8520000. Tambahkan kelas `Gudang` dengan bonus tetap Rp100000 dan masukkan ke daftar; perulangan penjumlahan di `main` tidak perlu diubah.

### Cek pemahaman

Jika Dewi melayani 0 transaksi dan Budi tetap seperti contoh, berapa total gaji yang harus dibayar?

<details>
<summary>Buka jawaban dan alasannya</summary>

Gaji Dewi menjadi Rp3000000 karena bonusnya nol. Budi memperoleh Rp5000000 ditambah 10%, yaitu Rp5500000. Total keduanya **Rp8500000**. Perulangan yang mencetak slip tidak perlu diubah.

</details>

## 27 · Kelas abstrak, `implements`, dan komposisi

### Mengganti cara bayar tanpa membongkar kasir

Di toko, pembeli dapat memilih tunai atau QRIS. Kasir selalu perlu mengetahui tiga hal: nama metode, biaya, dan bagaimana transaksi diproses. **Interface** adalah daftar kemampuan yang harus tersedia. Kasir tidak perlu mengetahui isi setiap rumus di balik kemampuan tersebut.

Baca `class Tunai implements MetodeBayar` sebagai janji: “Tunai menyediakan semua anggota yang diminta MetodeBayar.” Bandingkan dengan `extends` pada materi sebelumnya. Melalui `implements`, kita berjanji menyediakan perilaku, bukan meminjam isi metode.

`MesinKasir` **memiliki** sebuah metode bayar, bukan merupakan jenis metode bayar. Hubungan memiliki itu disebut **komposisi**. Saat menjalankan `mesin.metode = QRIS();`, kita mengganti objek yang menerima permintaan. Objek kasir tidak perlu dibuat ulang. Panggilan berikutnya tetap `mesin.bayar(50000)`, tetapi biaya dan teks hasilnya dapat berubah.

### Membaca contoh

[Buka mesin kasir](../contoh/27_abstrak_komposisi.dart). `MesinKasir` tidak perlu tahu cara uang diproses; ia cukup memegang sesuatu yang bertipe `MetodeBayar`. Perhatikan bahwa `mesin` dibuat sekali, tetapi metode bayarnya diganti sebelum pemanggilan kedua.

- Kelas `abstract interface` mendefinisikan kontrak dan tidak bisa dibuat langsung. Dari library lain, sebuah kelas dapat memakai `implements` tetapi tidak `extends` untuk tipe ini.
- `implements` tidak mewarisi kode. `Tunai` dan `QRIS` harus menyediakan `label`, `biaya`, serta `proses`. Kelas `Tunai` mengembalikan 0 secara eksplisit. Tarif QRIS di sini hanya contoh hitungan; tidak ada transaksi jaringan.
- `MesinKasir` menyimpan `metode` sebagai properti yang bisa diganti. Membayar lewat Tunai gratis; lewat QRIS kena biaya 0,7 persen, Rp350 dari Rp50000.

**Coba:** jalankan `dart run contoh/27_abstrak_komposisi.dart`. Baris pertama Tunai tanpa biaya, baris kedua QRIS dengan biaya Rp350. Hapus `label` atau `proses` dari `Tunai` dan baca kesalahan penganalisis; kembalikan lalu tambahkan metode `Transfer` sendiri dan coba di `main`.

### Cek pemahaman

Ganti kedua nominal menjadi Rp20000. Berapa biaya simulasi tunai dan QRIS? Apakah fungsi `bayar` ini juga memotong saldo rekening?

<details>
<summary>Buka jawaban dan alasannya</summary>

Tunai mengenakan Rp0. QRIS menghasilkan `20000 × 7 ~/ 1000 = 140`, jadi biaya yang ditampilkan **Rp140**. Tidak ada saldo rekening yang dipotong. Contoh ini hanya menyusun pesan dan menghitung biaya lokal.

</details>

## 28 · Mixin dan batasan `on`

### Meminjam kemampuan dari beberapa sumber

Produk reguler dan produk member sama-sama perlu menghitung pajak. Hanya produk member yang memerlukan potongan harga. Jika setiap kelas menyalin rumus pajaknya, satu perubahan tarif harus dilakukan di beberapa tempat. **Mixin** mengumpulkan perilaku yang bisa digunakan ulang oleh kelas lain.

Baca `class ProdukMember extends Produk with DiskonMember, Pajak` dalam dua tahap. `extends Produk` memberi dasar berupa produk dengan harga. `with` menambahkan kemampuan memanggil `potongan` dan `pajak`.

Untuk dua barang seharga Rp10000, urutannya adalah:

| Langkah | Perhitungan | Nilai |
| --- | --- | ---: |
| Harga kotor | 2 × 10000 | 20000 |
| Potongan | 20000 dibagi 10 | 2000 |
| Dasar pajak | 20000 − 2000 | 18000 |
| Pajak latihan | 11% dari 18000 | 1980 |
| Tagihan member | 18000 + 1980 | 19980 |

Rumus tetap berada dalam method. Menambahkan mixin tidak otomatis menjalankan rumus tersebut.

### Membaca contoh

[Buka diskon dan pajak](../contoh/28_mixin.dart). Mixin mengemas kemampuan yang dipakai banyak kelas tanpa dipaksakan pada satu rantai pewarisan. `with DiskonMember, Pajak` menambah dua kemampuan sekaligus ke satu kelas.

- `mixin Pajak on Produk` mensyaratkan kelas dasar yang memenuhi tipe `Produk`; komentar yang gagal di contoh menunjukkan itu. Di dalam mixin, `Produk` dikenal sehingga `ProdukReguler` bisa memakai `pajak()` langsung.
- `DiskonMember` tanpa `on` dapat dicampur ke kelas mana pun, tetapi `ProdukMember` tetap mewarisi `Produk` agar punya `harga`.
- Urutan `with` penting ketika dua mixin punya anggota sama: yang paling kanan menang. Diskon dihitung sebelum pajak, sesuai aturan toko.

**Coba:** jalankan `dart run contoh/28_mixin.dart`. 2 produk Rp10000 reguler menjadi Rp22200 dengan pajak 11 persen; versi member menjadi Rp19980 karena Rp18000 ditambah pajak simulasi Rp1980. Ganti urutan menjadi `with Pajak, DiskonMember` dan amati angka member; hasilnya sama karena nama metode berbeda dan urutan perhitungan ditulis dalam `totalBayar`.

### Cek pemahaman

Jika pajak dihitung dari harga kotor, lalu diskon Rp2000 dikurangkan, mengapa hasilnya berbeda dari contoh?

<details>
<summary>Buka jawaban dan alasannya</summary>

Pajak dari Rp20000 adalah Rp2200. Hasil alternatifnya `20000 + 2200 − 2000 = 20200`, lebih tinggi Rp220. Perbedaannya berasal dari dasar pengenaan pajak. Mengubah urutan nama mixin saja tidak mengubah baris yang menentukan dasar itu.

</details>

## 29 · Enhanced enum dan transisi keadaan

### Mengapa status pesanan tidak cukup disimpan sebagai teks?

Jika bebas mengetik status, satu pesanan bisa tertulis `dikirim`, yang lain `Dikirim`, dan yang ketiga `dikirim ` dengan spasi tersembunyi. Bagi program, ketiganya adalah teks yang berbeda. **Enum** membatasi pilihan ke daftar nilai yang sudah didefinisikan.

Bedakan tiga hal pada satu pesanan:

- `StatusPesanan.diproses` adalah nilai yang dipakai program saat mengambil keputusan.
- `status.tampil` dan `status.keterangan` adalah teks yang ditampilkan kepada pengguna. Kata-katanya boleh diperbaiki tanpa mengganti aturan perpindahan.
- `status.lanjut()` menjawab “status apa yang boleh datang berikutnya?”. Ia tidak mengubah variabel `status` dengan sendirinya. Baris `status = berikut;` yang menyimpan hasilnya.

Saat mencapai `selesai`, tidak ada status sesudahnya. Itulah alasan tipe hasil ditulis `StatusPesanan?`, dengan tanda tanya yang mengizinkan `null`.

### Membaca contoh

[Buka status pesanan](../contoh/29_enum_transisi.dart). Status pesanan hanya punya nilai tetap: baru, diproses, dikirim, selesai. Enhanced enum menyatukan nilai, teks tampilan, dan aturan pindah keadaan dalam satu tipe.

- Tiap nilai membawa `tampil` dan `keterangan` melalui konstruktor `const`. `values` juga bisa ditelusuri seperti daftar.
- `lanjut()` memakai `switch` ekspresi dengan setiap nilai enum sebagai cabang. `selesai` mengembalikan `null`: tidak ada keadaan berikutnya. Karena semua nilai ditangani, kompilator tahu hasilnya selalu lengkap.
- `bisaDibatalkan` menunjukkan keadaan boleh punya perilaku: pembatalan masih mungkin saat `baru` atau `diproses`.

**Coba:** jalankan `dart run contoh/29_enum_transisi.dart`. Empat status tercetak berurutan lalu dua pemeriksaan pembatalan. Tambahkan nilai `batal('Batal', ...)` pada enum dan jalankan: kesalahan penganalisis meminta cabang baru di `lanjut()`. Lengkapi switch-nya dengan `batal => null`.

### Cek pemahaman

Mulai perulangan dari `StatusPesanan.dikirim`, bukan `baru`. Berapa status yang dicetak sebelum perulangan berhenti? Abaikan dua baris pembatalan di akhir.

<details>
<summary>Buka jawaban dan alasannya</summary>

Dua status: **Dikirim** dan **Selesai**. Setelah mencetak Selesai, `lanjut()` menghasilkan `null` dan `break` menghentikan perulangan. Jika baris `status = berikut;` hilang, program akan terus mencetak status yang sama.

</details>

## 30 · Kelas sealed, pola objek, dan pencocokan menyeluruh

### Saat setiap kemungkinan membutuhkan data berbeda

Pada materi 29, setiap status punya bentuk yang serupa. Hasil pembayaran lebih beragam. Pembayaran berhasil membutuhkan total dan kembalian. Pembayaran gagal hanya membutuhkan alasan. Pembayaran tertunda membutuhkan kode untuk diperiksa lagi.

Jika semua data dimasukkan ke satu kelas dengan banyak bidang nullable, kita bisa tanpa sengaja membuat hasil “berhasil” tanpa total. Dengan tiga kelas berbeda, setiap konstruktor meminta tepat data yang diperlukan untuk kasusnya. Ketiganya tetap dapat dikembalikan dari fungsi yang bertipe `HasilBayar`.

Baca pola `Berhasil(:final total, :final kembalian) when kembalian > 0` sebagai dua pemeriksaan: “Apakah ini objek Berhasil?” lalu “Apakah ada uang yang perlu dikembalikan?”. Tanda `:` meminta Dart mengambil properti dengan nama yang sama. Jika syarat kedua gagal, objeknya masih mungkin cocok dengan pola `Berhasil` berikutnya.

### Membaca contoh

[Buka hasil bayar](../contoh/30_sealed_pola.dart). Fungsi `bayar()` bisa berakhir tiga cara: lunas, gagal, atau menunggu. `sealed class HasilBayar` membatasi hierarki: semua subtipe langsung harus dideklarasikan di library yang sama, dan kompilator mengenal semuanya.

- `switch` ekspresi tanpa cabang `_` tetap sah. Hapus satu cabang lalu jalankan: kesalahan muncul sebelum program berjalan, bukan saat program bertemu keadaan itu.
- Pola objek `Berhasil(:final total, :final kembalian)` membongkar properti sekaligus mencocokkan tipe; `when kembalian > 0` memilah kasus kembalian nol. Cabang yang lebih khusus ditulis lebih dulu.
- Di `main`, `bayar()` diuji tiga kali dari keadaan yang sama dan satu hasil `Menunggu` dicoba langsung. Tambahkan kasus baru berarti menambah cabang switch, bukan menelusuri kode lama.

**Coba:** jalankan `dart run contoh/30_sealed_pola.dart`. Tiga baris pertama: kembalian Rp5000, lunas tanpa kembalian, gagal uang kurang Rp5000; terakhir status menunggu dengan kode 4471. Hapus cabang `Gagal` dan baca kesalahan kompilasi. Lalu tulis `final class Batal extends HasilBayar` dengan alasan batal, dan lengkapi `ringkas()` sampai tak ada kesalahan lagi.

### Latihan bab: keranjang belanja dengan validasi

Gabungkan [kasir UTS](03_praktikum.md) dengan bab ini. Buat kelas `Keranjang` yang menyimpan item secara privat dan hanya berubah lewat `tambah(item, jumlah)` serta `hapus(item, jumlah)`. Itemnya bertipe kelas abstrak `Item` dengan `harga` dan label; kelas konkret `ProdukSatuan` dan `ProdukTimbang` (harga per kilogram) menimpa perhitungan subtotalnya. Jumlah timbangan boleh desimal, jumlah satuan harus bilangan bulat positif — tolak sisanya dengan pengecualian.

| Uji | Masukan | Hasil yang diharapkan |
| --- | --- | --- |
| Tambah 2 teh Rp3000 | `tambah(teh, 2)` | Subtotal Rp6000 |
| Timbang 0.5 kg daging Rp40000/kg | `tambah(daging, 0.5)` | Subtotal Rp20000 |
| Jumlah satuan 0 atau −1 | `tambah(teh, 0)` | Ditolak, isi keranjang tidak berubah |
| Ambil 5 dari 2 sampo | `hapus(sampo, 5)` | Ditolak dengan pesan stok |
| Keranjang kosong | cetak total | Rp0 |

Tambahkan `enum StatusKeranjang` dengan transisi `kosong → terisi → dibayar` dan tolak `tambah()` setelah `dibayar`. Mulai dari [contoh 13](../contoh/13_uts_kasir.dart) bila pola kasirnya perlu diingat kembali.

### Cek pemahaman

Bandingkan `bayar(25000, 25000)` dan `bayar(25000, 24999)`. Apakah keduanya masuk cabang tanpa kembalian?

<details>
<summary>Buka jawaban dan alasannya</summary>

Tidak. Pembayaran pas menghasilkan objek `Berhasil` dengan kembalian 0. Pembayaran kurang Rp1 menghasilkan objek `Gagal`. Pemeriksaan jenis objek dilakukan sebelum syarat kembalian, sehingga uang kurang tidak pernah dianggap lunas.

</details>
