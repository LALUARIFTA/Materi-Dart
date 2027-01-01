({int total, int jumlah}) ringkas(List<int> harga) {
  var total = 0;
  for (final nilai in harga) {
    total += nilai;
  }
  return (total: total, jumlah: harga.length);
}

void main() {
  final (:total, :jumlah) = ringkas([5000, 3000, 5000]);
  print('$jumlah barang seharga Rp$total');
  if (jumlah > 0) {
    print('Rata-rata: Rp${(total / jumlah).toStringAsFixed(2)}');
  }
}
