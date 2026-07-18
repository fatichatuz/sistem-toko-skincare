abstract class Produk {
  String _kode;
  String _nama;
  double _harga;

  Produk(this._kode, this._nama, this._harga);

  // Getter
  String get kode => _kode;
  String get nama => _nama;
  double get harga => _harga;

  // Setter
  set kode(String value) {
    if (value.isEmpty) {
      throw Exception("Kode tidak boleh kosong");
    }
    _kode = value;
  }

  set nama(String value) {
    if (value.isEmpty) {
      throw Exception("Nama produk tidak boleh kosong");
    }
    _nama = value;
  }

  set harga(double value) {
    if (value <= 0) {
      throw Exception("Harga harus lebih dari 0");
    }
    _harga = value;
  }

  // Polymorphism
  void tampilkanInfo();

  @override
  String toString() {
    return "$kode | $nama | Rp${harga.toStringAsFixed(0)}";
  }
}