import '../web/demo.dart';

Future<void> main() async {
  Future<void> cek(int nomor, List<Object> input, String akhir) async {
    final hasil = await jalankan(nomor, input);
    if (!hasil.endsWith(akhir)) {
      throw StateError('Demo $nomor $input: $hasil (seharusnya $akhir)');
    }
  }

  await cek(1, [5000, 2], 'Bonus: true');
  await cek(1, [5000, 1], 'Bonus: false');
  await cek(2, ['  '], 'Selamat datang, Tamu!');
  await cek(3, [7, 0], 'Pembagi nol.');
  await cek(5, [89], 'Grade: A');
  await cek(5, [90], 'Grade: A+');
  await cek(7, [6000], 'Hari tambahan: 0');
  await cek(9, ['Teh, Teh, Roti'], '{Teh: 2, Roti: 1}');
  await cek(13, [20000, 3, 5000], 'Kembalian: Rp3500');
  await cek(13, [10000, 2, 5000], 'Kurang: Rp1000');
  await cek(13, [11000, 2, 5000], 'Kembalian: Rp0');
  await cek(13, [2000, 1, 1005], 'Kembalian: Rp894');
  await cek(16, ['{'], 'Sintaks JSON tidak valid.');
  await cek(16, ['{"nama":"Teh","harga":"3000"}'], 'Data produk tidak sesuai.');
  await cek(17, [0], 'Stok tersedia: 0');
}
