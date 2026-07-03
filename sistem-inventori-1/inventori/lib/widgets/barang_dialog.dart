import 'package:flutter/material.dart';
import '../services/api_service.dart';
import '../models/kategori_model.dart';
import '../models/supplier_model.dart';

class BarangDialog extends StatefulWidget {
  final bool isEdit;
  final Map<String, dynamic>? barang;
  final VoidCallback onSuccess;

  const BarangDialog({
    super.key,
    required this.isEdit,
    this.barang,
    required this.onSuccess,
  });

  @override
  State<BarangDialog> createState() =>
      _BarangDialogState();
}

class _BarangDialogState
    extends State<BarangDialog> {

  final namaController =
      TextEditingController();

  final stokController =
      TextEditingController();

  final hargaController =
      TextEditingController();

  List<Kategori> kategoriList = [];
  List<Supplier> supplierList = [];

  String? selectedKategori;
  String? selectedSupplier;

  bool loading = false;

  @override
  void initState() {
    super.initState();

    loadData();

    if (widget.isEdit &&
        widget.barang != null) {

      namaController.text =
          widget.barang!['nama_barang'];

      stokController.text =
          widget.barang!['stok']
              .toString();

      hargaController.text =
          widget.barang!['harga']
              .toString();

      selectedKategori =
          widget.barang!['id_kategori']
              .toString();

      selectedSupplier =
          widget.barang!['id_supplier']
              .toString();
    }
  }

  Future<void> loadData() async {

    final kategori =
        await ApiService.getKategori();

    final supplier =
        await ApiService.getSupplier();

    setState(() {

      kategoriList = kategori;
      supplierList = supplier;

    });
  }

  Future<void> simpan() async {

    if (namaController.text.isEmpty ||
        stokController.text.isEmpty ||
        hargaController.text.isEmpty ||
        selectedKategori == null ||
        selectedSupplier == null) {

      ScaffoldMessenger.of(context)
          .showSnackBar(
        const SnackBar(
          content:
              Text("Lengkapi data"),
        ),
      );

      return;
    }

    setState(() {
      loading = true;
    });

    bool success = false;

    if (widget.isEdit) {

      success =
          await ApiService.editBarang(

        idBarang:
            widget.barang!['id_barang']
                .toString(),

        namaBarang:
            namaController.text,

        idKategori:
            selectedKategori!,

        idSupplier:
            selectedSupplier!,

        stok:
            stokController.text,

        harga:
            hargaController.text,
      );

    } else {

      success =
          await ApiService.tambahBarang(

        namaBarang:
            namaController.text,

        idKategori:
            selectedKategori!,

        idSupplier:
            selectedSupplier!,

        stok:
            stokController.text,

        harga:
            hargaController.text,
      );
    }

    setState(() {
      loading = false;
    });

    if (success) {

      widget.onSuccess();

      if (mounted) {

        Navigator.pop(context);

        ScaffoldMessenger.of(context)
            .showSnackBar(

          SnackBar(
            content: Text(
              widget.isEdit
                  ? "Data berhasil diperbarui"
                  : "Data berhasil ditambahkan",
            ),
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {

    return AlertDialog(

      title: Text(
        widget.isEdit
            ? "Edit Barang"
            : "Tambah Barang",
      ),

      content: SizedBox(

        width: 450,

        child: SingleChildScrollView(

          child: Column(

            mainAxisSize:
                MainAxisSize.min,

            children: [

              TextField(
                controller:
                    namaController,

                decoration:
                    const InputDecoration(
                  labelText:
                      "Nama Barang",
                ),
              ),

              const SizedBox(height: 15),

              DropdownButtonFormField<String>(

                value:
                    selectedKategori,

                decoration:
                    const InputDecoration(
                  labelText:
                      "Kategori",
                ),

                items:
                    kategoriList.map((e) {

                  return DropdownMenuItem(

                    value:
                        e.idKategori
                            .toString(),

                    child: Text(
                      e.namaKategori,
                    ),
                  );
                }).toList(),

                onChanged: (value) {

                  setState(() {

                    selectedKategori =
                        value;
                  });
                },
              ),

              const SizedBox(height: 15),

              DropdownButtonFormField<String>(

                value:
                    selectedSupplier,

                decoration:
                    const InputDecoration(
                  labelText:
                      "Supplier",
                ),

                items:
                    supplierList.map((e) {

                  return DropdownMenuItem(

                    value:
                        e.idSupplier
                            .toString(),

                    child: Text(
                      e.namaSupplier,
                    ),
                  );
                }).toList(),

                onChanged: (value) {

                  setState(() {

                    selectedSupplier =
                        value;
                  });
                },
              ),

              const SizedBox(height: 15),

              TextField(
                controller:
                    stokController,

                keyboardType:
                    TextInputType.number,

                decoration:
                    const InputDecoration(
                  labelText:
                      "Stok",
                ),
              ),

              const SizedBox(height: 15),

              TextField(
                controller:
                    hargaController,

                keyboardType:
                    TextInputType.number,

                decoration:
                    const InputDecoration(
                  labelText:
                      "Harga",
                ),
              ),
            ],
          ),
        ),
      ),

      actions: [

        TextButton(
          onPressed: () {
            Navigator.pop(context);
          },
          child: const Text(
            "Batal",
          ),
        ),

        ElevatedButton(

          onPressed:
              loading ? null : simpan,

          child: loading

              ? const SizedBox(
                  width: 18,
                  height: 18,
                  child:
                      CircularProgressIndicator(
                    strokeWidth: 2,
                  ),
                )

              : const Text(
                  "Simpan",
                ),
        ),
      ],
    );
  }
}