import 'produk.dart';

class Makeup extends Produk {
  String _warna;

  Makeup(
    String kode,
    String nama,
    double harga,
    this._warna,
  ) : super(kode, nama, harga);

  // Getter
  String get warna => _warna;

  // Setter
  set warna(String value) {
    if (value.isEmpty) {
      throw Exception("Warna tidak boleh kosong");
    }
    _warna = value;
  }

  // Override (Polymorphism)
  @override
  void tampilkanInfo() {
    print("""
========================================
Kode      : $kode
Nama      : $nama
Warna     : $_warna
Harga     : Rp${harga.toStringAsFixed(0)}
========================================
""");
  }
}