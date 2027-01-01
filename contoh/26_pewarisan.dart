class Pegawai {
  final String nama;
  final int gajiPokok;

  Pegawai(this.nama, this.gajiPokok);

  int get totalGaji => gajiPokok;

  String slip() => '$nama: Rp$totalGaji';
}

class Kasir extends Pegawai {
  final int transaksi;

  Kasir(super.nama, super.gajiPokok, this.transaksi);

  @override
  int get totalGaji => gajiPokok + transaksi * 500;

  @override
  String slip() => '${super.slip()} (kasir, $transaksi transaksi)';
}

class Manajer extends Pegawai {
  Manajer(super.nama, super.gajiPokok);

  @override
  int get totalGaji => gajiPokok + gajiPokok ~/ 10;
}

void main() {
  final pegawai = <Pegawai>[
    Kasir('Dewi', 3000000, 40),
    Manajer('Budi', 5000000),
  ];

  for (final orang in pegawai) {
    print(orang.slip());
  }
  print('Total gaji dibayar: Rp${pegawai.fold(0, (t, p) => t + p.totalGaji)}');
}
