String? duplikatPertama(List<String> kode) {
  final terlihat = <String>{};
  for (final id in kode) {
    if (!terlihat.add(id)) return id;
  }
  return null;
}

void main() {
  const kiriman = ['A', 'B', 'C', 'B', 'A'];
  final duplikat = duplikatPertama(kiriman);
  print('Berulang lebih dahulu: ${duplikat ?? "tidak ada"}');
  print('Kiriman kosong: ${duplikatPertama([])}');
}
