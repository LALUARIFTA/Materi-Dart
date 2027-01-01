# 6. Objek: kelas, pewarisan, dan pola

[Fungsi dan koleksi](05_fungsi_koleksi.md) · [Daftar materi](../README.md) · [Berikutnya: asinkron](07_asinkron.md)

**Tujuan:** kembangkan `Barang` dari [bab 4](04_lanjutan.md) menjadi data yang menolak nilai tidak sah, menutup detailnya, lalu kembangkan lewat pewarisan, abstraksi, mixin, enum, dan kelas sealed. Semua contoh tetap berjalan tanpa server.

## 24 · Konstruktor, factory, dan data yang tervalidasi

[Buka pabrik produk](../contoh/24_konstruktor_factory.dart). Konstruktor biasa bisa melakukan validasi di badan konstruktor. Mengapa memilih **factory**? Kita ingin membersihkan nama dan memeriksa beberapa syarat sebelum menentukan objek yang akan dikembalikan. Factory juga dapat mengembalikan objek yang sudah ada atau objek subtipe. Ia tidak memiliki akses ke `this`.

- `Produk._(this.nama, this.harga)` adalah konstruktor bernama yang privat bagi library ini. Pemanggil dari library lain memakai `Produk.buat`. Nama dan harga bersifat `final`.
- Validasi melempar `ArgumentError.value(nilai, 'namaParameter', 'pesan')` sehingga pemanggil tahu parameter mana yang salah. Menyimpan nama hasil `trim()` menjamin setiap objek sah sejak lahir.
- Metode `denganDiskon()` tidak mengubah objek; ia mengembalikan produk baru. Data yang tidak bisa berubah membuat program mudah dipikirkan.

**Coba:** jalankan `dart run contoh/24_konstruktor_factory.dart`. Nama `'  Teh Kotak  '` keluar sebagai `Teh Kotak`. Diskon 25 persen dari Rp4000 menjadi Rp3000, dan objek lama tetap Rp4000. Dua data uji ditolak: nama kosong dan harga 0, masing-masing dengan pesan berbeda. Tambahkan `Produk.buat('Roti', -500)` dan baca pesan kesalahannya.

## 25 · Enkapsulasi: variabel privat, getter, dan invarian

[Buka stok](../contoh/25_enkapsulasi.dart). Jika `_jumlah` bisa diubah dari mana saja, kode lain bisa melewati pemeriksaan batas. Awalan `_` membatasi akses pada library yang mendeklarasikannya, bukan pada kelas. Berkas yang digabung dengan `part` masih termasuk library yang sama.

- Invarian kelas ini: `0 <= jumlah <= batas`. `tambah()` dan `ambil()` memeriksa syaratnya sebelum mengubah `_jumlah`, bukan setelahnya.
- Pembacaan lewat `get`: `jumlah`, `kosong`, dan `penuh` terlihat seperti properti tetapi dihitung. Tidak perlu setter bila perubahan harus melalui langkah tertentu.
- `StateError` untuk operasi yang melanggar keadaan, `ArgumentError` untuk argumen yang salah. Keduanya berbeda pesan pada contoh: coba ambil melebihi sisa, lalu tambah nol.

**Coba:** jalankan `dart run contoh/25_enkapsulasi.dart`. Stok berakhir 40 setelah diambil 10. Kedua aksi di akhir gagal dengan pesan berbeda. Tambahkan `stok.tambah(20);` dan cetak `stok.penuh`: hasilnya `true`. Coba `stok.jumlah = 61;`. Analyzer menolak penugasan karena hanya ada getter. Jika ingin menerima penugasan, definisikan `set jumlah(int nilai)` dengan validasi sebelum menulis `_jumlah`. Berbeda dari `jumlah`, akses `_jumlah` dari `main` di library yang sama tetap diizinkan.

## 26 · Pewarisan, `super`, dan polimorfisme

[Buka daftar pegawai](../contoh/26_pewarisan.dart). Kasir dan manajer **adalah** pegawai, tetapi gajinya dihitung beda. `extends Pegawai` mewarisi properti dan perilaku; `@override` mengganti bagian yang berbeda.

- `super.gajiPokok` pada konstruktor meneruskan data ke induk sebelum badan konstruktor berjalan. Tanpa itu, `nama` dan `gajiPokok` tidak pernah terisi.
- `totalGaji` dihitung ulang oleh tiap turunan; `slip()` menambah keterangan dengan tetap memanggil `super.slip()`.
- Inilah polimorfisme: daftar bertipe `List<Pegawai>` memanggil `slip()` dan `totalGaji` satu baris yang sama, tetapi isi objek menentukan hasilnya. Menambah jenis pegawai baru tidak mengubah perulangan di `main`.

