import 'dart:collection';

const rak = {
  'Toko': ['Pangan', 'Minuman'],
  'Pangan': ['Roti', 'Minuman'],
  'Minuman': ['Teh'],
  'Teh': ['Toko'],
};

Iterable<String> mendalam(String id, Set<String> dilihat) sync* {
  if (!dilihat.add(id)) return;
  yield id;
  for (final anak in rak[id] ?? const <String>[]) {
    yield* mendalam(anak, dilihat);
  }
}

Iterable<String> melebar(String awal) sync* {
  final antre = Queue<String>()..add(awal);
  final dilihat = {awal};
  while (antre.isNotEmpty) {
    final id = antre.removeFirst();
    yield id;
    for (final anak in rak[id] ?? const <String>[]) {
      if (dilihat.add(anak)) antre.addLast(anak);
    }
  }
}

void main() {
  print(mendalam('Toko', {}).join(' -> '));
  print(melebar('Toko').join(' -> '));
}
