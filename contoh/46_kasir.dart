sealed class Hasil {}

final class Ditolak extends Hasil {
  final String alasan;
  Ditolak(this.alasan);
}

final class Lunas extends Hasil {
  final int total;
  final int kembali;
  Lunas(this.total, this.kembali);
}

class Toko {
  final _harga = {'Sampo': 5000, 'Teh': 3000};
  final _stok = {'Sampo': 2, 'Teh': 3};

  int? stok(String nama) => _stok[nama];

  Hasil bayar(Map<String, int> keranjang, int tunai) {
    if (keranjang.isEmpty) return Ditolak('Keranjang kosong');
    var subtotal = 0;
    for (final MapEntry(key: nama, value: jumlah) in keranjang.entries) {
      final harga = _harga[nama];
      if (harga == null) return Ditolak('$nama tidak dikenal');
      if (jumlah <= 0) return Ditolak('Jumlah harus positif');
      if (jumlah > _stok[nama]!) return Ditolak('Stok $nama kurang');
      subtotal += harga * jumlah;
    }
    final pajak = (subtotal * 10 + 50) ~/ 100;
    final total = subtotal + pajak;
    if (tunai < total) return Ditolak('Kurang Rp${total - tunai}');

    // Semua syarat telah lolos. Baru sekarang kurangi stok.
    keranjang.forEach((nama, jumlah) {
      _stok[nama] = _stok[nama]! - jumlah;
    });
    return Lunas(total, tunai - total);
  }
}

void main() {
  final toko = Toko();
  void coba(Map<String, int> isi, int tunai) {
    final pesan = switch (toko.bayar(isi, tunai)) {
      Ditolak(:final alasan) => 'Ditolak: $alasan',
      Lunas(:final total, :final kembali) => 'Total Rp$total, kembali Rp$kembali',
    };
    print(pesan);
    print('Sisa sampo: ${toko.stok("Sampo")}, teh: ${toko.stok("Teh")}');
  }

  const pesanan = {'Sampo': 2, 'Teh': 1};
  coba(pesanan, 14000);
  coba(pesanan, 15000);
  coba({'Teh': 1, 'Sampo': 1}, 10000);
}
