import 'package:flutter/material.dart';
import '../models/supplier_model.dart';
import '../services/api_service.dart';
import '../widgets/supplier_dialog.dart';

class SupplierPage extends StatefulWidget {
  const SupplierPage({super.key});

  @override
  State<SupplierPage> createState() => _SupplierPageState();
}

class _SupplierPageState extends State<SupplierPage> {
  late Future<List<Supplier>> futureSupplier;

  @override
  void initState() {
    super.initState();
    loadData();
  }

  void loadData() {
    futureSupplier = ApiService.getSupplier();
  }

  void refreshData() {
    setState(() {
      loadData();
    });
  }

  Future<void> hapusSupplier(Supplier supplier) async {
    bool? konfirmasi = await showDialog<bool>(
      context: context,
      builder: (_) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
        ),
        title: const Text(
          "Hapus Supplier",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        content: Text(
          "Yakin ingin menghapus ${supplier.namaSupplier}?",
        ),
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
      bool success = await ApiService.hapusSupplier(
        supplier.idSupplier.toString(),
      );

      if (success) {
        refreshData();

        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text("Supplier berhasil dihapus"),
              backgroundColor: Colors.green,
            ),
          );
        }
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<Supplier>>(
      future: futureSupplier,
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
                  const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Data Supplier",
                        style: TextStyle(
                          fontSize: 26,
                          fontWeight: FontWeight.bold,
                          color: Color(0xff1f2937),
                        ),
                      ),
                      SizedBox(height: 6),
                      Text(
                        "Kelola data supplier barang",
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.grey,
                        ),
                      ),
                    ],
                  ),

                  ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xff7e57c2),
                      foregroundColor: Colors.white,
                      elevation: 0,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 22,
                        vertical: 16,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                    ),
                    onPressed: () {
                      showDialog(
                        context: context,
                        builder: (_) => SupplierDialog(
                          isEdit: false,
                          onSuccess: refreshData,
                        ),
                      );
                    },
                    icon: const Icon(Icons.add),
                    label: const Text(
                      "Tambah Supplier",
                      style: TextStyle(fontWeight: FontWeight.w600),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 28),

              // INFO CARD
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 18,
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
                      Icons.local_shipping_rounded,
                      color: Color(0xff2f80ed),
                    ),
                    const SizedBox(width: 12),
                    Text(
                      "Total Supplier: ${data.length}",
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                        color: Color(0xff1f2937),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 22),

              // TABLE
              Expanded(
                child: data.isEmpty
                    ? const Center(
                        child: Text(
                          "Belum ada data supplier",
                          style: TextStyle(
                            fontSize: 16,
                            color: Colors.grey,
                          ),
                        ),
                      )
                    : SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: SingleChildScrollView(
                          child: Container(
                            constraints: const BoxConstraints(
                              minWidth: 850,
                            ),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(16),
                              border: Border.all(
                                color: Color(0xffe5e7eb),
                              ),
                            ),
                            child: DataTable(
                              headingRowColor: WidgetStateProperty.all(
                                const Color(0xfff8fafc),
                              ),
                              headingRowHeight: 56,
                              dataRowMinHeight: 60,
                              dataRowMaxHeight: 68,
                              columnSpacing: 40,
                              dividerThickness: 0.8,
                              columns: const [
                                DataColumn(
                                  label: Text(
                                    "ID",
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      color: Color(0xff374151),
                                    ),
                                  ),
                                ),
                                DataColumn(
                                  label: Text(
                                    "Nama Supplier",
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      color: Color(0xff374151),
                                    ),
                                  ),
                                ),
                                DataColumn(
                                  label: Text(
                                    "Alamat",
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      color: Color(0xff374151),
                                    ),
                                  ),
                                ),
                                DataColumn(
                                  label: Text(
                                    "Telepon",
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      color: Color(0xff374151),
                                    ),
                                  ),
                                ),
                                DataColumn(
                                  label: Text(
                                    "Aksi",
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      color: Color(0xff374151),
                                    ),
                                  ),
                                ),
                              ],
                              rows: data.map((supplier) {
                                return DataRow(
                                  cells: [
                                    DataCell(
                                      Container(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 12,
                                          vertical: 6,
                                        ),
                                        decoration: BoxDecoration(
                                          color: const Color(0xffedf2ff),
                                          borderRadius:
                                              BorderRadius.circular(20),
                                        ),
                                        child: Text(
                                          supplier.idSupplier.toString(),
                                          style: const TextStyle(
                                            fontWeight: FontWeight.w600,
                                            color: Color(0xff3155a4),
                                          ),
                                        ),
                                      ),
                                    ),

                                    DataCell(
                                      Row(
                                        children: [
                                          Container(
                                            width: 36,
                                            height: 36,
                                            decoration: BoxDecoration(
                                              color: const Color(0xffe3f2fd),
                                              borderRadius:
                                                  BorderRadius.circular(10),
                                            ),
                                            child: const Icon(
                                              Icons.store_rounded,
                                              color: Color(0xff2f80ed),
                                              size: 20,
                                            ),
                                          ),
                                          const SizedBox(width: 12),
                                          Text(
                                            supplier.namaSupplier,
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
                                      Text(
                                        supplier.alamat,
                                        style: const TextStyle(
                                          fontSize: 15,
                                          color: Color(0xff374151),
                                        ),
                                      ),
                                    ),

                                    DataCell(
                                      Row(
                                        children: [
                                          const Icon(
                                            Icons.phone_rounded,
                                            size: 17,
                                            color: Color(0xff2f80ed),
                                          ),
                                          const SizedBox(width: 8),
                                          Text(
                                            supplier.telepon,
                                            style: const TextStyle(
                                              fontSize: 15,
                                              color: Color(0xff374151),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),

                                    DataCell(
                                      Row(
                                        children: [
                                          Container(
                                            decoration: BoxDecoration(
                                              color: const Color(0xffe3f2fd),
                                              borderRadius:
                                                  BorderRadius.circular(10),
                                            ),
                                            child: IconButton(
                                              tooltip: "Edit",
                                              onPressed: () {
                                                showDialog(
                                                  context: context,
                                                  builder: (_) =>
                                                      SupplierDialog(
                                                    isEdit: true,
                                                    supplier: supplier,
                                                    onSuccess: refreshData,
                                                  ),
                                                );
                                              },
                                              icon: const Icon(
                                                Icons.edit_rounded,
                                                color: Color(0xff2f80ed),
                                              ),
                                            ),
                                          ),

                                          const SizedBox(width: 10),

                                          Container(
                                            decoration: BoxDecoration(
                                              color: const Color(0xffffebee),
                                              borderRadius:
                                                  BorderRadius.circular(10),
                                            ),
                                            child: IconButton(
                                              tooltip: "Hapus",
                                              onPressed: () {
                                                hapusSupplier(supplier);
                                              },
                                              icon: const Icon(
                                                Icons.delete_rounded,
                                                color: Colors.red,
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
              ),
            ],
          ),
        );
      },
    );
  }
}