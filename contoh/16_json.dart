import 'dart:convert';

String bacaProduk(String teks) {
  final Object? data = jsonDecode(teks);
  return switch (data) {
    {'nama': String nama, 'harga': int harga} when harga > 0 =>
      '$nama: Rp$harga',
    _ => 'Data produk tidak sesuai.',
  };
}

void main() {
  const masukan = ['{"nama":"Teh","harga":3000}', '{"harga":0}', '{'];
  for (final teks in masukan) {
    try {
      print(bacaProduk(teks));
    } on FormatException {
      print('Sintaks JSON tidak valid.');
    }
  }
}
