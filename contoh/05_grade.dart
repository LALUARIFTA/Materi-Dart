import 'dart:io';

void main() {
  stdout.write('Nilai (0-100): ');
  final nilai = int.tryParse(stdin.readLineSync() ?? '');
  if (nilai == null || nilai < 0 || nilai > 100) {
    print('Nilai harus berupa bilangan bulat dari 0 sampai 100.');
    return;
  }

  // Mulai dari batas tertinggi. Hanya cabang pertama yang cocok dijalankan.
  final String grade;
  if (nilai >= 90) {
    grade = 'A+';
  } else if (nilai >= 80) {
    grade = 'A';
  } else if (nilai >= 70) {
    grade = 'B+';
  } else if (nilai >= 60) {
    grade = 'B';
  } else if (nilai >= 50) {
    grade = 'C+';
  } else if (nilai >= 40) {
    grade = 'C';
  } else if (nilai >= 30) {
    grade = 'D';
  } else if (nilai >= 20) {
    grade = 'E';
  } else {
    grade = 'F';
  }
  print('Grade: $grade');
}
