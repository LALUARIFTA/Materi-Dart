// Pipeline malas: map/where dihitung saat ditelusuri, fold aman untuk kosong.
int panggilan = 0;

int beriBonus(int harga) {
  panggilan++;
  return harga >= 5000 ? harga - 1000 : harga;
}

void main() {
  final harga = [6000, 3000, 7000];
  final siap = harga.map(beriBonus).where((h) => h > 3000);

  print('Pipeline dibuat, fungsi dipanggil $panggilan kali');
  final total = siap.fold(0, (int jumlah, int h) => jumlah + h);
  print('Total: Rp$total, fungsi dipanggil $panggilan kali');

  final kosong = <int>[];
  print('Daftar kosong: ${kosong.fold(0, (int a, int b) => a + b)}');
  try {
    kosong.reduce((a, b) => a + b);
  } on StateError {
    print('reduce gagal: daftar kosong tanpa nilai awal');
  }
}
