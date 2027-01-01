enum StatusPesanan {
  baru('Baru', 'Menunggu konfirmasi'),
  diproses('Diproses', 'Sedang disiapkan'),
  dikirim('Dikirim', 'Sedang di jalan'),
  selesai('Selesai', 'Diterima pembeli');

  const StatusPesanan(this.tampil, this.keterangan);

  final String tampil;
  final String keterangan;

  bool get bisaDibatalkan => this == baru || this == diproses;

  StatusPesanan? lanjut() => switch (this) {
        baru => diproses,
        diproses => dikirim,
        dikirim => selesai,
        selesai => null,
      };
}

void main() {
  var status = StatusPesanan.baru;
  while (true) {
    print('${status.tampil} — ${status.keterangan}');
    final berikut = status.lanjut();
    if (berikut == null) break;
    status = berikut;
  }

  print('Batalkan saat ${StatusPesanan.baru.tampil}: '
      '${StatusPesanan.baru.bisaDibatalkan}');
  print('Batalkan saat ${StatusPesanan.dikirim.tampil}: '
      '${StatusPesanan.dikirim.bisaDibatalkan}');
}
