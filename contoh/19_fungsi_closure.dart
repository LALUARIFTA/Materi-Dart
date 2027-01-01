// Kupon diskon sebagai nilai fungsi: typedef, callback, dan closure.
typedef Diskon = int Function(int total);

int flat(int total) => total >= 100000 ? 10000 : 0;
int persen(int total) => total * 10 ~/ 100;

// Closure: batas dibawa dari lingkungan saat fungsi dibuat.
Diskon bertingkat(int batas) => (int total) => total >= batas ? 5000 : 0;

String cetak(String nama, int total, Diskon aturan) {
  final potongan = aturan(total); // callback dipanggil di sini
  return '$nama: bayar Rp${total - potongan}';
}

void main() {
  final kupon = <Diskon>[flat, persen, bertingkat(120000)];
  for (final aturan in kupon) {
    print(cetak('Sampo 3x', 150000, aturan));
  }

  // Closure membaca nilai terkini, bukan salinan.
  var bonus = 2000;
  final Diskon kuponBonus = (total) => bonus;
  bonus = 3000;
  print(cetak('Teh 2x', 6000, kuponBonus));
}
