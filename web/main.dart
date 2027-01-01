import 'dart:js_interop';

import 'demo.dart';

@JS('runDemo')
external set runDemo(JSFunction fungsi);

void main() {
  runDemo = (int nomor, JSArray<JSAny> nilai) {
    final input = nilai.toDart.map((item) => item.dartify()!).toList();
    return jalankan(nomor, input).then((hasil) => hasil.toJS).toJS;
  }.toJS;
}
