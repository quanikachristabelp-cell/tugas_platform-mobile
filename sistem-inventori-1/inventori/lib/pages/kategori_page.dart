import 'package:flutter/material.dart';
import '../models/kategori_model.dart';
import '../services/api_service.dart';
import '../widgets/kategori_dialog.dart';

class KategoriPage extends StatefulWidget {
  const KategoriPage({super.key});

  @override
  State<KategoriPage> createState() => _KategoriPageState();
}

class _KategoriPageState extends State<KategoriPage> {
  late Future<List<Kategori>> futureKategori;

  @override
  void initState() {
    super.initState();
    loadData();
  }

  void loadData() {
    futureKategori = ApiService.getKategori();
  }

  void refreshData() {
    setState(() {
      loadData();
    });
  }

  Future<void> hapusKategori(Kategori kategori) async {
    bool? konfirmasi = await showDialog<bool>(
      context: context,
      builder: (_) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
        ),
        title: const Text(
          "Hapus Kategori",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        content: Text(
          "Yakin ingin menghapus kategori ${kategori.namaKategori}?",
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
      bool success = await ApiService.hapusKategori(
        kategori.idKategori.toString(),
      );

      if (success) {
        refreshData();

        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text("Kategori berhasil dihapus"),
              backgroundColor: Colors.green,
            ),
          );
        }
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<Kategori>>(
      future: futureKategori,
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
                        "Data Kategori",
                        style: TextStyle(
                          fontSize: 26,
                          fontWeight: FontWeight.bold,
                          color: Color(0xff1f2937),
                        ),
                      ),
                      SizedBox(height: 6),
                      Text(
                        "Kelola daftar kategori barang",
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
                        builder: (_) => KategoriDialog(
                          isEdit: false,
                          onSuccess: refreshData,
                        ),
                      );
                    },
                    icon: const Icon(Icons.add),
                    label: const Text(
                      "Tambah Kategori",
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
                      Icons.category_rounded,
                      color: Color(0xff2f80ed),
                    ),
                    const SizedBox(width: 12),
                    Text(
                      "Total Kategori: ${data.length}",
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
                          "Belum ada data kategori",
                          style: TextStyle(
                            fontSize: 16,
                            color: Colors.grey,
                          ),
                        ),
                      )
                    : SingleChildScrollView(
                        child: Container(
                          width: double.infinity,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(
                              color: const Color(0xffe5e7eb),
                            ),
                          ),
                          child: DataTable(
                            headingRowColor:
                                WidgetStateProperty.all(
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
                                  "Nama Kategori",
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
                            rows: data.map((kategori) {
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
                                        borderRadius: BorderRadius.circular(20),
                                      ),
                                      child: Text(
                                        kategori.idKategori.toString(),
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
                                            Icons.folder_rounded,
                                            color: Color(0xff2f80ed),
                                            size: 20,
                                          ),
                                        ),
                                        const SizedBox(width: 12),
                                        Text(
                                          kategori.namaKategori,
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
                                                builder: (_) => KategoriDialog(
                                                  isEdit: true,
                                                  kategori: kategori,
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
                                              hapusKategori(kategori);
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
            ],
          ),
        );
      },
    );
  }
}