sealed class HasilBayar {
  const HasilBayar();
}

final class Berhasil extends HasilBayar {
  final int total;
  final int kembalian;

  const Berhasil(this.total, this.kembalian);
}

final class Gagal extends HasilBayar {
  final String alasan;

  const Gagal(this.alasan);
}

final class Menunggu extends HasilBayar {
  final int kode;

  const Menunggu(this.kode);
}

HasilBayar bayar(int total, int tunai) {
  if (tunai < total) {
    return Gagal('Uang kurang Rp${total - tunai}');
  }
  return Berhasil(total, tunai - total);
}

String ringkas(HasilBayar hasil) => switch (hasil) {
      Berhasil(:final total, :final kembalian) when kembalian > 0 =>
        'Lunas Rp$total, kembalian Rp$kembalian',
      Berhasil(:final total) => 'Lunas Rp$total, tanpa kembalian',
      Gagal(:final alasan) => 'Gagal: $alasan',
      Menunggu(:final kode) => 'Menunggu pembayaran, kode $kode',
    };

void main() {
  const uji = [(25000, 30000), (25000, 25000), (25000, 20000)];
  for (final (total, tunai) in uji) {
    print(ringkas(bayar(total, tunai)));
  }
  print(ringkas(Menunggu(4471)));
}
