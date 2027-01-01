import 'dart:async';
import 'dart:convert';

// Setiap bagian bernomor juga ditampilkan di panel kode website.
// 01
void belanja(int harga, int jumlah) {
  const produk = 'Sampo';
  jumlah++;
  final total = harga * jumlah;
  final bool bonus = total >= 15000;

  print('$produk: $jumlah buah');
  print('Subtotal: Rp$total');
  print('Bonus: $bonus');
}

// 02
void sapa(String input) {
  final nama = input.trim();
  final sapaan = nama.isEmpty ? 'Tamu' : nama;
  print('Selamat datang, $sapaan!');
}

// 03
void hitung(num a, num b) {
  print('Jumlah: ${a + b}');
  print('Selisih: ${a - b}');
  print('Hasil kali: ${a * b}');
  if (b == 0) {
    print('Pembagi nol.');
    return;
  }
  print('Hasil bagi: ${a / b}');
  print('Modulo: ${a % b}');
}

// 04
void logika(bool a, bool b) {
  print('a && b: ${a && b}');
  print('a || b: ${a || b}');
  print('!a: ${!a}');
}

// 05
void tentukanGrade(int nilai) {
  if (nilai >= 90) {
    print('Grade: A+');
  } else if (nilai >= 80) {
    print('Grade: A');
  } else if (nilai >= 70) {
    print('Grade: B+');
  } else if (nilai >= 60) {
    print('Grade: B');
  } else if (nilai >= 50) {
    print('Grade: C+');
  } else if (nilai >= 40) {
    print('Grade: C');
  } else if (nilai >= 30) {
    print('Grade: D');
  } else if (nilai >= 20) {
    print('Grade: E');
  } else {
    print('Grade: F');
  }
}

// 06
void menu(String pilihan) {
  final pesan = switch (pilihan.trim()) {
    '1' => 'Masukkan nama barang.',
    '2' => 'Siapkan uang tunai.',
    '0' => 'Sampai jumpa!',
    _ => 'Menu tidak tersedia.',
  };
  print(pesan);
}

// 07
void menabung(int target) {
  var total = 0;
  for (var hari = 1; hari <= 3; hari++) {
    total += hari * 1000;
    print('Hari $hari: Rp$total');
  }
  var tambahan = 0;
  while (total < target) {
    total += 1000;
    tambahan++;
  }
  print('Saldo akhir: Rp$total');
  print('Hari tambahan: $tambahan');
}

// 08
void peserta(String baru, int indeks) {
  final nama = ['Joko', 'Wiwi', 'Dodo'];
  nama.add(baru);
  nama[2] = 'Dodi';
  final keluar = nama.removeAt(indeks);
  print('Keluar: $keluar');
  print('Tersisa: $nama');
}

// 09
void frekuensi(String teks) {
  final barang = teks.split(',')
      .map((s) => s.trim())
      .where((s) => s.isNotEmpty);
  final jumlah = <String, int>{};
  for (final nama in barang) {
    jumlah[nama] = (jumlah[nama] ?? 0) + 1;
  }
  print('Jenis: ${barang.toSet().length}');
  print(jumlah);
}

// 10
void pesanan(int harga, int jumlah) {
  int subtotal({required int harga, int n = 1}) {
    return harga * n;
  }

  final sampo = subtotal(harga: harga, n: jumlah);
  final teh = subtotal(harga: 3000);
  print('Sampo: Rp$sampo');
  print('Teh: Rp$teh');
  print('Total: Rp${sampo + teh}');
}

// 11
void struk(int salinan) {
  String buatKode() {
    print('Membuat kode');
    return 'ALPRO-01';
  }

  late final kode = buatKode();
  print('Sebelum pembacaan pertama');
  for (var i = 0; i < salinan; i++) {
    print('Salinan ${i + 1}: $kode');
  }
}

// 12
void daftar(String kedua, String ketiga) {
  final barang = ['Sampo'];
  for (final nama in [kedua, ketiga]) {
    if (nama.trim().isEmpty) {
      print('Nama tidak boleh kosong.');
      return;
    }
    barang.add(nama.trim());
  }
  for (var i = 0; i < barang.length; i++) {
    print('${i + 1}. ${barang[i]}');
  }
}

// 13
void kasir(int tunai, int jumlah, int harga) {
  final subtotal = jumlah * harga;
  final pajak = (subtotal * 10 + 50) ~/ 100;
  final total = subtotal + pajak;
  print('Subtotal: Rp$subtotal');
  print('Pajak (10%): Rp$pajak');
  print('Total: Rp$total');
  if (tunai < total) {
    print('Kurang: Rp${total - tunai}');
  } else {
    print('Kembalian: Rp${tunai - total}');
  }
}

// 14
void saring(int batas) {
  const katalog = [Barang('Sampo', 5000), Barang('Teh', 3000)];
  final murah = katalog.where((b) => b.harga <= batas);
  if (murah.isEmpty) print('Tidak ada yang sesuai.');
  for (final b in murah) {
    print('${b.nama} x 2 = Rp${b.subtotal(2)}');
  }
}

class Barang {
  final String nama;
  final int harga;
  const Barang(this.nama, this.harga);
  int subtotal(int jumlah) => harga * jumlah;
}

// 15
void ringkasan(int a, int b, int c) {
  final data = (total: a + b + c, jumlah: 3);
  final (:total, :jumlah) = data;
  final rata = total / jumlah;
  print('$jumlah barang seharga Rp$total');
  print('Rata-rata: Rp${rata.toStringAsFixed(2)}');
}

// 16
void bacaProduk(String teks) {
  try {
    final Object? data = jsonDecode(teks);
    final hasil = switch (data) {
      {'nama': String nama, 'harga': int harga} when harga > 0 =>
        '$nama: Rp$harga',
      _ => 'Data produk tidak sesuai.',
    };
    print(hasil);
  } on FormatException {
    print('Sintaks JSON tidak valid.');
  }
}

// 17
Future<void> cekStok(int tersedia) async {
  print('Meminta stok');
  final permintaan = Future.delayed(
    const Duration(milliseconds: 600),
    () => tersedia,
  );
  print('Menyiapkan tampilan');
  final stok = await permintaan;
  print('Stok tersedia: $stok');
}

// Akhir demo
Future<String> jalankan(int nomor, List<Object> input) async {
  final baris = <String>[];
  await runZoned(
    () async {
      switch ((nomor, input)) {
        case (1, [int a, int b]): belanja(a, b);
        case (2, [String a]): sapa(a);
        case (3, [num a, num b]): hitung(a, b);
        case (4, [bool a, bool b]): logika(a, b);
        case (5, [int a]): tentukanGrade(a);
        case (6, [String a]): menu(a);
        case (7, [int a]): menabung(a);
        case (8, [String a, int b]): peserta(a, b);
        case (9, [String a]): frekuensi(a);
        case (10, [int a, int b]): pesanan(a, b);
        case (11, [int a]): struk(a);
        case (12, [String a, String b]): daftar(a, b);
        case (13, [int a, int b, int c]): kasir(a, b, c);
        case (14, [int a]): saring(a);
        case (15, [int a, int b, int c]): ringkasan(a, b, c);
        case (16, [String a]): bacaProduk(a);
        case (17, [int a]): await cekStok(a);
        default: throw ArgumentError('Periksa masukan demo $nomor.');
      }
    },
    zoneSpecification: ZoneSpecification(
      print: (_, _, _, teks) => baris.add(teks),
    ),
  );
  return baris.join('\n');
}
