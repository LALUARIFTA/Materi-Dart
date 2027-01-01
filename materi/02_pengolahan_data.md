# 2. Mengolah banyak data

[Dasar](01_dasar.md) · [Daftar materi](../README.md) · [Berikutnya: praktikum](03_praktikum.md)

**Tujuan:** pilih cara mengulang pekerjaan, simpan data sesuai kebutuhan, dan pisahkan perhitungan dari tampilan.

## 07 · Perulangan dan akumulator

### Apa yang terjadi dalam satu putaran?

Kita ingin mencatat tabungan setiap hari. Menulis tiga perintah terpisah masih mudah, tetapi menuliskan 365 perintah untuk setahun membuat kesalahan sulit dilacak. **Perulangan** memungkinkan kita menulis aturan sekali dan menentukan kapan aturan itu dijalankan lagi.

Baca `for (var hari = 1; hari <= 3; hari++)` seperti tiga petunjuk di kalender:

1. **Mulai di mana?** Hari pertama. Bagian `var hari = 1` hanya dikerjakan sekali.
2. **Masih boleh berjalan?** Selama `hari <= 3`, jalankan isi kurung kurawal. Saat hari bernilai 4, perulangan selesai tanpa setoran keempat.
3. **Apa yang berubah?** Setelah satu putaran, `hari++` memajukan hari. Berikutnya program kembali memeriksa syarat, bukan kembali ke hari pertama.

Pisahkan nilai yang menghitung **berapa kali** kita mengulang (`hari`) dari nilai yang menyimpan **berapa banyak** yang terkumpul (`total`).

### Membaca contoh

Gunakan `for` ketika rentang sudah diketahui, `for-in` saat memproses setiap elemen, dan `while` ketika keputusan mengulang bergantung pada kondisi. `break` menghentikan perulangan terdekat. `continue` melewati sisa putaran saat ini. Dalam `while`, pastikan ada langkah yang mendekatkan keadaan ke kondisi berhenti, bahkan jika `continue` dijalankan.

```dart
void main() {
  for (var nomor = 1; nomor <= 6; nomor++) {
    if (nomor == 5) break;
    if (nomor % 2 == 0) continue;
    print(nomor);
  }
}
```

Keluaran hanya `1` dan `3`. Angka genap dilewati, sedangkan 5 menghentikan perulangan **sebelum** dicetak. Coba tukar urutan `print` dan pemeriksaan `break`, lalu jelaskan perubahan hasilnya.

[Buka simulasi tabungan](../contoh/07_perulangan.dart). Pada `for`, inisialisasi `hari = 1` terjadi satu kali. Syarat `hari <= 3` diperiksa sebelum setiap putaran. `hari++` berjalan setelah badan perulangan.

| Hari | Saldo awal | Setoran | Saldo setelah `total += setoran` |
| ---: | ---: | ---: | ---: |
| 1 | 0 | 1000 | 1000 |
| 2 | 1000 | 2000 | 3000 |
| 3 | 3000 | 3000 | 6000 |

`total` adalah **akumulator**: nilainya dibawa ke putaran berikutnya. Jika dideklarasikan ulang di dalam `for`, hasil hari sebelumnya hilang. Setelah hari ketiga, `while` menambah Rp1000 sampai saldo mencapai atau melewati Rp8500. Hasilnya tiga hari tambahan, saldo Rp9000. Syarat `total != 8500` tidak cocok: dari 6000, kelipatan 1000 tidak akan tepat menyentuh 8500.

**Coba:** di editor, ganti `menabung(8500)` menjadi `menabung(6000)`. Perulangan `while` berjalan nol kali. Jika pekerjaan wajib dilakukan sekali sebelum kondisi diperiksa, gunakan `do { ... } while (kondisi);`.

### Cek pemahaman

Ubah pemanggilan menjadi `menabung(8000);`. Dari saldo awal setelah tiga hari, berapa kali isi `while` dijalankan?

<details>
<summary>Buka jawaban dan alasannya</summary>

Dua kali. Saldo setelah hari ketiga Rp6000. Setoran tambahan pertama membawa saldo ke Rp7000 dan yang kedua ke Rp8000. Pada pemeriksaan berikutnya `8000 < 8000` salah. Jika kamu memakai `<=`, satu setoran lagi akan ikut dihitung.

