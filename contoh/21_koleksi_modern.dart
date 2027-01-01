// Collection if/for, spread, dan operator null-aware saat menyusun struk.
class Item {
  final String nama;
  final int harga;

  const Item(this.nama, this.harga);
}

void cetak({int? voucher, List<String>? bonus}) {
  const keranjang = [Item('Teh', 3000), Item('Sampo', 5000)];
  final subtotal = keranjang.fold<int>(0, (t, i) => t + i.harga);

  final struk = [
    '=== STRUK ===',
    for (final item in keranjang) '${item.nama}: Rp${item.harga}',
    if (voucher != null) 'Voucher: -Rp$voucher', // null: baris dilewati
    ...?bonus, // aman walau bonus null
    '==============',
    'Total: Rp${subtotal - (voucher ?? 0)}',
  ];
  print(struk.join('\n'));

  voucher ??= 1000;
  print('Voucher berikutnya: Rp$voucher');
}

void main() {
  cetak(bonus: ['Stiker', 'Kantong']);
  cetak(voucher: 1500);
}
