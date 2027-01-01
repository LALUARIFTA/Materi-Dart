abstract interface class MetodeBayar {
  String get label;

  int biaya(int jumlah);

  String proses(int jumlah);
}

class Tunai implements MetodeBayar {
  @override
  final String label = 'Tunai';

  @override
  int biaya(int jumlah) => 0;

  @override
  String proses(int jumlah) => 'Terima uang Rp$jumlah';
}

class QRIS implements MetodeBayar {
  @override
  final String label = 'QRIS';

  @override
  int biaya(int jumlah) => jumlah * 7 ~/ 1000;

  @override
  String proses(int jumlah) => 'Pembayaran QRIS disetujui';
}

class MesinKasir {
  MetodeBayar metode;

  MesinKasir(this.metode);

  String bayar(int total) {
    final biaya = metode.biaya(total);
    final keterangan = biaya == 0 ? 'tanpa biaya' : 'biaya Rp$biaya';
    return '[${metode.label}] ${metode.proses(total)} ($keterangan)';
  }
}

void main() {
  final mesin = MesinKasir(Tunai());
  print(mesin.bayar(50000));

  mesin.metode = QRIS();
  print(mesin.bayar(50000));
}
