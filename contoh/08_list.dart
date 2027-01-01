void main() {
  final nama = <String>['Joko', 'Wiwi', 'Dodo'];
  nama.add('Nina');
  print('Awal: $nama');

  nama[2] = 'Dodi';
  final keluar = nama.removeAt(1);
  print('$keluar keluar. Tersisa ${nama.length} peserta:');
  for (var i = 0; i < nama.length; i++) {
    print('${i + 1}. ${nama[i]}');
  }
}