</details>

## 08 · List: urutan dan indeks

### Mengapa peserta pertama ada di posisi 0?

`List` adalah daftar yang urutannya dipertahankan. **Indeks** menyatakan berapa langkah dari awal daftar. Untuk mengambil nama pertama, kamu tidak perlu bergeser sama sekali. Karena itu indeksnya 0. `length` menjawab pertanyaan berbeda: ada berapa elemen dalam seluruh daftar?

Telusuri `peserta("Nina", 1)` di editor. Bayangkan kita menata kartu nama di meja.

| Langkah | Isi daftar dari kiri ke kanan |
| --- | --- |
| Mulai | Joko, Wiwi, Dodo |
| Tambah Nina | Joko, Wiwi, Dodo, Nina |
| Ganti elemen indeks 2 | Joko, Wiwi, Dodi, Nina |
| Hapus elemen indeks 1 | Joko, Dodi, Nina |

Saat Wiwi dihapus, tidak ada lubang di tengah daftar. Dodi dan Nina bergeser satu tempat. Itu sebabnya indeks tidak cocok dipakai sebagai identitas permanen seseorang.

### Membaca contoh

**Referensi atau salinan?** Penugasan `final cadangan = nama;` tidak menggandakan isi daftar. Kedua variabel menunjuk daftar yang sama, sehingga `cadangan.clear()` turut mengosongkan `nama`. Gunakan `final cadangan = [...nama];` untuk menyalin elemen ke daftar baru. Salinan ini dangkal: jika suatu elemen merupakan objek yang bisa berubah, kedua daftar masih menunjuk objek tersebut.

Sebelum mengambil `nama.first`, pastikan `nama.isNotEmpty`. Untuk `nama[i]`, periksa kedua batas: `i >= 0 && i < nama.length`. Indeks `-1` tidak berarti elemen terakhir di Dart.

[Buka daftar peserta](../contoh/08_list.dart). `List<String>` menyimpan teks sesuai urutan dan boleh memuat duplikat. `final` mencegah variabel menunjuk ke daftar lain, tetapi isi daftar ini masih dapat diubah.

1. `add('Nina')` menambah peserta di akhir.
2. `nama[2] = 'Dodi'` mengganti peserta **ketiga** karena indeks pertama adalah 0.
3. `removeAt(1)` mengembalikan `Wiwi` dan menggeser Dodi serta Nina satu posisi ke kiri.
4. Perulangan memakai `i < nama.length`, bukan `<=`. Untuk tiga elemen, indeks yang sah hanya 0, 1, 2.

**Coba:** sisipkan `nama.insert(0, 'Ayu');` sesudah penghapusan. Daftar akhir harus berurutan Ayu, Joko, Dodi, Nina. Di tab **Kode terminal**, lihat bagaimana perulangan menambahkan nomor urut. Bila tidak memerlukan indeks, gunakan `for (final peserta in nama)`.

### Cek pemahaman

Coba `peserta("Nina", 3);`. Siapa yang keluar? Apakah indeks 3 masih bisa dibaca sesudah penghapusan?

<details>
<summary>Buka jawaban dan alasannya</summary>

Nina keluar. Saat penghapusan ada empat nama, sehingga indeks 3 sah. Sesudahnya hanya tersisa tiga nama dengan indeks 0, 1, dan 2. Membaca `nama[3]` sekarang menyebabkan `RangeError`.

</details>

## 09 · Set dan Map: jenis atau jumlah?

### Tiga cara mencatat belanja yang sama

Bayangkan setiap barang yang melewati pemindai menghasilkan satu nama. Catatan mentah harus menyimpan urutan, laporan jenis barang tidak boleh menghitung nama yang sama dua kali, dan struk perlu tahu jumlah tiap nama. Tidak ada satu jawaban untuk ketiga pertanyaan itu.

Pada `frekuensi("Sampo, Teh, Sampo")`, `split(',')` memotong teks setiap kali menemukan koma. `trim()` membuang spasi di tepi nama, lalu nama kosong dilewati. Untuk setiap nama, `Map` bekerja seperti tabel dengan kolom **kunci** (nama) dan **nilai** (jumlah).

