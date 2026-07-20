# Identitas Mahasiswa

**Nama** : Fatichatuz Zahro  
**NIM** : 251240001664
**Mata Kuliah** : Pemrograman Berorientasi Objek (PBO)  
**Program** : Sistem Toko Skincare Glow Beauty  
**Bahasa Pemrograman** : Dart  
**IDE** : Visual Studio Code  

---
## Deskripsi

Sistem Toko Skincare Glow Beauty merupakan aplikasi berbasis Command Line Interface (CLI) yang dibuat menggunakan bahasa pemrograman Dart dengan menerapkan konsep Object Oriented Programming (OOP).

Program ini digunakan untuk membantu proses penjualan produk skincare dan makeup, mulai dari melihat daftar produk, menambahkan produk ke keranjang, menghitung total belanja, melakukan pembayaran, hingga mencetak struk transaksi.

---

## Fitur Program

- Menampilkan daftar produk skincare dan makeup
- Menambahkan produk ke keranjang
- Menampilkan isi keranjang
- Mencari produk berdasarkan nama atau kode
- Menghitung total belanja
- Sistem kasir
- Pembayaran
- Menghitung kembalian
- Mencetak struk transaksi
- Simulasi penyimpanan transaksi (Async/Await)

---

## Konsep OOP yang Digunakan

Program ini menerapkan beberapa konsep Object Oriented Programming (OOP), yaitu:

### 1. Class dan Object
Class yang digunakan:

- Produk
- Skincare
- Makeup
- Transaksi
- Manager
- Kasir

---

### 2. Encapsulation

Field dibuat private menggunakan tanda (_) kemudian diakses menggunakan Getter dan Setter.

Contoh:

- _nama
- _harga
- _kode

---

### 3. Inheritance

Class turunan:

Produk

├── Skincare

└── Makeup

---

### 4. Polymorphism

Method

```
tampilkanInfo()
```

dioverride pada class Skincare dan Makeup.

---

### 5. Collection

Menggunakan Collection List.

Contoh:

```
List<Produk>
List<Transaksi>
```

---

### 6. Higher Order Function

Menggunakan fungsi bawaan Dart:

- where()
- fold()

---

### 7. Exception Handling

Menggunakan

```
try
catch
throw
```

serta class

```
DataTidakValidException
```

---

### 8. Async Await

Menggunakan

```
Future
async
await
```

pada proses penyimpanan transaksi.

---

## Struktur Folder

```
TOKO_SKINCARE
│
├── bin
│   └── main.dart
│
├── lib
│   ├── controllers
│   │      kasir.dart
│   │      manager.dart
│   │
│   ├── exceptions
│   │      data_tidak_valid_exception.dart
│   │
│   └── models
│          produk.dart
│          skincare.dart
│          makeup.dart
│          transaksi.dart
│
└── README.md
```

---

## Daftar Produk

| Kode | Nama Produk | Harga |
|------|----------------------------|-----------|
| SK01 | Facial Wash Wardah | Rp35.000 |
| SK02 | Serum Somethinc | Rp115.000 |
| SK03 | Moisturizer Skintific | Rp139.000 |
| SK04 | Sunscreen Azarine | Rp65.000 |
| SK05 | Toner Emina | Rp42.000 |
| MK01 | Lip Tint Implora | Rp28.000 |
| MK02 | Lip Cream Wardah | Rp55.000 |
| MK03 | Cushion Skintific | Rp169.000 |
| MK04 | Loose Powder Emina | Rp49.000 |
| MK05 | Mascara Maybelline | Rp89.000 |

---

## Menu Program

```
=========================================
      GLOW BEAUTY SKINCARE STORE
=========================================

1. Lihat Produk
2. Tambah ke Keranjang
3. Lihat Keranjang
4. Cari Produk
5. Hitung Total
6. Sistem Kasir / Cetak Struk
7. Simpan Transaksi
8. Keluar
```

---

## Cara Menjalankan Program

Pastikan Dart SDK sudah terpasang.

Masuk ke folder project.

Jalankan perintah berikut:

```
dart run
```

atau

```
dart run bin/main.dart
```

---

## Contoh Alur Penggunaan

1. Masukkan nama kasir.
2. Pilih menu **Lihat Produk**.
3. Tambahkan produk ke keranjang.
4. Lihat isi keranjang.
5. Hitung total belanja.
6. Pilih menu **Sistem Kasir**.
7. Masukkan uang pembayaran.
8. Program mencetak struk beserta kembalian.
9. Simpan transaksi.
10. Keluar dari program.

---

## Contoh Struk

```
==========================================
      GLOW BEAUTY SKINCARE STORE
==========================================
Kasir : Icha

Nama Produk                 Qty   Subtotal
------------------------------------------
Serum Somethinc              2    Rp230000
Lip Tint Implora             1    Rp28000
------------------------------------------
TOTAL BELANJA               Rp258000

Bayar                       Rp300000
Kembalian                    Rp42000
==========================================
Terima Kasih Telah Berbelanja
Glow Beauty Skincare Store
==========================================
```

---

## Identitas

**Nama Program :** Sistem Toko Skincare Glow Beauty

**Bahasa Pemrograman :** Dart

**IDE :** Visual Studio Code

**Tipe Aplikasi :** Console Application (CLI)

---

## Kesimpulan

Program Sistem Toko Skincare Glow Beauty berhasil menerapkan konsep Object Oriented Programming (OOP) seperti Encapsulation, Inheritance, Polymorphism, Collection, Higher Order Function, Exception Handling, dan Async/Await. Program ini juga dilengkapi dengan sistem kasir yang mampu melakukan transaksi, menghitung total belanja, menerima pembayaran, menghitung kembalian, serta mencetak struk transaksi.
