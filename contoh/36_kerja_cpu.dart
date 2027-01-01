import 'dart:math';

Future<int> jumlahBertahap(List<int> berat, int ukuran) async {
  if (ukuran <= 0) throw ArgumentError.value(ukuran, 'ukuran');
  var total = 0;
  for (var awal = 0; awal < berat.length; awal += ukuran) {
    final akhir = min(awal + ukuran, berat.length);
    for (var i = awal; i < akhir; i++) {
      total += berat[i];
    }
    print('Diproses: $akhir dari ${berat.length}');
    if (akhir < berat.length) {
      await Future<void>.delayed(Duration.zero);
    }
  }
  return total;
}

Future<void> main() async {
  final berat = List.generate(10000, (i) => 100 + i % 3);
  final tugas = jumlahBertahap(berat, 3000);
  print('Menunggu sisa paket');
  final total = await tugas;
  print('Total: $total gram');
}
