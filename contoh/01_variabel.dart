void main() {
  const harga = 5000;
  String produk = 'Sampo';
  var jumlah = 2;
  jumlah++;

  final subtotal = harga * jumlah;
  final bool dapatBonus = subtotal >= 15000;
  final double rataRata = subtotal / jumlah;

  print('$produk: $jumlah buah');
  print('Subtotal: Rp$subtotal');
  print('Rata-rata per buah: Rp$rataRata');
  print('Dapat bonus: $dapatBonus');
}
