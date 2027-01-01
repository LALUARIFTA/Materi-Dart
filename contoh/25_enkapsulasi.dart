class Stok {
  final int batas;
  int _jumlah;

  Stok({this.batas = 100}) : _jumlah = 0 {
    if (batas < 1) throw ArgumentError.value(batas, 'batas', 'harus positif');
  }

  int get jumlah => _jumlah;
  bool get kosong => _jumlah == 0;
  bool get penuh => _jumlah >= batas;

  void tambah(int banyak) {
    if (banyak <= 0) {
      throw ArgumentError.value(banyak, 'banyak', 'harus positif');
    }
    if (_jumlah + banyak > batas) {
      throw StateError('Tampung maksimal $batas');
    }
    _jumlah += banyak;
  }

  int ambil(int banyak) {
    if (banyak <= 0) {
      throw ArgumentError.value(banyak, 'banyak', 'harus positif');
    }
    if (banyak > _jumlah) {
      throw StateError('Tersisa $_jumlah, tidak cukup untuk $banyak');
    }
    _jumlah -= banyak;
    return banyak;
  }
}

void main() {
  final stok = Stok(batas: 60);
  print('Awal: ${stok.jumlah} (kosong: ${stok.kosong})');
  stok.tambah(30);
  stok.tambah(20);
  print('Setelah dua kali tambah: ${stok.jumlah}');
  final diambil = stok.ambil(10);
  print('Diambil $diambil, sisa ${stok.jumlah} (penuh: ${stok.penuh})');

  final aksi = [() => stok.ambil(100), () => stok.tambah(0)];
  for (final coba in aksi) {
    try {
      coba();
    } on StateError catch (e) {
      print('StateError: ${e.message}');
    } on ArgumentError catch (e) {
      print('ArgumentError: ${e.message}');
    }
  }
}
