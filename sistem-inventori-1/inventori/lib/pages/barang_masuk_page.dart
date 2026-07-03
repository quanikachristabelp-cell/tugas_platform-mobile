import 'package:flutter/material.dart';
import '../models/barang_model.dart';
import '../services/api_service.dart';

class BarangMasukPage extends StatefulWidget {
  const BarangMasukPage({super.key});

  @override
  State<BarangMasukPage> createState() => _BarangMasukPageState();
}

class _BarangMasukPageState extends State<BarangMasukPage> {
  late Future<List<dynamic>> futureMasuk;
  late Future<List<Barang>> futureBarang;

  @override
  void initState() {
    super.initState();
    loadData();
  }

  void loadData() {
    futureMasuk = ApiService.getBarangMasuk();
    futureBarang = ApiService.getBarang();
  }

  void refreshData() {
    setState(() {
      loadData();
    });
  }

  Future<void> tampilFormTambah() async {
    String? idBarang;
    final jumlahController = TextEditingController();
    final tanggalController = TextEditingController(
      text: DateTime.now().toString().substring(0, 10),
    );

    await showDialog(
      context: context,
      builder: (_) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
          ),
          title: const Text(
            "Tambah Barang Masuk",
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          content: SizedBox(
            width: 420,
            child: FutureBuilder<List<Barang>>(
              future: futureBarang,
              builder: (context, snapshot) {
                final barang = snapshot.data ?? [];

                return Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    DropdownButtonFormField<String>(
                      value: idBarang,
                      decoration: InputDecoration(
                        labelText: "Pilih Barang",
                        prefixIcon: const Icon(Icons.inventory_2_rounded),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
                      items: barang.map((b) {
                        return DropdownMenuItem(
                          value: b.idBarang.toString(),
                          child: Text(b.namaBarang),
                        );
                      }).toList(),
                      onChanged: (value) {
                        idBarang = value;
                      },
                    ),
                    const SizedBox(height: 14),
                    TextField(
                      controller: jumlahController,
                      keyboardType: TextInputType.number,
                      decoration: InputDecoration(
                        labelText: "Jumlah Masuk",
                        prefixIcon: const Icon(Icons.add_box_rounded),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
                    ),
                    const SizedBox(height: 14),
                    TextField(
                      controller: tanggalController,
                      decoration: InputDecoration(
                        labelText: "Tanggal",
                        prefixIcon: const Icon(Icons.date_range_rounded),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text("Batal"),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xff2f6fa3),
                foregroundColor: Colors.white,
              ),
              onPressed: () async {
                if (idBarang == null || jumlahController.text.isEmpty) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("Data belum lengkap")),
                  );
                  return;
                }

                final success = await ApiService.tambahBarangMasuk(
                  idBarang: idBarang!,
                  jumlah: jumlahController.text.trim(),
                  tanggal: tanggalController.text.trim(),
                );

                if (!mounted) return;

                if (success) {
                  Navigator.pop(context);
                  refreshData();

                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text("Barang masuk berhasil disimpan"),
                      backgroundColor: Colors.green,
                    ),
                  );
                }
              },
              child: const Text("Simpan"),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<dynamic>>(
      future: futureMasuk,
      builder: (context, snapshot) {
        final data = snapshot.data ?? [];

        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }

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
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Barang Masuk",
                        style: TextStyle(
                          fontSize: 26,
                          fontWeight: FontWeight.bold,
                          color: Color(0xff1f2937),
                        ),
                      ),
                      SizedBox(height: 6),
                      Text(
                        "Catatan barang yang masuk ke gudang",
                        style: TextStyle(color: Colors.grey),
                      ),
                    ],
                  ),
                  ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xff10b981),
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 22,
                        vertical: 16,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                    ),
                    onPressed: tampilFormTambah,
                    icon: const Icon(Icons.add),
                    label: const Text("Tambah Masuk"),
                  ),
                ],
              ),
              const SizedBox(height: 24),
              Expanded(
                child: data.isEmpty
                    ? const Center(
                        child: Text(
                          "Belum ada data barang masuk",
                          style: TextStyle(color: Colors.grey),
                        ),
                      )
                    : SingleChildScrollView(
                        child: Container(
                          width: double.infinity,
                          decoration: BoxDecoration(
                            border: Border.all(color: Color(0xffe5e7eb)),
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: DataTable(
                            headingRowColor: WidgetStateProperty.all(
                              const Color(0xfff8fafc),
                            ),
                            columns: const [
                              DataColumn(label: Text("ID")),
                              DataColumn(label: Text("Nama Barang")),
                              DataColumn(label: Text("Jumlah")),
                              DataColumn(label: Text("Tanggal")),
                            ],
                            rows: data.map((item) {
                              return DataRow(
                                cells: [
                                  DataCell(Text(item["id_masuk"].toString())),
                                  DataCell(Text(item["nama_barang"].toString())),
                                  DataCell(
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 12,
                                        vertical: 7,
                                      ),
                                      decoration: BoxDecoration(
                                        color: const Color(0xffecfdf5),
                                        borderRadius: BorderRadius.circular(20),
                                      ),
                                      child: Text(
                                        "+${item["jumlah"]}",
                                        style: const TextStyle(
                                          color: Color(0xff047857),
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ),
                                  ),
                                  DataCell(Text(item["tanggal"].toString())),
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