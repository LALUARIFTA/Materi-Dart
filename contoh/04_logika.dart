void main() {
  const kemungkinan = [true, false];
  print('a, b -> a && b, a || b, !a');
  for (final a in kemungkinan) {
    for (final b in kemungkinan) {
      print('$a, $b -> ${a && b}, ${a || b}, ${!a}');
    }
  }
}
