import 'dart:io';

void main() {
  stdout.write('Pilih menu (1: belanja, 2: bayar, 0: keluar): ');
  final pilihan = stdin.readLineSync()?.trim();
  final pesan = switch (pilihan) {
    '1' => 'Masukkan nama barang.',
    '2' => 'Siapkan uang tunai.',
    '0' => 'Sampai jumpa!',
    null => 'Input berakhir.',
    _ => 'Menu tidak tersedia.',
  };
  print(pesan);
}
