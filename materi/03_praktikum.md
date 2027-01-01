# 3. Praktikum UKM PC: dari daftar belanja ke struk

[Pengolahan data](02_pengolahan_data.md) · [Daftar materi](../README.md) · [Berikutnya: Dart lanjutan](04_lanjutan.md)

**Tujuan:** gabungkan masukan terminal, validasi, perulangan, dan percabangan. Coba tulis algoritma sendiri sebelum membuka solusi. Dua program ini berdiri sendiri: data praktikum pertama tidak otomatis tersimpan untuk UTS.

## 12 · Pertemuan kedua (luring): daftar barang

**Prasyarat:** `List`, `while`, `continue`, dan perbedaan antara teks kosong dengan `null`. Di editor, ubah dua argumen `daftar("Teh", "Roti")`. Untuk mencoba perilaku **meminta ulang** masukan kosong, buka tab **Kode terminal**, muat versi terminal ke editor, lalu ubah daftar `masukan` menjadi `["", " Teh ", "Roti"]`.

Mulai dengan satu barang, `Sampo`. Minta dua nama lagi, lalu cetak daftar bernomor. Spasi di awal dan akhir harus dibuang. Baris kosong tidak boleh mengisi satu tempat. Jika masukan berakhir sebelum lengkap, hentikan program dengan pesan yang jelas.

```sh
dart run contoh/12_daftar_barang.dart
```

```text
Barang ke-2: Teh
Barang ke-3: Roti
Daftar belanja:
1. Sampo
2. Teh
3. Roti
```

**Cara menelusuri [solusi](../contoh/12_daftar_barang.dart):** nilai `barang.length` sekaligus menentukan nomor pertanyaan dan kapan program berhenti. Bila hanya spasi, `continue` melewati `add()` sehingga nomor tidak berubah. Bila `readLineSync()` menghasilkan `null`, `return` mengakhiri `main()`. Meminta input lagi saat sudah EOF dapat menyebabkan perulangan tanpa akhir.

**Uji mandiri:** masukkan baris kosong, `  Teh  `, lalu `Teh`. Hasil akhir tetap tiga baris: Sampo, Teh, Teh. Jangan mengganti `List` dengan `Set` jika setiap pembelian harus tercatat.

## 13 · UTS ALPRO kelas A–B: kasir satu produk

Di editor web, `kasir(20000, 3, 5000)` langsung menerima tiga bilangan sah. Untuk menguji penolakan masukan mentah seperti `abc` atau `1.5`, gunakan **Kode terminal → Muat versi terminal ke editor** dan ubah `masukan` menjadi `["10000", "1.5", "5000"]`. Perhatikan bahwa versi ini menolak jumlah sebelum membaca harga.

Buat struk pembelian sampo. Masukkan tiga bilangan bulat desimal tanpa awalan `Rp`, titik ribuan, atau koma. Tekan Enter setelah setiap nilai.

| Urutan | Masukan | Batas latihan | Contoh |
| --- | --- | ---: | ---: |
| 1 | Uang tunai (rupiah) | 0–1.000.000.000 | 20000 |
| 2 | Jumlah barang | 1–100 | 3 |
| 3 | Harga satuan sebelum pajak (rupiah) | 1–1.000.000 | 5000 |

Tarif **10% hanya untuk simulasi kelas**, bukan acuan pajak yang berlaku. Hitung pajak sekali atas seluruh subtotal dan bulatkan ke rupiah terdekat; tepat setengah rupiah dibulatkan ke atas.

1. Kalikan jumlah dan harga satuan: `3 × 5000 = 15000`.
2. Hitung pajak: `15000 × 10 / 100 = 1500`.
3. Tambahkan pajak ke subtotal: `15000 + 1500 = 16500`.
4. Bandingkan tunai dengan total. Jika cukup, tampilkan kembalian `20000 − 16500 = 3500`. Jika kurang, tampilkan kekurangannya, bukan kembalian negatif.

```sh
dart run contoh/13_uts_kasir.dart
```

```text
Tunai (Rp): 20000
Jumlah sampo: 3
Harga satuan (Rp): 5000
--- Kasir UKM PC ---
Sampo: 3 x Rp5000
Subtotal: Rp15000
Pajak latihan (10%): Rp1500
Total: Rp16500
Tunai: Rp20000
Kembalian: Rp3500
```

### Mengapa ada `+ 50` dalam [solusi kasir](../contoh/13_uts_kasir.dart)?

Untuk angka nonnegatif, `(subtotal * tarif + 50) ~/ 100` menambahkan setengah satuan sebelum memotong pecahan. Saat subtotal Rp1004, pajaknya Rp100,4 dan hasil bulatnya Rp100. Saat subtotal Rp1005, pajaknya Rp100,5 dan hasilnya Rp101. Semua nominal tetap bertipe `int`.

### Kasus uji sebelum mengumpulkan

Tanda `/` di tabel memisahkan baris input. Program berhenti saat menemukan masukan tidak valid, tanpa mencetak struk.

| Tunai / jumlah / harga | Hasil yang harus terlihat |
| --- | --- |
| `11000 / 2 / 5000` | Total Rp11000, kembalian Rp0 |
| `10000 / 2 / 5000` | Kurang Rp1000 |
| `2000 / 1 / 1005` | Pajak Rp101, kembalian Rp894 |
| `10000 / 0` atau `10000 / 1.5` | Jumlah ditolak |
| `-1` atau `abc` | Tunai ditolak |
| `10000 / 2 / 0` | Harga ditolak |

### Tantangan: lebih dari satu jenis barang

Gabungkan daftar dan fungsi dari bab 2. Simpan harga satuan per nama dalam `Map<String, int>`. Tolak barang yang tidak ada di katalog, hitung subtotal tiap jenis, lalu kenakan pajak **sekali** setelah semua subtotal dijumlahkan.

Cek jawaban dengan dua sampo @Rp5000 dan satu teh @Rp3000, dibayar Rp15000. Struk harus menunjukkan subtotal Rp13000, pajak Rp1300, dan kembalian Rp700. Jelaskan mengapa menghitung pajak per barang bisa memberi hasil lain saat ada pembulatan.