**Coba:** jalankan `dart run contoh/26_pewarisan.dart`. Dewi keluar Rp3020000 dari gaji Rp3000000 plus 40 × Rp500, Budi Rp5500000, dan total Rp8520000. Tambahkan kelas `Gudang` dengan bonus tetap Rp100000 dan masukkan ke daftar; total di `main` ikut berubah tanpa suntingan di sana.

## 27 · Kelas abstrak, `implements`, dan komposisi

[Buka mesin kasir](../contoh/27_abstrak_komposisi.dart). `MesinKasir` tidak perlu tahu cara uang diproses; ia cukup memegang sesuatu yang bertipe `MetodeBayar`. Inilah komposisi: objek lain **dimiliki** sebagai bagian, dan bisa diganti saat berjalan.

- Kelas `abstract interface` mendefinisikan kontrak dan tidak bisa dibuat langsung. Dari library lain, sebuah kelas dapat memakai `implements` tetapi tidak `extends` untuk tipe ini.
- `implements` tidak mewarisi kode. `Tunai` dan `QRIS` harus menyediakan `label`, `biaya`, serta `proses`. Kelas `Tunai` mengembalikan 0 secara eksplisit. Tarif QRIS di sini hanya contoh hitungan; tidak ada transaksi jaringan.
- `MesinKasir` menyimpan `metode` sebagai properti yang bisa diganti. Membayar lewat Tunai gratis; lewat QRIS kena biaya 0,7 persen, Rp350 dari Rp50000.

**Coba:** jalankan `dart run contoh/27_abstrak_komposisi.dart`. Baris pertama Tunai tanpa biaya, baris kedua QRIS dengan biaya Rp350. Hapus `label` atau `proses` dari `Tunai` dan baca kesalahan penganalisis; kembalikan lalu tambahkan metode `Transfer` sendiri dan coba di `main`.

## 28 · Mixin dan batasan `on`

[Buka diskon dan pajak](../contoh/28_mixin.dart). Mixin mengemas kemampuan yang dipakai banyak kelas tanpa dipaksakan pada satu rantai pewarisan. `with DiskonMember, Pajak` menambah dua kemampuan sekaligus ke satu kelas.

- `mixin Pajak on Produk` hanya boleh dicampur ke kelas turunan `Produk`; komentar yang gagal di contoh menunjukkan itu. Di dalam mixin, `Produk` dikenal sehingga `ProdukReguler` bisa memakai `pajak()` langsung.
- `DiskonMember` tanpa `on` dapat dicampur ke kelas mana pun, tetapi `ProdukMember` tetap mewarisi `Produk` agar punya `harga`.
- Urutan `with` penting ketika dua mixin punya anggota sama: yang paling kanan menang. Diskon dihitung sebelum pajak, sesuai aturan toko.

**Coba:** jalankan `dart run contoh/28_mixin.dart`. 2 produk Rp10000 reguler menjadi Rp22200 dengan pajak 11 persen; versi member menjadi Rp19980 karena Rp18000 ditambah pajak simulasi Rp1980. Ganti urutan menjadi `with Pajak, DiskonMember` dan amati angka member; hasilnya sama karena nama metode berbeda dan urutan perhitungan ditulis dalam `totalBayar`.

## 29 · Enhanced enum dan transisi keadaan

[Buka status pesanan](../contoh/29_enum_transisi.dart). Status pesanan hanya punya nilai tetap: baru, diproses, dikirim, selesai. Enhanced enum menyatukan nilai, teks tampilan, dan aturan pindah keadaan dalam satu tipe.

- Tiap nilai membawa `tampil` dan `keterangan` melalui konstruktor `const`. `values` juga bisa ditelusuri seperti daftar.
- `lanjut()` memakai `switch` ekspresi dengan setiap nilai enum sebagai cabang. `selesai` mengembalikan `null`: tidak ada keadaan berikutnya. Karena semua nilai ditangani, kompilator tahu hasilnya selalu lengkap.
- `bisaDibatalkan` menunjukkan keadaan boleh punya perilaku: pembatalan masih mungkin saat `baru` atau `diproses`.

**Coba:** jalankan `dart run contoh/29_enum_transisi.dart`. Empat status tercetak berurutan lalu dua pemeriksaan pembatalan. Tambahkan nilai `batal('Batal', ...)` pada enum dan jalankan: kesalahan penganalisis meminta cabang baru di `lanjut()`. Lengkapi switch-nya dengan `batal => null`.

## 30 · Kelas sealed, pola objek, dan pencocokan menyeluruh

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