| Nama yang diproses | Hitungan sebelum | Hitungan baru |
| --- | --- | --- |
| Sampo | Belum ada → gunakan 0 | 1 |
| Teh | Belum ada → gunakan 0 | 1 |
| Sampo | Sudah ada 1 | 2 |

Ketika hanya butuh nama yang berbeda, `toSet()` menyisakan Sampo dan Teh. Informasi bahwa sampo ada dua sudah hilang, jadi hitung frekuensi dari daftar semula.

### Membaca contoh

[Buka penghitung barang](../contoh/09_set_map.dart). Untuk belanja `Sampo, Teh, Sampo`, ketiga koleksi menjawab pertanyaan berbeda:

| Pertanyaan | Bentuk data | Jawaban |
| --- | --- | --- |
| Barang apa yang dipindai kedua? | `List<String>` | `keranjang[1]` adalah Teh |
| Berapa jenis barang yang berbeda? | `Set<String>` | `jenis.length` adalah 2 |
| Berapa sampo yang dibeli? | `Map<String, int>` | `jumlah['Sampo']` adalah 2 |

Saat kunci belum tercatat, `jumlah[nama]` menghasilkan `null`. Ekspresi `(jumlah[nama] ?? 0) + 1` memulai hitungan dari 0, lalu menambahkan satu. Jika hanya membutuhkan jumlah jenis setelah menghitung frekuensi, cukup gunakan `jumlah.length` tanpa membuat `Set` tambahan.

**Coba:** tambahkan `'Teh'` dan `'teh'` ke keranjang. Hasilnya lima barang, tiga jenis. Untuk memperlakukan keduanya sebagai satu jenis, samakan penulisan dengan `trim().toLowerCase()` sebelum menyimpan atau menghitung.

### Cek pemahaman

Coba `frekuensi("Teh, ,Teh, teh,");`. Berapa jenis dan berapa jumlah untuk masing-masing?

<details>
<summary>Buka jawaban dan alasannya</summary>

Ada **2 jenis**: `Teh: 2` dan `teh: 1`. Dua bagian kosong tidak dihitung. Spasi di tepi dibuang, tetapi huruf besar dan kecil tetap berbeda. Jika semua nama diubah ke huruf kecil dahulu, hasilnya satu jenis dengan jumlah 3.

</details>

## 10 · Fungsi dan parameter

### Kapan kita perlu membuat fungsi?

Misalkan kasir menghitung harga untuk sampo, teh, lalu roti. Rumusnya tetap sama: harga kali jumlah. Yang berubah hanya dua angkanya. Daripada menyalin rumus dan berisiko memperbaiki satu salinan saja, beri nama pada langkah itu dan panggil saat diperlukan.

Baca `int subtotal({required int harga, int n = 1})` pada contoh editor secara bertahap:

- `int` paling kiri menjelaskan jenis hasil yang akan diterima pemanggil.
- `subtotal` adalah nama yang dipakai untuk meminta perhitungan.
- Bagian di antara `(` dan `)` menjelaskan data yang diterima. Di sini `harga` wajib diberikan dan `n` otomatis bernilai 1 jika tidak disebutkan.
- Dalam `return harga * n;`, perkalian dikerjakan dahulu. Hasilnya dikirim kembali ke baris yang memanggil fungsi.

Misalnya `final teh = subtotal(harga: 3000);` menjadi seperti `final teh = 3000;` setelah fungsi selesai.

### Dari langkah berulang menjadi fungsi

Parameter adalah nama lokal di deklarasi fungsi; argumen adalah nilai pada saat fungsi dipanggil. `return` mengirim hasil ke pemanggil dan keluar dari fungsi. `print` hanya menampilkan nilai. Gunakan `return` jika hasil masih diperlukan untuk menghitung pajak.

```dart
int tambah(int awal, [int langkah = 1]) {
  final hasil = awal + langkah;
  return hasil;
}

void main() {
  print(tambah(4));
  print(tambah(4, 3));
}
```

Keluaran 5 dan 7. Tanda `[]` membuat parameter **posisi** kedua opsional. Variabel `hasil` hanya dikenal di dalam blok `tambah`; `main` tidak bisa membacanya langsung. Batas tempat nama bisa dipakai disebut *scope*. Bandingkan dengan parameter **bernama** di program berikut.

