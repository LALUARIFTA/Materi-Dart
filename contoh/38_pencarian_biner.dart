// Cari indeks pertama dengan harga >= target. Batas kanan eksklusif.
int batasBawah(List<int> harga, int target) {
  var kiri = 0;
  var kanan = harga.length;
  while (kiri < kanan) {
    final tengah = kiri + (kanan - kiri) ~/ 2;
    if (harga[tengah] < target) {
      kiri = tengah + 1;
    } else {
      kanan = tengah;
    }
  }
  return kiri;
}

void main() {
  const asal = [8000, 5000, 3000, 5000];
  final harga = [...asal]..sort((a, b) => a.compareTo(b));
  print('Terurut: $harga');
  for (final target in [5000, 6000, 9000]) {
    final i = batasBawah(harga, target);
    final hasil = i == harga.length ? 'habis' : 'Rp${harga[i]}';
    print('Minimal $target -> indeks $i: $hasil');
  }
}
