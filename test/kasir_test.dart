import '../contoh/46_kasir.dart';

void main() {
  final toko = Toko();
  void cekStok(int sampo, int teh) {
    if (toko.stok('Sampo') != sampo || toko.stok('Teh') != teh) {
      throw StateError('Stok seharusnya $sampo sampo dan $teh teh');
    }
  }

  for (final isi in <Map<String, int>>[
    {},
    {'Teh': 1, 'Roti': 2},
    {'Sampo': 1, 'Teh': 0},
    {'Teh': -1},
    {'Teh': 1, 'Sampo': 3},
  ]) {
    if (toko.bayar(isi, 50000) is! Ditolak) {
      throw StateError('Keranjang tidak sah diterima: $isi');
    }
    cekStok(2, 3);
  }

  const pesanan = {'Sampo': 2, 'Teh': 1};
  if (toko.bayar(pesanan, 14299) is! Ditolak) {
    throw StateError('Pembayaran kurang Rp1 diterima');
  }
  cekStok(2, 3);
  if (toko.bayar(pesanan, 14300) case Lunas(total: 14300, kembali: 0)) {
    cekStok(0, 2);
  } else {
    throw StateError('Pembayaran pas tidak menghasilkan struk yang benar');
  }
  if (toko.bayar({'Teh': 1, 'Sampo': 1}, 10000) is! Ditolak) {
    throw StateError('Barang yang sudah habis dijual kembali');
  }
  cekStok(0, 2);
}
