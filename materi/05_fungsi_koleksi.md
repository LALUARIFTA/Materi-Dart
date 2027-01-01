# 5. Fungsi, koleksi, dan tipe lanjutan

[Dart lanjutan](04_lanjutan.md) · [Objek](06_objek.md) · [Daftar materi](../README.md)

**Tujuan:** olah teks pelanggan dengan aman, jadikan fungsi sebagai data, susun pipeline koleksi yang malas, manfaatkan fitur koleksi modern, batasi tipe generik, dan tambah perilaku lewat extension. Sepanjang bab kita menetap di warung yang sama: katalog sampo dan teh, kode produk, kupon diskon, serta struk belanja.

## 18 · String, regex, dan Unicode

[Buka validasi kode produk](../contoh/18_str_teks.dart). Sebuah kode sah jika terdiri dari dua huruf kapital, tanda hubung, lalu tepat tiga angka. Bagaimana membedakan `SA-101` dan `sa-101`? Gunakan ekspresi reguler untuk mencocokkan pola, lalu interpolasi untuk menampilkan hasilnya.

Interpolasi `$kode` menyisipkan variabel langsung ke dalam string. Untuk ekspresi seperti pemanggilan fungsi, wajib pakai kurung kurawal: `${sah(kode)}`. Menulis `$sah(kode)` hanya menyisipkan nama fungsi, lalu `(kode)` dicetak apa adanya. Kesalahan ini licik karena program tetap berjalan, hanya keluarannya salah.

Pola ditulis sebagai string mentah: `r'^[A-Z]{2}-\d{3}$'`. Awalan `r` mempertahankan garis miring terbalik dalam `\d` dan tidak memproses interpolasi. `RegExp.hasMatch` cukup untuk validasi karena kita hanya perlu jawaban benar/salah. Tanda `^` dan `$` menjamin seluruh kode cocok, bukan sebagiannya saja: `SB-0042` ditolak karena angkanya empat, `SA-10` ditolak karena kurang.

Dart menyimpan string sebagai unit kode UTF-16. Huruf `𠮷` terdiri dari dua unit kode tetapi satu titik kode Unicode (*rune*). Karena itu `'Teh 𠮷'.length` bernilai 6, sedangkan jumlah rune adalah 5. Satu karakter yang dilihat pengguna bahkan bisa terdiri dari beberapa rune, misalnya huruf dan aksen gabungan.

**Coba:** ubah pola menjadi `r'^[A-Z]{2}-\d{3,4}$'`. Sekarang keluar `SB-0042 sah: true`, sementara `SA-10` tetap false karena hanya dua digit.

## 19 · Fungsi dan closure

[Buka aturan diskon](../contoh/19_fungsi_closure.dart). Tiap kupon warung punya rumus potongan berbeda. Alih-alih if-else panjang, simpan rumus sebagai nilai: `typedef Diskon = int Function(int total);` menyatakan tipe fungsi. Fungsi `flat`, `persen`, dan hasil `bertingkat` semuanya bertipe itu, sehingga bisa dikumpulkan dalam satu daftar dan dikirim ke `cetak` sebagai callback.

`bertingkat(120000)` memperlihatkan closure: fungsi di dalam fungsi yang "membawa" variabel `batas` dari lingkungannya. Closure tidak menyalin nilai; ia membaca variabel terkini. Ini terlihat pada kupon bonus yang menutup `var bonus = 2000;`, lalu variabel itu diubah menjadi 3000 sebelum kupon dipanggil. Hasilnya potongan Rp3000, bukan Rp2000.

| Kupon | Dipanggil dengan Rp150000 | Bayar |
| --- | --- | --- |
| flat | potongan Rp10000 | Rp140000 |
| persen | potongan Rp15000 | Rp135000 |
| bertingkat(120000) | potongan Rp5000 | Rp145000 |

