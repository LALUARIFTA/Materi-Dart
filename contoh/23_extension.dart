// Extension method dan promosi null-safety pada utilitas warung.
extension Rupiah on int {
  String get rp => 'Rp$this';
}

extension Total on Iterable<int> {
  int get total => fold(0, (a, b) => a + b);
  int? get rata => isEmpty ? null : total ~/ length;
}

// Penerima bisa null; salin ke lokal agar bisa dipromosikan.
extension Tampil on String? {
  String get tampil {
    final s = this;
    if (s == null || s.isEmpty) return '(tanpa nama)';
    return s;
  }
}

extension Inisial on String {
  String get inisial => RegExp(r'\S+', unicode: true)
      .allMatches(this)
      .map((kata) => String.fromCharCode(kata[0]!.runes.first))
      .join()
      .toUpperCase();
}

void main() {
  print(8000.rp);
  final harga = [3000, 5000];
  print('Total: ${harga.total.rp}, rata: ${harga.rata?.rp}');

  for (final pembeli in [null, 'Dodi Prasetyo']) {
    print('Pembeli: ${pembeli.tampil}');
    if (pembeli != null) {
      print('Inisial: ${pembeli.inisial}');
      print('Sapa: ${pembeli.toUpperCase()}');
    }
  }
}
