String buatKode() {
  print('Membuat kode');
  return 'ALPRO-01';
}

void main() {
  late final String kode = buatKode();
  print('Sebelum pembacaan pertama');
  print('Struk: $kode');
  print('Salinan: $kode');
}
