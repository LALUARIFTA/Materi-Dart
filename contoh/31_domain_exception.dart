sealed class KesalahanGudang implements Exception {
  const KesalahanGudang();
}

final class StokHabis extends KesalahanGudang {
  final String nama;
  const StokHabis(this.nama);
}

final class PembayaranKurang extends KesalahanGudang {
  final int kurang;
  const PembayaranKurang(this.kurang);
}

String pesan(String nama, int tunai) {
  const harga = {'Teh': 3000, 'Sampo': 5000};
  try {
    final total = harga[nama];
    if (total == null) throw StokHabis(nama);
    if (tunai < total) throw PembayaranKurang(total - tunai);
    return 'Dibayar: $nama';
  } on KesalahanGudang {
    print('Pesanan $nama ditolak');
    rethrow;
  } finally {
    print('Pemeriksaan $nama selesai');
  }
}

void main() {
  for (final nama in ['Teh', 'Sampo', 'Roti']) {
    try {
      print(pesan(nama, 3000));
    } on StokHabis catch (e) {
      print('${e.nama} tidak tersedia');
    } on PembayaranKurang catch (e) {
      print('Kurang Rp${e.kurang}');
    }
  }
}
