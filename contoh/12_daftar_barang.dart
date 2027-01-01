import 'dart:io';

void main() {
  final barang = ['Sampo'];
  while (barang.length < 3) {
    stdout.write('Barang ke-${barang.length + 1}: ');
    final nama = stdin.readLineSync()?.trim();
    if (nama == null) {
      print('Input berakhir. Daftar belum lengkap.');
      return;
    }
    if (nama.isEmpty) {
      print('Nama tidak boleh kosong.');
      continue;
    }
    barang.add(nama);
  }

  print('Daftar belanja:');
  for (var i = 0; i < barang.length; i++) {
    print('${i + 1}. ${barang[i]}');
  }
}
