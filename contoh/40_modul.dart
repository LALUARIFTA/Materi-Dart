// lib/tarif.dart: perhitungan tidak bergantung pada terminal.
int ongkir(int gram) {
  if (gram <= 0) throw ArgumentError.value(gram, 'gram');
  final kgTagihan = (gram + 999) ~/ 1000;
  return kgTagihan * 6000;
}

// bin/kirim.dart: ubah teks dari pemakai menjadi argumen yang sah.
void main() {
  for (final teks in ['1000', '1001', 'nol']) {
    final gram = int.tryParse(teks);
    if (gram == null || gram <= 0) {
      print('$teks: berat tidak valid');
      continue;
    }
    print('$gram g: Rp${ongkir(gram)}');
  }
}
