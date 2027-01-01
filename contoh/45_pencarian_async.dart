import 'dart:async';

class Pencarian {
  int _versi = 0;
  String hasil = 'Belum ada';

  Future<void> cari(Future<String> jawaban) async {
    final versiSaya = ++_versi;
    try {
      final teks = await jawaban;
      if (versiSaya == _versi) hasil = teks;
    } on TimeoutException {
      if (versiSaya == _versi) hasil = 'Waktu habis';
    }
  }
}

Future<void> main() async {
  final layar = Pencarian();
  final awal = Completer<String>();
  final akhir = Completer<String>();
  final a = layar.cari(awal.future);
  final b = layar.cari(akhir.future);

  akhir.complete('Teh hijau');
  await b;
  print('Sesudah B: ${layar.hasil}');
  awal.complete('Teh');
  await a;
  print('Sesudah A: ${layar.hasil}');
}
