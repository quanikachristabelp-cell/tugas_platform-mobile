import 'package:flutter/material.dart';
import '../models/supplier_model.dart';
import '../services/api_service.dart';

class SupplierDialog extends StatefulWidget {
  final bool isEdit;
  final Supplier? supplier;
  final VoidCallback onSuccess;

  const SupplierDialog({
    super.key,
    required this.isEdit,
    this.supplier,
    required this.onSuccess,
  });

  @override
  State<SupplierDialog> createState() =>
      _SupplierDialogState();
}

class _SupplierDialogState
    extends State<SupplierDialog> {

  final namaController =
      TextEditingController();

  final alamatController =
      TextEditingController();

  final teleponController =
      TextEditingController();

  bool loading = false;

  @override
  void initState() {
    super.initState();

    if (widget.isEdit &&
        widget.supplier != null) {

      namaController.text =
          widget.supplier!.namaSupplier;

      alamatController.text =
          widget.supplier!.alamat;

      teleponController.text =
          widget.supplier!.telepon;
    }
  }

  Future<void> simpan() async {

    if (namaController.text.isEmpty ||
        alamatController.text.isEmpty ||
        teleponController.text.isEmpty) {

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
          await ApiService.editSupplier(

        idSupplier:
            widget.supplier!
                .idSupplier
                .toString(),

        namaSupplier:
            namaController.text,

        alamat:
            alamatController.text,

        telepon:
            teleponController.text,
      );

    } else {

      success =
          await ApiService.tambahSupplier(

        namaSupplier:
            namaController.text,

        alamat:
            alamatController.text,

        telepon:
            teleponController.text,
      );
    }

    setState(() {
      loading = false;
    });

    if (success) {

      widget.onSuccess();

      if (mounted) {
        Navigator.pop(context);
      }
    }
  }

  @override
  Widget build(BuildContext context) {

    return AlertDialog(

      title: Text(
        widget.isEdit
            ? "Edit Supplier"
            : "Tambah Supplier",
      ),

      content: SizedBox(
        width: 400,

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
                    "Nama Supplier",
              ),
            ),

            const SizedBox(
              height: 15,
            ),

            TextField(
              controller:
                  alamatController,

              decoration:
                  const InputDecoration(
                labelText:
                    "Alamat",
              ),
            ),

            const SizedBox(
              height: 15,
            ),

            TextField(
              controller:
                  teleponController,

              decoration:
                  const InputDecoration(
                labelText:
                    "Telepon",
              ),
            ),
          ],
        ),
      ),

      actions: [

        TextButton(
          onPressed: () {
            Navigator.pop(
                context);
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