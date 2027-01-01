// 33 · Timeout dan lapisan penanganan kesalahan
// Berjalan di DartPad maupun terminal tanpa dart:io.

import 'dart:async';

Future<String> lacak(String kurir) async {
  switch (kurir) {
    case 'Instan':
      await Future<void>.delayed(const Duration(milliseconds: 80));
      return 'Instan: paket diantar';
    case 'Reguler':
      await Future<void>.delayed(const Duration(milliseconds: 250));
      return 'Reguler: paket diserahkan';
    default:
      throw ArgumentError.value(kurir, 'kurir', 'Kurir tidak dikenal');
  }
}

/// Lapisan kebijakan: semua pemanggilan mendapat batas waktu yang sama.
Future<String> denganBatas(Future<String> permintaan) =>
    permintaan.timeout(const Duration(milliseconds: 150));

Future<void> main() async {
  for (final kurir in ['Instan', 'Reguler', 'Kargo']) {
    try {
      print(await denganBatas(lacak(kurir)));
    } on TimeoutException {
      print('$kurir: batas 150 ms terlampaui, coba lagi nanti.');
    } on ArgumentError catch (e) {
      print('Permintaan ditolak: ${e.message}');
    }
  }
  print('Pelacakan selesai.');
}
