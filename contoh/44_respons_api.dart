import 'dart:convert';

typedef Respons = ({int status, String isi});

int? bacaStok(Respons respons) {
  if (respons.status == 404) return null;
  if (respons.status != 200) {
    throw StateError('HTTP ${respons.status}');
  }
  final Object? data = jsonDecode(respons.isi);
  if (data case {'stok': int jumlah} when jumlah >= 0) return jumlah;
  throw const FormatException('Stok tidak valid');
}

void main() {
  const respons = [
    (status: 200, isi: '{"stok":0}'),
    (status: 404, isi: ''),
    (status: 503, isi: 'Layanan sibuk'),
    (status: 200, isi: '{"stok":"3"}'),
  ];
  for (final r in respons) {
    try {
      final jumlah = bacaStok(r);
      print(jumlah == null ? 'Tidak ditemukan' : 'Stok: $jumlah');
    } on FormatException catch (e) {
      print(e.message);
    } on StateError catch (e) {
      print(e.message);
    }
  }
}
