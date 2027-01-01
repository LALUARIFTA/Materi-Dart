void main() {
  final keranjang = ['Sampo', 'Teh', 'Sampo'];
  final Set<String> jenis = keranjang.toSet();
  final jumlah = <String, int>{};
  for (final nama in keranjang) {
    jumlah[nama] = (jumlah[nama] ?? 0) + 1;
  }

  print('${keranjang.length} barang, ${jenis.length} jenis');
  for (final entri in jumlah.entries) {
    print('${entri.key}: ${entri.value}');
  }
}
