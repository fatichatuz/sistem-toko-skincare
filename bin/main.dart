import 'dart:io';

import '../lib/controllers/kasir.dart';
import '../lib/controllers/manager.dart';
import '../lib/exceptions/data_tidak_valid_exception.dart';

Future<void> main() async {
  Manager manager = Manager();

  stdout.write("Masukkan Nama Kasir : ");
  String namaKasir = stdin.readLineSync()!;

  Kasir kasir = Kasir(
    manager: manager,
    namaKasir: namaKasir,
  );

  int pilihan = 0;

  do {
    print("\n=========================================");
    print("      GLOW BEAUTY SKINCARE STORE");
    print("=========================================");
    print("1. Lihat Produk");
    print("2. Tambah ke Keranjang");
    print("3. Lihat Keranjang");
    print("4. Cari Produk");
    print("5. Hitung Total");
    print("6. Sistem Kasir / Cetak Struk");
    print("7. Simpan Transaksi");
    print("8. Keluar");
    print("=========================================");

    stdout.write("Pilih Menu : ");

    try {
      pilihan = int.parse(stdin.readLineSync()!);

      switch (pilihan) {
        case 1:
          manager.tampilkanProduk();
          break;

        case 2:
          manager.tampilkanProduk();

          stdout.write("\nNomor Produk : ");
          int nomor = int.parse(stdin.readLineSync()!);

          stdout.write("Jumlah : ");
          int jumlah = int.parse(stdin.readLineSync()!);

          manager.tambahKeKeranjang(
            nomor - 1,
            jumlah,
          );
          break;

        case 3:
          manager.lihatKeranjang();
          break;

        case 4:
          stdout.write("Masukkan Nama/Kode Produk : ");
          String keyword = stdin.readLineSync()!;
          manager.cariProduk(keyword);
          break;

        case 5:
          print(
            "\nTotal Belanja : Rp${manager.hitungTotal().toStringAsFixed(0)}",
          );
          break;

        case 6:
          kasir.cetakStruk();
          break;

        case 7:
          await manager.simpanData();
          break;

        case 8:
          print("\nTerima kasih telah menggunakan aplikasi.");
          break;

        default:
          print("Menu tidak tersedia.");
      }
    } on DataTidakValidException catch (e) {
      print(e);
    } on FormatException {
      print("Input harus berupa angka.");
    } catch (e) {
      print("Terjadi kesalahan : $e");
    }
  } while (pilihan != 8);
}