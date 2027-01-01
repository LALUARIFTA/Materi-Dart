class Barang {
  final String nama;
  final int harga;

  const Barang(this.nama, this.harga);

  int subtotal(int jumlah) => harga * jumlah;
}

void main() {
  const katalog = [Barang('Sampo', 5000), Barang('Teh', 3000)];
  final terjangkau = katalog.where((barang) => barang.harga <= 4000);
  for (final barang in terjangkau) {
    print('${barang.nama} x 2 = Rp${barang.subtotal(2)}');
  }
}