Kesalahan umum: mengirim fungsi dengan tanda tangan berbeda, misalnya `int Function(String)`, sehingga analisis menolaknya — tipe fungsi memang ada untuk menangkap ini sebelum program berjalan. Kesalahan lain: menyangka closure menyimpan salinan nilai, padahal yang tersimpan adalah akses ke variabel itu.

**Coba:** buat kupon gabungan `(total) => flat(total) + persen(total)` dan cetak dengan Rp150000. Jawaban: bayar Rp125000 karena potongan Rp10000 dan Rp15000 berkurang sekaligus.

## 20 · Pipeline Iterable yang malas

[Buka pipeline bonus](../contoh/20_iterable_pipeline.dart). `map` dan `where` tidak segera bekerja. Keduanya mengembalikan `Iterable` yang baru menghitung saat ditelusuri. Karena itu baris pertama keluaran menunjukkan fungsi dipanggil 0 kali: pipeline sudah dibangun, belum ada data mengalir. Baru ketika `fold` meminta satu per satu, `beriBonus` dipanggil tiga kali dan pembanding `where` dipanggil untuk tiap hasilnya.

Sifat malas ini menghemat kerja saat Anda mengambil sebagian saja (`take`, `first`), tetapi menipu ketika pipeline ditelusuri dua kali: seluruh fungsi dijalankan ulang. Simpan hasil dengan `toList()` bila data akan dipakai berulang.

Untuk menjumlah, `fold(0, (jumlah, nilai) => jumlah + nilai)` membawa nilai awal. Nilai awal itulah yang menyelamatkan daftar kosong: hasilnya 0, bukan kesalahan. Sebaliknya `reduce` tanpa nilai awal melempar `StateError` saat daftar kosong; contoh menangkapnya agar program tetap berjalan.

```text
Pipeline dibuat, fungsi dipanggil 0 kali
Total: Rp11000, fungsi dipanggil 3 kali
Daftar kosong: 0
reduce gagal: daftar kosong tanpa nilai awal
```

Kesalahan umum: menganggap `map` mengubah daftar asal. Ia tidak pernah mengubahnya; daftar `harga` tetap [6000, 3000, 7000].

**Coba:** tambahkan 2000 ke daftar harga, prediksikan dulu, baru jalankan. Jawaban: total tetap Rp11000 karena penyaring menolak nilai itu, tetapi fungsi dipanggil 4 kali — elemen baru tetap melewati `map`.

## 21 · Koleksi modern dan operator null-aware

[Buka penyusun struk](../contoh/21_koleksi_modern.dart). Struk berisi baris wajib dan baris bersyarat: voucher mungkin belum dipilih, promo bisa berubah. Menyusunnya dengan banyak `add` dan `if` membuat kode berserakan. Di dalam literal list, Dart menyediakan collection `for`, collection `if`, spread `...`, dan spread aman `...?`.

- `for (final item in keranjang) '...'` menghasilkan satu baris per elemen.
- `if (voucher != null) 'Voucher: -Rp$voucher'` menyisipkan baris hanya saat syarat benar; saat voucher masih null, barisnya hilang tanpa if-else di luar daftar.
- `...?bonus` menyisipkan seluruh isi bonus, atau tidak menyisipkan apa pun bila bonus null. Spread biasa `...bonus` ditolak oleh analyzer bila tipe koleksi masih nullable.
- `voucher ?? 0` menghasilkan nilai pengganti untuk perhitungan saat ini tanpa mengubah isi variabel.
- `voucher ??= 1000` mengisi variabel hanya bila masih null. Jika pelanggan sudah memilih Rp1500, nilainya utuh.

Struk pertama menampilkan dua bonus dan total Rp8000. Pengisian voucher berikutnya tidak mengubah teks struk yang sudah dibentuk. Pada struk kedua, `bonus` tidak diberikan, tetapi voucher Rp1500 menghasilkan total Rp6500.