[Buka kalkulasi subtotal](../contoh/10_fungsi.dart). `hitungSubtotal` menerima harga dan jumlah, mengembalikan `int`, dan tidak membaca terminal. Pemanggil bebas memakai hasil itu untuk mencetak struk atau menghitung total.

- `{...}` pada daftar parameter menandai parameter bernama. `required` mewajibkan `harga`, sedangkan `jumlah` memakai 1 jika tidak diberikan.
- `=> harga * jumlah;` adalah bentuk ringkas fungsi yang mengembalikan satu ekspresi.
- `hitungTotal([sampo, teh])` menerima satu argumen posisi berupa daftar. Fungsi menjumlahkannya mulai dari 0, jadi daftar kosong menghasilkan 0.

**Coba di versi terminal:** tambahkan dua roti seharga Rp4000 per buah. Panggil `hitungSubtotal(harga: 4000, jumlah: 2)` dan sertakan hasilnya dalam daftar. Total sebelum pajak berubah dari Rp13000 menjadi Rp21000.

### Cek pemahaman

Dalam contoh editor, ubah `pesanan(5000, 2)` menjadi `pesanan(4000, 3)`. Apakah jumlah teh juga menjadi tiga?

<details>
<summary>Buka jawaban dan alasannya</summary>

Tidak. Nilai 3 diteruskan sebagai `n` hanya ketika menghitung sampo. Teh memakai nilai bawaan satu. Hasilnya Rp12000 untuk sampo ditambah Rp3000 untuk teh, sehingga totalnya Rp15000.

</details>

## 11 · Kapan `late` bekerja?

### Menyiapkan pekerjaan tanpa langsung mengerjakannya

Kasir bisa mencetak beberapa salinan satu struk. Kita ingin membuat kode struk **hanya jika** ada salinan yang dicetak, lalu memakai kode yang sama untuk semuanya. Ini berbeda dari memanggil fungsi pembuat kode di dalam setiap putaran.

Pada `late final kode = buatKode();`, `late` menunda pemanggilan fungsi hingga nilai `kode` pertama kali dibutuhkan. `final` mencegah pengisian ulang. Istilah **inisialisasi** berarti pemberian nilai pertama pada variabel.

| Peristiwa dalam `struk(2)` | Apakah `buatKode()` berjalan? |
| --- | --- |
| Deklarasi `kode` | Belum |
| Pesan sebelum pembacaan | Belum, pesan tidak memakai `kode` |
| Salinan pertama meminta `kode` | Ya, lalu hasilnya disimpan |
| Salinan kedua meminta `kode` | Tidak, gunakan hasil yang tersimpan |

Bedakan “belum dihitung” dengan “tidak ada”. Jika memang tidak semua struk punya kode, tipe `String?` lebih jelas untuk menyatakan kemungkinan itu.

### Membaca contoh

[Buka pembuat kode struk](../contoh/11_late.dart). Versi terminal mencetak satu struk dan satu salinan. Prediksi urutan keluaran versi tersebut, lalu cocokkan:

```text
Sebelum pembacaan pertama
Membuat kode
Struk: ALPRO-01
Salinan: ALPRO-01
```

`late final String kode = buatKode();` menunda evaluasi sampai `kode` pertama kali dibaca. Pembacaan kedua memakai hasil yang sama. Ini berbeda dari `String?`, yang memang mengizinkan ketiadaan nilai. Membaca variabel `late` tanpa penginisialisasi sebelum mengisinya dapat memicu kesalahan saat program berjalan.

**Latihan bab:** di editor, hapus `late` saja dan jalankan ulang. Baris `Membuat kode` sekarang muncul pertama. Pasang kembali `late`, lalu ubah `struk(2)` menjadi `struk(0)` agar tidak ada salinan yang membaca `kode`. Fungsi pembuat kode tidak dipanggil sama sekali. Untuk nilai yang selalu langsung dibutuhkan, pilih `final` biasa.

### Cek pemahaman

Bandingkan `struk(0);` dengan `struk(1);`. Pada percobaan mana tulisan `Membuat kode` muncul?

<details>
<summary>Buka jawaban dan alasannya</summary>

Hanya pada `struk(1)`. Dengan nol salinan, badan `for` tidak dijalankan sehingga tidak ada yang membaca `kode`. Pesan `Sebelum pembacaan pertama` tetap muncul pada kedua percobaan karena berada di luar perulangan.

</details>
