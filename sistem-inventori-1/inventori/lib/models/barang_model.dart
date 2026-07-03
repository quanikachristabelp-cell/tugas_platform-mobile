class Barang {
  final int idBarang;
  final String namaBarang;
  final int idKategori;
  final int idSupplier;
  final String namaKategori;
  final String namaSupplier;
  final int stok;
  final double harga;

  Barang({
    required this.idBarang,
    required this.namaBarang,
    required this.idKategori,
    required this.idSupplier,
    required this.namaKategori,
    required this.namaSupplier,
    required this.stok,
    required this.harga,
  });

  factory Barang.fromJson(
      Map<String, dynamic> json) {

    return Barang(
      idBarang:
          int.parse(json['id_barang'].toString()),

      namaBarang:
          json['nama_barang'].toString(),

      idKategori:
          int.parse(json['id_kategori'].toString()),

      idSupplier:
          int.parse(json['id_supplier'].toString()),

      namaKategori:
          json['nama_kategori'].toString(),

      namaSupplier:
          json['nama_supplier'].toString(),

      stok:
          int.parse(json['stok'].toString()),

      harga:
          double.parse(json['harga'].toString()),
    );
  }
}