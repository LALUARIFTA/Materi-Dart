void main() {
  var total = 0;
  for (var hari = 1; hari <= 3; hari++) {
    final setoran = hari * 1000;
    total += setoran;
    print('Hari $hari: tabungan Rp$total');
  }

  // Setelah hari ketiga, setoran tetap Rp1000 per hari.
  var tambahan = 0;
  while (total < 8500) {
    total += 1000;
    tambahan++;
  }
  print('Perlu $tambahan hari lagi. Saldo akhir Rp$total.');
}
