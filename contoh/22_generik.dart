// Generik berbatas: satu Kardus untuk banyak tipe, berat dijamin tersedia.
abstract class Terukur {
  int berat(); // gram
}

class Buah implements Terukur {
  final String nama;
  final int gram;

  const Buah(this.nama, this.gram);

  @override
  int berat() => gram;
}

class Alat implements Terukur {
  final String nama;
  final int gram;

  const Alat(this.nama, this.gram);

  @override
  int berat() => gram;
}

class Kardus<T extends Terukur> {
  final List<T> _isi = [];

  void masukkan(T barang) => _isi.add(barang);

  int totalBerat() => _isi.fold(0, (int t, T b) => t + b.berat());

  T? terakhir() => _isi.isEmpty ? null : _isi.last;
}

void main() {
  final kardus = Kardus<Buah>();
  kardus.masukkan(const Buah('Apel', 150));
  kardus.masukkan(const Buah('Jeruk', 120));
  // kardus.masukkan(const Alat('Kunci', 200)); // ditolak: Alat bukan Buah
  print('Berat buah: ${kardus.totalBerat()} gram');

  final kotakAlat = Kardus<Alat>()..masukkan(const Alat('Obeng', 80));
  print('Berat alat: ${kotakAlat.totalBerat()} gram');
  print('Terakhir: ${kotakAlat.terakhir()?.nama}');
}
