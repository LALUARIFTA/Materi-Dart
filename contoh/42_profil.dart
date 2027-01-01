void main() {
  const pesanan = [2, 4, 4, 1, 4, 2];
  final katalog = [1, 2, 3, 4];
  var perbandingan = 0;
  var total = 0;
  for (final id in pesanan) {
    for (final kode in katalog) {
      perbandingan++;
      if (kode == id) {
        total += kode * 1000;
        break;
      }
    }
  }

  final indeks = {for (final id in katalog) id: id * 1000};
  var hasil = 0;
  for (final id in pesanan) {
    hasil += indeks[id] ?? 0;
  }
  if (total != hasil) throw StateError('Hasil berbeda');
  print('Total: Rp$hasil');
  print('Pindai: $perbandingan perbandingan');
  print('Indeks: ${indeks.length} entri, ${pesanan.length} pencarian');
}
