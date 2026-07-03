class Supplier {
  final int idSupplier;
  final String namaSupplier;
  final String alamat;
  final String telepon;

  Supplier({
    required this.idSupplier,
    required this.namaSupplier,
    required this.alamat,
    required this.telepon,
  });

  factory Supplier.fromJson(
      Map<String, dynamic> json) {
    return Supplier(
      idSupplier: int.parse(
        json['id_supplier'].toString(),
      ),

      namaSupplier:
          json['nama_supplier'].toString(),

      alamat:
          json['alamat'].toString(),

      telepon:
          json['telepon'].toString(),
    );
  }
}