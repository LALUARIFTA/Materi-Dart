import 'dart:convert';

String simpan(Map<String, int> stok) => jsonEncode({
  'versi': 1,
  'stok': stok,
});

Map<String, int> pulihkan(String teks) {
  final Object? isi = jsonDecode(teks);
  if (isi case {'versi': 1, 'stok': Map<String, dynamic> data}) {
    final hasil = <String, int>{};
    for (final entri in data.entries) {
      final jumlah = entri.value;
      if (entri.key.trim().isEmpty || jumlah is! int || jumlah < 0) {
        throw FormatException('Stok tidak sah: ${entri.key}');
      }
      hasil[entri.key] = jumlah;
    }
    return hasil;
  }
  throw const FormatException('Skema tidak didukung');
}

void main() {
  final stok = {'Teh': 2, 'Roti': 0};
  final teks = simpan(stok);
  stok['Teh'] = 9;
  for (final data in [teks, '{"versi":1,"stok":{"Teh":-1}}', '{}']) {
    try {
      print(pulihkan(data));
    } on FormatException catch (e) {
      print(e.message);
    }
  }
}
