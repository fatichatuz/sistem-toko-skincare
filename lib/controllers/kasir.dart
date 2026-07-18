import 'dart:io';

import 'manager.dart';

class Kasir {
  final Manager manager;
  final String namaKasir;

  Kasir({
    required this.manager,
    required this.namaKasir,
  });

  void cetakStruk() {
    if (manager.keranjang.isEmpty) {
      print("\nKeranjang masih kosong!");
      return;
    }

    double total = manager.hitungTotal();

    print("\n==============================================");
    print("         GLOW BEAUTY SKINCARE STORE");
    print("==============================================");
    print("Kasir : $namaKasir");
    print("==============================================");
    print("Nama Produk                 Qty      Subtotal");
    print("----------------------------------------------");

    for (var item in manager.keranjang) {
      print(
        "${item.produk.nama.padRight(25)} "
        "${item.jumlah.toString().padLeft(2)} "
        "   Rp${item.subtotal.toStringAsFixed(0)}",
      );
    }

    print("----------------------------------------------");
    print("TOTAL BELANJA : Rp${total.toStringAsFixed(0)}");
    print("----------------------------------------------");

    stdout.write("Uang Bayar : Rp");
    double bayar = double.parse(stdin.readLineSync()!);

    if (bayar < total) {
      print("\nUang tidak mencukupi.");
      return;
    }

    double kembalian = bayar - total;

    print("----------------------------------------------");
    print("Bayar      : Rp${bayar.toStringAsFixed(0)}");
    print("Kembalian  : Rp${kembalian.toStringAsFixed(0)}");
    print("==============================================");
    print(" Terima Kasih Telah Berbelanja ");
    print("      Glow Beauty Skincare");
    print("==============================================");

    manager.kosongkanKeranjang();
  }
}