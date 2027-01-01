int ongkir(int gram) {
  if (gram <= 0) throw ArgumentError.value(gram, 'gram');
  return ((gram + 999) ~/ 1000) * 6000;
}

void main() {
  const kasus = [(1, 6000), (999, 6000), (1000, 6000), (1001, 12000)];
  for (final (gram, harapan) in kasus) {
    final aktual = ongkir(gram);
    if (aktual != harapan) {
      throw StateError('$gram g: harapan $harapan, aktual $aktual');
    }
    print('Lulus: $gram g');
  }
  for (final berat in [0, -1]) {
    try {
      ongkir(berat);
      throw StateError('Berat $berat seharusnya ditolak');
    } on ArgumentError {
      print('Lulus: $berat ditolak');
    }
  }
}
