import 'package:flutter/material.dart';
import '../models/barang_model.dart';
import '../services/api_service.dart';
import '../widgets/barang_dialog.dart';

class BarangPage extends StatefulWidget {
  final String role;

  const BarangPage({
    super.key,
    required this.role,
  });

  @override
  State<BarangPage> createState() => _BarangPageState();
}

class _BarangPageState extends State<BarangPage> {
  late Future<List<Barang>> futureBarang;
  final TextEditingController searchController = TextEditingController();

  String searchText = "";

  bool get isAdmin => widget.role == "admin";

  @override
  void initState() {
    super.initState();
    loadData();

    searchController.addListener(() {
      setState(() {
        searchText = searchController.text.toLowerCase();
      });
    });
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  void loadData() {
    futureBarang = ApiService.getBarang();
  }

  void refreshData() {
    setState(() {
      loadData();
    });
  }

  Future<void> hapusBarang(Barang barang) async {
    bool? konfirmasi = await showDialog<bool>(
      context: context,
      builder: (_) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
        ),
        title: const Text(
          "Hapus Data",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        content: const Text("Yakin ingin menghapus data ini?"),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context, false);
            },
            child: const Text("Batal"),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
              foregroundColor: Colors.white,
            ),
            onPressed: () {
              Navigator.pop(context, true);
            },
            child: const Text("Hapus"),
          ),
        ],
      ),
    );

    if (konfirmasi == true) {
      bool success = await ApiService.hapusBarang(
        barang.idBarang.toString(),
      );

      if (success) {
        refreshData();

        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text("Data berhasil dihapus"),
              backgroundColor: Colors.green,
            ),
          );
        }
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<Barang>>(
      future: futureBarang,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(
            child: CircularProgressIndicator(),
          );
        }

        if (snapshot.hasError) {
          return Center(
            child: Text(
              snapshot.error.toString(),
              style: const TextStyle(color: Colors.red),
            ),
          );
        }

        final data = snapshot.data ?? [];

        final filteredData = data.where((barang) {
          return barang.namaBarang.toLowerCase().contains(searchText) ||
              barang.namaKategori.toLowerCase().contains(searchText) ||
              barang.namaSupplier.toLowerCase().contains(searchText);
        }).toList();

        return Container(
          margin: const EdgeInsets.all(20),
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(22),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 18,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // HEADER
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        isAdmin ? "Daftar Stok Barang" : "Data Barang Petugas",
                        style: const TextStyle(
                          fontSize: 26,
                          fontWeight: FontWeight.bold,
                          color: Color(0xff1f2937),
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        isAdmin
                            ? "Kelola data barang, stok, harga, kategori dan supplier"
                            : "Petugas hanya dapat melihat dan mencari data barang",
                        style: const TextStyle(
                          fontSize: 14,
                          color: Colors.grey,
                        ),
                      ),
                    ],
                  ),

                  if (isAdmin)
                    ElevatedButton.icon(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xff7e57c2),
                        foregroundColor: Colors.white,
                        elevation: 0,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 18,
                          vertical: 15,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                      ),
                      onPressed: () {
                        showDialog(
                          context: context,
                          builder: (_) => BarangDialog(
                            isEdit: false,
                            onSuccess: refreshData,
                          ),
                        );
                      },
                      icon: const Icon(Icons.add),
                      label: const Text(
                        "Tambah Barang",
                        style: TextStyle(fontWeight: FontWeight.w600),
                      ),
                    ),
                ],
              ),

              const SizedBox(height: 24),

              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 14,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xffeef6ff),
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(
                        color: const Color(0xffd7eaff),
                      ),
                    ),
                    child: Row(
                      children: [
                        const Icon(
                          Icons.inventory_2_rounded,
                          color: Color(0xff2f80ed),
                        ),
                        const SizedBox(width: 10),
                        Text(
                          "Total Barang: ${data.length}",
                          style: const TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                            color: Color(0xff1f2937),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: TextField(
                      controller: searchController,
                      decoration: InputDecoration(
                        hintText: "Cari Barang, Kategori, Supplier",
                        prefixIcon: const Icon(Icons.search_rounded),
                        filled: true,
                        fillColor: const Color(0xfff8fafc),
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 18,
                          vertical: 15,
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(16),
                          borderSide: const BorderSide(
                            color: Color(0xffe5e7eb),
                          ),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(16),
                          borderSide: const BorderSide(
                            color: Color(0xffe5e7eb),
                          ),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(16),
                          borderSide: const BorderSide(
                            color: Color(0xff2f80ed),
                            width: 1.4,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 22),

              Expanded(
                child: filteredData.isEmpty
                    ? const Center(
                        child: Text(
                          "Data barang tidak ditemukan",
                          style: TextStyle(
                            fontSize: 16,
                            color: Colors.grey,
                          ),
                        ),
                      )
                    : LayoutBuilder(
                        builder: (context, constraints) {
                          return SingleChildScrollView(
                            child: SizedBox(
                              width: constraints.maxWidth,
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(16),
                                child: Container(
                                  decoration: BoxDecoration(
                                    border: Border.all(
                                      color: const Color(0xffe5e7eb),
                                    ),
                                    borderRadius: BorderRadius.circular(16),
                                  ),
                                  child: DataTable(
                                    headingRowColor: WidgetStateProperty.all(
                                      const Color(0xfff8fafc),
                                    ),
                                    headingRowHeight: 54,
                                    dataRowMinHeight: 58,
                                    dataRowMaxHeight: 66,
                                    horizontalMargin: 18,
                                    columnSpacing: 24,
                                    dividerThickness: 0.8,
                                    columns: [
                                      const DataColumn(label: Text("ID")),
                                      const DataColumn(
                                        label: Text("Nama Barang"),
                                      ),
                                      const DataColumn(label: Text("Kategori")),
                                      const DataColumn(label: Text("Supplier")),
                                      const DataColumn(label: Text("Stok")),
                                      const DataColumn(label: Text("Harga")),
                                      if (isAdmin)
                                        const DataColumn(label: Text("Aksi")),
                                    ],
                                    rows: filteredData.map((barang) {
                                      return DataRow(
                                        cells: [
                                          DataCell(
                                            Container(
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                horizontal: 11,
                                                vertical: 6,
                                              ),
                                              decoration: BoxDecoration(
                                                color: const Color(0xffedf2ff),
                                                borderRadius:
                                                    BorderRadius.circular(20),
                                              ),
                                              child: Text(
                                                barang.idBarang.toString(),
                                                style: const TextStyle(
                                                  fontWeight: FontWeight.bold,
                                                  color: Color(0xff3155a4),
                                                ),
                                              ),
                                            ),
                                          ),

                                          DataCell(
                                            Row(
                                              children: [
                                                Container(
                                                  width: 34,
                                                  height: 34,
                                                  decoration: BoxDecoration(
                                                    color:
                                                        const Color(0xffe3f2fd),
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                      10,
                                                    ),
                                                  ),
                                                  child: const Icon(
                                                    Icons.inventory_rounded,
                                                    color: Color(0xff2f80ed),
                                                    size: 19,
                                                  ),
                                                ),
                                                const SizedBox(width: 10),
                                                Text(
                                                  barang.namaBarang,
                                                  overflow:
                                                      TextOverflow.ellipsis,
                                                  style: const TextStyle(
                                                    fontSize: 15,
                                                    fontWeight: FontWeight.w500,
                                                    color: Color(0xff111827),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),

                                          DataCell(
                                            Container(
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                horizontal: 10,
                                                vertical: 7,
                                              ),
                                              decoration: BoxDecoration(
                                                color: const Color(0xffecfdf5),
                                                borderRadius:
                                                    BorderRadius.circular(20),
                                              ),
                                              child: Text(
                                                barang.namaKategori,
                                                overflow: TextOverflow.ellipsis,
                                                style: const TextStyle(
                                                  fontWeight: FontWeight.w600,
                                                  color: Color(0xff047857),
                                                ),
                                              ),
                                            ),
                                          ),

                                          DataCell(
                                            Text(
                                              barang.namaSupplier,
                                              overflow: TextOverflow.ellipsis,
                                              style: const TextStyle(
                                                fontSize: 15,
                                                color: Color(0xff374151),
                                              ),
                                            ),
                                          ),

                                          DataCell(
                                            Container(
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                horizontal: 11,
                                                vertical: 7,
                                              ),
                                              decoration: BoxDecoration(
                                                color: barang.stok <= 5
                                                    ? const Color(0xffffebee)
                                                    : const Color(0xffeef6ff),
                                                borderRadius:
                                                    BorderRadius.circular(20),
                                              ),
                                              child: Text(
                                                barang.stok.toString(),
                                                style: TextStyle(
                                                  fontWeight: FontWeight.bold,
                                                  color: barang.stok <= 5
                                                      ? Colors.red
                                                      : const Color(0xff2f80ed),
                                                ),
                                              ),
                                            ),
                                          ),

                                          DataCell(
                                            Text(
                                              "Rp ${barang.harga.toStringAsFixed(0)}",
                                              style: const TextStyle(
                                                fontSize: 15,
                                                fontWeight: FontWeight.w600,
                                                color: Color(0xff111827),
                                              ),
                                            ),
                                          ),

                                          if (isAdmin)
                                            DataCell(
                                              Row(
                                                mainAxisSize: MainAxisSize.min,
                                                children: [
                                                  Container(
                                                    width: 38,
                                                    height: 38,
                                                    decoration: BoxDecoration(
                                                      color: const Color(
                                                        0xffe3f2fd,
                                                      ),
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                        10,
                                                      ),
                                                    ),
                                                    child: IconButton(
                                                      padding: EdgeInsets.zero,
                                                      tooltip: "Edit",
                                                      onPressed: () {
                                                        showDialog(
                                                          context: context,
                                                          builder: (_) =>
                                                              BarangDialog(
                                                            isEdit: true,
                                                            barang: {
                                                              "id_barang":
                                                                  barang
                                                                      .idBarang
                                                                      .toString(),
                                                              "nama_barang":
                                                                  barang
                                                                      .namaBarang,
                                                              "id_kategori":
                                                                  barang
                                                                      .idKategori
                                                                      .toString(),
                                                              "id_supplier":
                                                                  barang
                                                                      .idSupplier
                                                                      .toString(),
                                                              "stok": barang
                                                                  .stok
                                                                  .toString(),
                                                              "harga": barang
                                                                  .harga
                                                                  .toString(),
                                                            },
                                                            onSuccess:
                                                                refreshData,
                                                          ),
                                                        );
                                                      },
                                                      icon: const Icon(
                                                        Icons.edit_rounded,
                                                        color:
                                                            Color(0xff2f80ed),
                                                        size: 22,
                                                      ),
                                                    ),
                                                  ),
                                                  const SizedBox(width: 8),
                                                  Container(
                                                    width: 38,
                                                    height: 38,
                                                    decoration: BoxDecoration(
                                                      color: const Color(
                                                        0xffffebee,
                                                      ),
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                        10,
                                                      ),
                                                    ),
                                                    child: IconButton(
                                                      padding: EdgeInsets.zero,
                                                      tooltip: "Hapus",
                                                      onPressed: () {
                                                        hapusBarang(barang);
                                                      },
                                                      icon: const Icon(
                                                        Icons.delete_rounded,
                                                        color: Colors.red,
                                                        size: 22,
                                                      ),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                        ],
                                      );
                                    }).toList(),
                                  ),
                                ),
                              ),
                            ),
                          );
                        },
                      ),
              ),
            ],
          ),
        );
      },
    );
  }
}