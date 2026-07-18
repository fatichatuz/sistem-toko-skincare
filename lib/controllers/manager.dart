import '../models/skincare.dart';
import '../models/makeup.dart';
import '../models/produk.dart';
import '../models/transaksi.dart';
import '../exceptions/data_tidak_valid_exception.dart';

class Manager {
  final List<Produk> _daftarProduk = [];
  final List<Transaksi> _keranjang = [];

  Manager() {
    _inisialisasiProduk();
  }

  void _inisialisasiProduk() {
    _daftarProduk.addAll([
      // SKINCARE
      Skincare("SK01", "Facial Wash Wardah", 35000, "Cleanser"),
      Skincare("SK02", "Serum Somethinc", 115000, "Serum"),
      Skincare("SK03", "Moisturizer Skintific", 139000, "Moisturizer"),
      Skincare("SK04", "Sunscreen Azarine", 65000, "Sunscreen"),
      Skincare("SK05", "Toner Emina", 42000, "Toner"),

      // MAKEUP
      Makeup("MK01", "Lip Tint Implora", 28000, "Merah"),
      Makeup("MK02", "Lip Cream Wardah", 55000, "Pink"),
      Makeup("MK03", "Cushion Skintific", 169000, "Natural"),
      Makeup("MK04", "Loose Powder Emina", 49000, "Beige"),
      Makeup("MK05", "Mascara Maybelline", 89000, "Hitam"),
    ]);
  }

  void tampilkanProduk() {
    print("\n========== DAFTAR PRODUK ==========");

    for (int i = 0; i < _daftarProduk.length; i++) {
      print(
          "${i + 1}. ${_daftarProduk[i].kode} | ${_daftarProduk[i].nama} | Rp${_daftarProduk[i].harga.toStringAsFixed(0)}");
    }
  }

  // Getter
  List<Produk> get daftarProduk => _daftarProduk;
  List<Transaksi> get keranjang => _keranjang;


  void tambahKeKeranjang(int index, int jumlah) {
    if (index < 0 || index >= _daftarProduk.length) {
      throw DataTidakValidException("Produk tidak ditemukan.");
    }

    if (jumlah <= 0) {
      throw DataTidakValidException(
        "Jumlah pembelian harus lebih dari 0.",
      );
    }

    _keranjang.add(
      Transaksi(
        produk: _daftarProduk[index],
        jumlah: jumlah,
      ),
    );

    print(
      "\n${_daftarProduk[index].nama} berhasil ditambahkan ke keranjang."
    );
  }


  void lihatKeranjang() {
    if (_keranjang.isEmpty) {
      print("\nKeranjang masih kosong.");
      return;
    }

    print("\n========== KERANJANG ==========");

    for (int i = 0; i < _keranjang.length; i++) {
      print(
        "${i + 1}. "
        "${_keranjang[i].produk.nama} "
        "| Qty : ${_keranjang[i].jumlah} "
        "| Subtotal : Rp${_keranjang[i].subtotal.toStringAsFixed(0)}",
      );
    }
  }


  void cariProduk(String keyword) {
    var hasil = _daftarProduk.where(
      (produk) =>
          produk.nama.toLowerCase().contains(
                keyword.toLowerCase(),
              ) ||
          produk.kode.toLowerCase().contains(
                keyword.toLowerCase(),
              ),
    );

    if (hasil.isEmpty) {
      print("\nProduk tidak ditemukan.");
      return;
    }

    print("\n========== HASIL PENCARIAN ==========");

    for (var produk in hasil) {
      produk.tampilkanInfo();
    }
  }
  
  double hitungTotal() {
    return _keranjang.fold(
      0,
      (total, item) => total + item.subtotal,
    );
  }

  void kosongkanKeranjang() {
    _keranjang.clear();
  }

  Future<void> simpanData() async {
    print("\nMenyimpan transaksi...");

    await Future.delayed(
      const Duration(seconds: 2),
    );

    print("Transaksi berhasil disimpan.");
  }
}

  