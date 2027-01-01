# 2. Mengolah banyak data

[Dasar](01_dasar.md) · [Daftar materi](../README.md) · [Berikutnya: praktikum](03_praktikum.md)

**Tujuan:** pilih cara mengulang pekerjaan, simpan data sesuai kebutuhan, dan pisahkan perhitungan dari tampilan.

## 07 · Perulangan dan akumulator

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

**Coba:** ubah target menjadi 6000. Perulangan `while` berjalan nol kali. Jika pekerjaan wajib dilakukan sekali sebelum kondisi diperiksa, gunakan `do { ... } while (kondisi);`.

## 08 · List: urutan dan indeks

**Referensi atau salinan?** Penugasan `final cadangan = nama;` tidak menggandakan isi daftar. Kedua variabel menunjuk daftar yang sama, sehingga `cadangan.clear()` turut mengosongkan `nama`. Gunakan `final cadangan = [...nama];` untuk menyalin elemen ke daftar baru. Salinan ini dangkal: jika suatu elemen merupakan objek yang bisa berubah, kedua daftar masih menunjuk objek tersebut.

Sebelum mengambil `nama.first`, pastikan `nama.isNotEmpty`. Untuk `nama[i]`, periksa kedua batas: `i >= 0 && i < nama.length`. Indeks `-1` tidak berarti elemen terakhir di Dart.

[Buka daftar peserta](../contoh/08_list.dart). `List<String>` menyimpan teks sesuai urutan dan boleh memuat duplikat. `final` mencegah variabel menunjuk ke daftar lain, tetapi isi daftar ini masih dapat diubah.

1. `add('Nina')` menambah peserta di akhir.
2. `nama[2] = 'Dodi'` mengganti peserta **ketiga** karena indeks pertama adalah 0.
3. `removeAt(1)` mengembalikan `Wiwi` dan menggeser Dodi serta Nina satu posisi ke kiri.
4. Perulangan memakai `i < nama.length`, bukan `<=`. Untuk tiga elemen, indeks yang sah hanya 0, 1, 2.

**Coba:** sisipkan `nama.insert(0, 'Ayu');` sesudah penghapusan. Daftar akhir harus berurutan Ayu, Joko, Dodi, Nina. Bila tidak memerlukan indeks, gunakan `for (final peserta in nama)`.

## 09 · Set dan Map: jenis atau jumlah?

[Buka penghitung barang](../contoh/09_set_map.dart). Untuk belanja `Sampo, Teh, Sampo`, ketiga koleksi menjawab pertanyaan berbeda:

| Pertanyaan | Bentuk data | Jawaban |
| --- | --- | --- |
| Barang apa yang dipindai kedua? | `List<String>` | `keranjang[1]` adalah Teh |
| Berapa jenis barang yang berbeda? | `Set<String>` | `jenis.length` adalah 2 |
| Berapa sampo yang dibeli? | `Map<String, int>` | `jumlah['Sampo']` adalah 2 |

Saat kunci belum tercatat, `jumlah[nama]` menghasilkan `null`. Ekspresi `(jumlah[nama] ?? 0) + 1` memulai hitungan dari 0, lalu menambahkan satu. Jika hanya membutuhkan jumlah jenis setelah menghitung frekuensi, cukup gunakan `jumlah.length` tanpa membuat `Set` tambahan.

**Coba:** tambahkan `'Teh'` dan `'teh'` ke keranjang. Hasilnya lima barang, tiga jenis. Untuk memperlakukan keduanya sebagai satu jenis, samakan penulisan dengan `trim().toLowerCase()` sebelum menyimpan atau menghitung.

## 10 · Fungsi dan parameter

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

**Coba:** tambahkan dua roti seharga Rp4000 per buah. Panggil `hitungSubtotal(harga: 4000, jumlah: 2)` dan sertakan hasilnya dalam daftar. Total sebelum pajak berubah dari Rp13000 menjadi Rp21000.

## 11 · Kapan `late` bekerja?

[Buka pembuat kode struk](../contoh/11_late.dart). Prediksi urutan keluaran, lalu cocokkan:

```text
Sebelum pembacaan pertama
Membuat kode
Struk: ALPRO-01
Salinan: ALPRO-01
```

`late final String kode = buatKode();` menunda evaluasi sampai `kode` pertama kali dibaca. Pembacaan kedua memakai hasil yang sama. Ini berbeda dari `String?`, yang memang mengizinkan ketiadaan nilai. Membaca variabel `late` tanpa penginisialisasi sebelum mengisinya dapat memicu kesalahan saat program berjalan.

**Latihan bab:** hapus `late` saja dan jalankan ulang. Baris `Membuat kode` sekarang muncul pertama. Pasang kembali `late`, lalu hapus kedua baris yang membaca `kode`: fungsi tidak dipanggil sama sekali. Untuk nilai yang selalu langsung dibutuhkan, pilih `final` biasa.
