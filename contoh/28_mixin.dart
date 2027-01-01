class Produk {
  final int harga;

  Produk(this.harga);
}

mixin DiskonMember {
  int potongan(int total) => total ~/ 10;
}

mixin Pajak on Produk {
  int pajak(int total) => total * 11 ~/ 100;
}

class ProdukReguler extends Produk with Pajak {
  ProdukReguler(super.harga);
}

class ProdukMember extends Produk with DiskonMember, Pajak {
  ProdukMember(super.harga);

  int totalBayar(int jumlah) {
    final kotor = harga * jumlah;
    final setelahDiskon = kotor - potongan(kotor);
    return setelahDiskon + pajak(setelahDiskon);
  }
}

// class Kartu with Pajak {} // GAGAL: Pajak hanya untuk turunan Produk.

void main() {
  final reguler = ProdukReguler(10000);
  final member = ProdukMember(10000);

  final totalReguler = reguler.harga * 2 + reguler.pajak(reguler.harga * 2);
  print('Reguler, 2 buah: Rp$totalReguler');
  print('Member, 2 buah: Rp${member.totalBayar(2)}');
}
