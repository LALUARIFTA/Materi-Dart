// Kode produk: validasi regex, interpolasi, dan hitungan Unicode.
final polaKode = RegExp(r'^[A-Z]{2}-\d{3}$');

bool sah(String kode) => polaKode.hasMatch(kode);

void main() {
  final kandidat = ['SA-101', 'sa-101', 'SB-0042', 'SA-10'];
  for (final kode in kandidat) {
    // Interpolasi ekspresi wajib memakai ${...}.
    print('$kode sah: ${sah(kode)}');
  }

  final nama = 'Teh 𠮷';
  print('Unit kode: ${nama.length}, rune: ${nama.runes.length}');
  print(nama.toUpperCase());
}
