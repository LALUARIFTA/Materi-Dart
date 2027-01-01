import 'dart:io';

double? bacaAngka(String nama) {
  stdout.write('Nilai $nama: ');
  return double.tryParse(stdin.readLineSync() ?? '');
}

void main() {
  final a = bacaAngka('a');
  final b = bacaAngka('b');
  if (a == null || b == null || !a.isFinite || !b.isFinite) {
    print('Masukkan dua angka berhingga. Contoh: 7.5 dan 2.');
    return;
  }

  print('$a + $b = ${a + b}');
  print('$a - $b = ${a - b}');
  print('$a * $b = ${a * b}');

  if (b == 0) {
    print('Pembagian dan modulo dilewati karena pembagi nol.');
    return;
  }
  print('$a / $b = ${a / b}');
  print('$a % $b = ${a % b}');
}