**Coba:** ganti panggilan kedua menjadi `cetak(voucher: 0);`. Keluaran memuat baris voucher bernilai nol dan total Rp8000. Voucher berikutnya tetap Rp0 karena nol bukan `null`.

## 22 · Generik dengan batasan tipe

[Buka kardus serbaguna](../contoh/22_generik.dart). Satu `Kardus` harus bisa menyimpan buah maupun alat tanpa menulis dua kelas. Tanpa generik, kita tergoda memakai `List<Object>` lalu cast di tiap pemakaian — kesalahan tipe baru ketahuan saat program berjalan. `class Kardus<T extends Terukur>` menyelesaikan dua masalah sekaligus: pemanggil menetapkan tipe isinya, dan batasan `extends Terukur` menjamin setiap isi punya `berat()`.

Batasan itulah yang membuat `totalBerat()` sah: compiler tahu `b.berat()` ada pada setiap `T`. Tanpa batasan eksplisit, `T` memiliki batas atas `Object?`, dan pemanggilan `berat()` gagal dianalisis.

Karena `Kardus<Buah>` menolak `Alat`, kesalahan salah masuk terdeteksi sebelum program berjalan — baris yang mencoba memasukkan `Alat` ke kardus buah sengaja dikomentari di contoh. `terakhir()` mengembalikan `T?`: kardus kosong tidak punya isi, dan pemanggil memakai `?.nama`.

| Pemanggilan | Isi | totalBerat() |
| --- | --- | --- |
| `Kardus<Buah>` | Apel 150 g, Jeruk 120 g | 270 |
| `Kardus<Alat>` | Obeng 80 g | 80 |

Kesalahan umum: tanpa sadar menulis `Kardus<Terukur>`, sehingga buah dan alat bercampur — sah menurut compiler, tetapi tidak sesuai maksud. Generik menegakkan maksud Anda, bukan sekadar menghapus cast.

**Coba:** buat `final campur = Kardus<Terukur>();`, isi apel, jeruk, dan obeng. Jawaban: `totalBerat()` menghasilkan 350 gram dan `terakhir()` adalah Obeng; compiler menerima semuanya karena ketiganya Terukur.

## 23 · Extension method dan promosi null-safety

[Buka utilitas warung](../contoh/23_extension.dart). Tipe dari pustaka inti kadang butuh perilaku tambahan tanpa boleh diubah. Extension menambah anggota seolah-olah milik tipe aslinya: `8000.rp`, `harga.total`, `'Dodi Prasetyo'.inisial`. Extension `on Iterable<int>` bahkan merapikan pipeline bab sebelumnya menjadi satu properti `total`.

Extension diselesaikan saat kompilasi berdasarkan tipe statis penerima. Karena itu ia bukan polimorfisme: tidak ada pencarian saat berjalan, dan tidak menimpa anggota asli bila namanya bentrok. Perilaku yang benar-benar berganti menurut objek dibahas di bab objek berikutnya lewat pewarisan.

Pada extension `on String?`, penerima bisa null. `this` tidak bisa dipromosikan langsung, jadi contoh menyalinnya ke lokal `s`; setelah `s == null` terpangkas, `s` diketahui bukan null dan boleh dipakai. Pola sama berlaku di `main`: di dalam `if (pembeli != null)`, variabel lokal `pembeli` dipromosikan menjadi `String`, sehingga `toUpperCase()` dipanggil tanpa `!`.

Jika penerima bertipe `Object`, analyzer tidak menemukan extension khusus `String`. Dengan `dynamic`, pemeriksaan justru ditunda hingga program berjalan, tetapi metode extension tidak ikut dicari. Panggilan `inisial` pada string lewat `dynamic` dapat menghasilkan `NoSuchMethodError`.

**Coba:** cetak `print(<int>[].rata);`. Jawaban: keluar `null` — `isEmpty` mengembalikan true sebelum pembagian dijalankan, tanpa kesalahan.
