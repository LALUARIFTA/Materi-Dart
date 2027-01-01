Future<int> ambilStok() async {
  // Simulasi waktu tunggu tanpa server atau koneksi internet.
  await Future<void>.delayed(const Duration(milliseconds: 100));
  return 12;
}

Future<void> main() async {
  print('Meminta stok');
  final permintaan = ambilStok();
  print('Menyiapkan tampilan');
  final stok = await permintaan;
  print('Stok tersedia: $stok');
}
