# SISTEM KASIR CAFE

## Nama Mahasiswa

**Nama :** FATICHATUZ ZAHRO

**NIM :** (251240001664)

**Mata Kuliah :** Pemrograman Berorientasi Objek (Dart)

**Tema :** Sistem Kasir Cafe Berbasis CLI (Terminal)

---

# Deskripsi Program

Sistem Kasir Cafe merupakan aplikasi berbasis Command Line Interface (CLI) yang dibuat menggunakan bahasa pemrograman Dart. Program ini digunakan untuk mengelola menu makanan dan minuman pada sebuah cafe, melakukan pencarian menu, menghitung total harga, serta melakukan transaksi pembayaran layaknya sistem kasir sederhana.

Program ini dibuat untuk memenuhi tugas Ujian Akhir Semester (UAS) Mata Kuliah Pemrograman Berorientasi Objek dengan menerapkan konsep-konsep OOP pada bahasa Dart.

---

# Fitur Program

Program memiliki beberapa fitur sebagai berikut:

* Menampilkan daftar menu cafe
* Menambahkan menu makanan
* Menambahkan menu minuman
* Mencari menu berdasarkan nama
* Sistem kasir (pemesanan menu)
* Menghitung total pembayaran
* Menghitung kembalian
* Menampilkan seluruh data menu
* Simulasi penyimpanan data menggunakan Async/Await
* Validasi input menggunakan Custom Exception

---

# Konsep OOP yang Digunakan

Program ini menerapkan konsep-konsep berikut:

* Class dan Object
* Encapsulation
* Inheritance
* Polymorphism
* Collection (List)
* Higher Order Function (`where()` dan `fold()`)
* Exception Handling
* Async/Await

---

# Struktur Folder

```
project_uas/
│
├── bin/
│   └── main.dart
│
├── lib/
│   ├── models/
│   │   ├── item.dart
│   │   ├── makanan.dart
│   │   └── minuman.dart
│   │
│   ├── controllers/
│   │   └── manager.dart
│   │
│   └── exceptions/
│       └── data_tidak_valid_exception.dart
│
└── README.md
```

---

# Daftar Menu Cafe

## Makanan

| Nama Menu      |    Harga |
| -------------- | -------: |
| Nasi Goreng    | Rp20.000 |
| Mie Ayam       | Rp15.000 |
| Ayam Geprek    | Rp18.000 |
| Bakso          | Rp17.000 |
| Soto Ayam      | Rp16.000 |
| Kentang Goreng | Rp12.000 |
| Roti Bakar     | Rp10.000 |

## Minuman

| Nama Menu   |    Harga |
| ----------- | -------: |
| Es Teh      |  Rp5.000 |
| Es Jeruk    |  Rp8.000 |
| Kopi Hitam  | Rp12.000 |
| Cappuccino  | Rp18.000 |
| Jus Alpukat | Rp15.000 |
| Milkshake   | Rp17.000 |

---

# Cara Menjalankan Program

1. Pastikan Dart SDK telah terinstal.
2. Buka project menggunakan Visual Studio Code.
3. Buka Terminal pada folder project.
4. Jalankan perintah berikut:

```
dart run
```

atau

```
dart run bin/main.dart
```

5. Program akan menampilkan menu utama dan siap digunakan.

---

# Contoh Menu Program

```
========== SISTEM KASIR CAFE ==========

1. Lihat Daftar Menu
2. Tambah Makanan
3. Tambah Minuman
4. Kasir / Pesan Menu
5. Cari Menu
6. Hitung Total
7. Simpan Data
8. Keluar

Pilih Menu :
```

---

# Contoh Transaksi

```
Nomor Menu : 1
Jumlah : 2

Nomor Menu : 5
Jumlah : 1

========================
TOTAL BAYAR : Rp48.000

Uang Bayar : Rp50.000

Kembalian : Rp2.000

Terima kasih telah berkunjung di Cafe.
```

---

# Kesimpulan

Program Sistem Kasir Cafe berhasil menerapkan konsep Pemrograman Berorientasi Objek (OOP) menggunakan bahasa Dart. Seluruh fitur utama seperti pengelolaan menu, transaksi kasir, pencarian data, perhitungan total harga, validasi data menggunakan exception, serta simulasi penyimpanan data dengan Async/Await telah diimplementasikan sesuai dengan ketentuan tugas UAS.
