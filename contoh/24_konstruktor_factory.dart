class Produk {
  final String nama;
  final int harga;

  const Produk._(this.nama, this.harga);

  factory Produk.buat(String nama, int harga) {
    final namaBersih = nama.trim();
    if (namaBersih.isEmpty) {
      throw ArgumentError.value(nama, 'nama', 'tidak boleh kosong');
    }
    if (harga <= 0) {
      throw ArgumentError.value(harga, 'harga', 'harus lebih dari 0');
    }
    return Produk._(namaBersih, harga);
  }

  Produk denganDiskon(int persen) {
    if (persen < 0 || persen >= 100) {
      throw ArgumentError.value(persen, 'persen', 'harus 0 sampai 99');
    }
    return Produk.buat(nama, harga - harga * persen ~/ 100);
  }
}

void main() {
  final teh = Produk.buat('  Teh Kotak  ', 4000);
  print('${teh.nama}: Rp${teh.harga}');

  final promo = teh.denganDiskon(25);
  print('${promo.nama}: Rp${promo.harga}');
  print('Teh lama tetap Rp${teh.harga}');

  const uji = [('', 3000), ('Roti', 0)];
  for (final (nama, harga) in uji) {
    try {
      Produk.buat(nama, harga);
    } on ArgumentError catch (e) {
      print('Ditolak: ${e.message}');
    }
  }
}
