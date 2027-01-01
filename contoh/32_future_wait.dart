// 32 · Penjadwalan dan konkurensi: berurutan vs Future.wait
// Berjalan di DartPad maupun terminal tanpa dart:io.

Future<int> hargaSampo() async {
  await Future<void>.delayed(const Duration(milliseconds: 60));
  print('Sampo tiba');
  return 5000;
}

Future<int> hargaTeh() async {
  await Future<void>.delayed(const Duration(milliseconds: 40));
  print('Teh tiba');
  return 3000;
}

Future<int> hargaRoti() async {
  await Future<void>.delayed(const Duration(milliseconds: 30));
  print('Roti tiba');
  return 2000;
}

Future<int> totalBerurutan() async {
  print('-- Berurutan: mulai');
  final sampo = await hargaSampo();
  final teh = await hargaTeh();
  final roti = await hargaRoti();
  return sampo + teh + roti;
}

Future<int> totalBersamaan() async {
  print('-- Bersamaan: mulai');
  final hasil = await Future.wait([hargaSampo(), hargaTeh(), hargaRoti()]);
  print('Urutan permintaan: $hasil');
  return hasil.reduce((a, b) => a + b);
}

Future<void> main() async {
  print('Total berurutan: Rp${await totalBerurutan()}');
  print('Total bersamaan: Rp${await totalBersamaan()}');
}
