int hitungSubtotal({required int harga, int jumlah = 1}) => harga * jumlah;

int hitungTotal(List<int> subtotal) {
  var total = 0;
  for (final nilai in subtotal) {
    total += nilai;
  }
  return total;
}

void main() {
  final sampo = hitungSubtotal(harga: 5000, jumlah: 2);
  final teh = hitungSubtotal(harga: 3000);
  final total = hitungTotal([sampo, teh]);
  print('Sampo: Rp$sampo, teh: Rp$teh');
  print('Total sebelum pajak: Rp$total');
}
