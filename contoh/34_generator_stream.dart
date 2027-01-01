// 34 · Generator sync*/async*: yield dan await for
// Berjalan di DartPad maupun terminal tanpa dart:io.

/// Sinkron: resi dihitung satu per satu SAAT ditelusuri, bukan saat dipanggil.
Iterable<String> turunanResi(String induk, int banyak) sync* {
  for (var i = 1; i <= banyak; i++) {
    print('  Menghitung resi ke-$i');
    yield '$induk-$i';
  }
}

/// Asinkron: posisi paket tiba dengan jeda, dikirim satu per satu.
Stream<String> posisiPaket() async* {
  const tahap = ['Depot', 'Pusat sortir', 'Pasar', 'Toko'];
  for (final p in tahap) {
    await Future<void>.delayed(const Duration(milliseconds: 40));
    yield p;
  }
}

Future<void> main() async {
  for (final resi in turunanResi('ALPRO', 3).take(2)) {
    print('Diproses: $resi');
  }
  print('Resi ketiga tidak pernah dihitung.');

  await for (final posisi in posisiPaket()) {
    print('Paket: $posisi');
  }
  print('Paket tiba di tujuan.');
}
