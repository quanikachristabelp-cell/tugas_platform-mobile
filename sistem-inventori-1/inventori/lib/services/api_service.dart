import 'dart:convert';
import 'package:http/http.dart' as http;

import '../models/barang_model.dart';
import '../models/kategori_model.dart';
import '../models/supplier_model.dart';

class ApiService {
  static const String base = "http://localhost/sistem-inventori/inventori/api";

  // ==================================================
  // LOGIN & REGISTER
  // ==================================================

  static Future<Map<String, dynamic>> login({
    required String username,
    required String password,
  }) async {
    final response = await http.post(
      Uri.parse("$base/login.php"),
      body: {
        "username": username,
        "password": password,
      },
    );

    return jsonDecode(response.body);
  }

  static Future<Map<String, dynamic>> register({
    required String nama,
    required String username,
    required String password,
    required String role,
  }) async {
    final response = await http.post(
      Uri.parse("$base/register.php"),
      body: {
        "nama": nama,
        "username": username,
        "password": password,
        "role": role,
      },
    );

    return jsonDecode(response.body);
  }

  // ==================================================
  // BARANG
  // ==================================================

  static Future<List<Barang>> getBarang() async {
    final response = await http.get(
      Uri.parse("$base/barang.php"),
    );

    if (response.statusCode == 200) {
      final List data = jsonDecode(response.body);
      return data.map((e) => Barang.fromJson(e)).toList();
    }

    throw Exception("Gagal mengambil data barang");
  }

  static Future<bool> tambahBarang({
    required String namaBarang,
    required String idKategori,
    required String idSupplier,
    required String stok,
    required String harga,
  }) async {
    final response = await http.post(
      Uri.parse("$base/tambah_barang.php"),
      body: {
        "nama_barang": namaBarang,
        "id_kategori": idKategori,
        "id_supplier": idSupplier,
        "stok": stok,
        "harga": harga,
      },
    );

    final result = jsonDecode(response.body);
    return result["success"] == true || result["status"] == true;
  }

  static Future<bool> editBarang({
    required String idBarang,
    required String namaBarang,
    required String idKategori,
    required String idSupplier,
    required String stok,
    required String harga,
  }) async {
    final response = await http.post(
      Uri.parse("$base/edit_barang.php"),
      body: {
        "id_barang": idBarang,
        "nama_barang": namaBarang,
        "id_kategori": idKategori,
        "id_supplier": idSupplier,
        "stok": stok,
        "harga": harga,
      },
    );

    final result = jsonDecode(response.body);
    return result["success"] == true || result["status"] == true;
  }

  static Future<bool> hapusBarang(String idBarang) async {
    final response = await http.post(
      Uri.parse("$base/hapus_barang.php"),
      body: {
        "id_barang": idBarang,
      },
    );

    final result = jsonDecode(response.body);
    return result["success"] == true || result["status"] == true;
  }

  // ==================================================
  // BARANG MASUK
  // ==================================================

  static Future<List<dynamic>> getBarangMasuk() async {
    final response = await http.get(
      Uri.parse("$base/barang_masuk.php"),
    );

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    }

    throw Exception("Gagal mengambil data barang masuk");
  }

  static Future<bool> tambahBarangMasuk({
    required String idBarang,
    required String jumlah,
    required String tanggal,
  }) async {
    final response = await http.post(
      Uri.parse("$base/tambah_barang_masuk.php"),
      body: {
        "id_barang": idBarang,
        "jumlah": jumlah,
        "tanggal": tanggal,
      },
    );

    final result = jsonDecode(response.body);
    return result["success"] == true || result["status"] == true;
  }

  // ==================================================
  // BARANG KELUAR
  // ==================================================

  static Future<List<dynamic>> getBarangKeluar() async {
    final response = await http.get(
      Uri.parse("$base/barang_keluar.php"),
    );

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    }

    throw Exception("Gagal mengambil data barang keluar");
  }

  static Future<bool> tambahBarangKeluar({
    required String idBarang,
    required String jumlah,
    required String tanggal,
  }) async {
    final response = await http.post(
      Uri.parse("$base/tambah_barang_keluar.php"),
      body: {
        "id_barang": idBarang,
        "jumlah": jumlah,
        "tanggal": tanggal,
      },
    );

    final result = jsonDecode(response.body);
    return result["success"] == true || result["status"] == true;
  }

  // ==================================================
  // KATEGORI
  // ==================================================

  static Future<List<Kategori>> getKategori() async {
    final response = await http.get(
      Uri.parse("$base/kategori.php"),
    );

    if (response.statusCode == 200) {
      final List data = jsonDecode(response.body);
      return data.map((e) => Kategori.fromJson(e)).toList();
    }

    throw Exception("Gagal mengambil kategori");
  }

  static Future<bool> tambahKategori(String namaKategori) async {
    final response = await http.post(
      Uri.parse("$base/tambah_kategori.php"),
      body: {
        "nama_kategori": namaKategori,
      },
    );

    final result = jsonDecode(response.body);
    return result["success"] == true || result["status"] == true;
  }

  static Future<bool> editKategori({
    required String idKategori,
    required String namaKategori,
  }) async {
    final response = await http.post(
      Uri.parse("$base/edit_kategori.php"),
      body: {
        "id_kategori": idKategori,
        "nama_kategori": namaKategori,
      },
    );

    final result = jsonDecode(response.body);
    return result["success"] == true || result["status"] == true;
  }

  static Future<bool> hapusKategori(String idKategori) async {
    final response = await http.post(
      Uri.parse("$base/hapus_kategori.php"),
      body: {
        "id_kategori": idKategori,
      },
    );

    final result = jsonDecode(response.body);
    return result["success"] == true || result["status"] == true;
  }

  // ==================================================
  // SUPPLIER
  // ==================================================

  static Future<List<Supplier>> getSupplier() async {
    final response = await http.get(
      Uri.parse("$base/supplier.php"),
    );

    if (response.statusCode == 200) {
      final List data = jsonDecode(response.body);
      return data.map((e) => Supplier.fromJson(e)).toList();
    }

    throw Exception("Gagal mengambil supplier");
  }

  static Future<bool> tambahSupplier({
    required String namaSupplier,
    required String alamat,
    required String telepon,
  }) async {
    final response = await http.post(
      Uri.parse("$base/tambah_supplier.php"),
      body: {
        "nama_supplier": namaSupplier,
        "alamat": alamat,
        "telepon": telepon,
      },
    );

    final result = jsonDecode(response.body);
    return result["success"] == true || result["status"] == true;
  }

  static Future<bool> editSupplier({
    required String idSupplier,
    required String namaSupplier,
    required String alamat,
    required String telepon,
  }) async {
    final response = await http.post(
      Uri.parse("$base/edit_supplier.php"),
      body: {
        "id_supplier": idSupplier,
        "nama_supplier": namaSupplier,
        "alamat": alamat,
        "telepon": telepon,
      },
    );

    final result = jsonDecode(response.body);
    return result["success"] == true || result["status"] == true;
  }

  static Future<bool> hapusSupplier(String idSupplier) async {
    final response = await http.post(
      Uri.parse("$base/hapus_supplier.php"),
      body: {
        "id_supplier": idSupplier,
      },
    );

    final result = jsonDecode(response.body);
    return result["success"] == true || result["status"] == true;
  }
}