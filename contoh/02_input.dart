import 'dart:io';

void main() {
  stdout.write('Nama pembeli (boleh kosong): ');
  final String? baris = stdin.readLineSync();
  if (baris == null) {
    print('Input berakhir.');
    return;
  }
  final nama = baris.trim();
  final sapaan = nama.isEmpty ? 'Tamu' : nama;
  print('Selamat datang, $sapaan!');
}
