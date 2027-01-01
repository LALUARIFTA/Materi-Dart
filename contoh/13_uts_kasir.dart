import 'dart:io';

int? bacaBulat(String label, {required int minimal, required int maksimal}) {
  stdout.write('$label: ');
  final angka = int.tryParse(stdin.readLineSync() ?? '', radix: 10);
  if (angka == null || angka < minimal || angka > maksimal) {
    print('Masukkan bilangan bulat dari $minimal sampai $maksimal.');
    return null;
  }
  return angka;
}

void main() {
  final tunai = bacaBulat('Tunai (Rp)', minimal: 0, maksimal: 1000000000);
  if (tunai == null) return;
  final jumlah = bacaBulat('Jumlah sampo', minimal: 1, maksimal: 100);
  if (jumlah == null) return;
  final harga = bacaBulat('Harga satuan (Rp)', minimal: 1, maksimal: 1000000);
  if (harga == null) return;

  // Tarif untuk latihan. Tambahkan 50 sebelum membagi 100 agar setengah
  // rupiah dibulatkan ke atas, tanpa mengubah nominal menjadi double.
  const tarif = 10;
  final subtotal = jumlah * harga;
  final pajak = (subtotal * tarif + 50) ~/ 100;
  final total = subtotal + pajak;

  print('--- Kasir UKM PC ---');
  print('Sampo: $jumlah x Rp$harga');
  print('Subtotal: Rp$subtotal');
  print('Pajak latihan ($tarif%): Rp$pajak');
  print('Total: Rp$total');
  print('Tunai: Rp$tunai');
  if (tunai < total) {
    print('Kurang: Rp${total - tunai}');
  } else {
    print('Kembalian: Rp${tunai - total}');
  }
}
