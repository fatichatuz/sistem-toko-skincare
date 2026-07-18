import 'produk.dart';

class Transaksi {
  final Produk produk;
  int jumlah;

  Transaksi({
    required this.produk,
    required this.jumlah,
  });

  double get subtotal => produk.harga * jumlah;

  void tampilkanTransaksi() {
    print(
      "${produk.nama.padRight(30)} "
      "${jumlah.toString().padLeft(3)} x "
      "Rp${produk.harga.toStringAsFixed(0)} = "
      "Rp${subtotal.toStringAsFixed(0)}",
    );
  }
}