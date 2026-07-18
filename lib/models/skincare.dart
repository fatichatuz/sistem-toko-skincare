import 'produk.dart';

class Skincare extends Produk {
  String _kategori;

  Skincare(
    String kode,
    String nama,
    double harga,
    this._kategori,
  ) : super(kode, nama, harga);

  String get kategori => _kategori;

  set kategori(String value) {
    if (value.isEmpty) {
      throw Exception("Kategori tidak boleh kosong");
    }
    _kategori = value;
  }

  @override
  void tampilkanInfo() {
    print("""
========================================
Kode      : $kode
Nama      : $nama
Kategori  : $_kategori
Harga     : Rp${harga.toStringAsFixed(0)}
========================================
""");
  }
}