import 'dart:async';

Stream<int> papanHarga() async* {
  try {
    for (final harga in [3000, 4000, 5000, 6000]) {
      await Future<void>.delayed(const Duration(milliseconds: 30));
      yield harga;
    }
  } finally {
    print('Sumber ditutup');
  }
}

Future<void> main() async {
  final selesai = Completer<void>();
  final harga = papanHarga().map((nilai) => 'Rp$nilai');
  late final StreamSubscription<String> langganan;
  langganan = harga.listen(
    (teks) {
      print(teks);
      if (teks == 'Rp4000') {
        selesai.complete(langganan.cancel());
      }
    },
    onDone: () {
      print('Semua harga terkirim');
      selesai.complete();
    },
  );
  await selesai.future;
  print('Langganan berakhir');
}
