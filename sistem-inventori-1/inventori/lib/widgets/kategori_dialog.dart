import 'package:flutter/material.dart';
import '../services/api_service.dart';
import '../models/kategori_model.dart';

class KategoriDialog extends StatefulWidget {
  final bool isEdit;
  final Kategori? kategori;
  final VoidCallback onSuccess;

  const KategoriDialog({
    super.key,
    required this.isEdit,
    this.kategori,
    required this.onSuccess,
  });

  @override
  State<KategoriDialog> createState() =>
      _KategoriDialogState();
}

class _KategoriDialogState
    extends State<KategoriDialog> {

  final namaController =
      TextEditingController();

  bool loading = false;

  @override
  void initState() {
    super.initState();

    if (widget.isEdit &&
        widget.kategori != null) {

      namaController.text =
          widget.kategori!.namaKategori;
    }
  }

  Future<void> simpan() async {

    if (namaController.text.isEmpty) {

      ScaffoldMessenger.of(context)
          .showSnackBar(
        const SnackBar(
          content:
              Text("Nama kategori wajib diisi"),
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
          await ApiService.editKategori(
        idKategori:
            widget.kategori!.idKategori
                .toString(),

        namaKategori:
            namaController.text,
      );

    } else {

      success =
          await ApiService.tambahKategori(
        namaController.text,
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
            ? "Edit Kategori"
            : "Tambah Kategori",
      ),

      content: TextField(
        controller: namaController,

        decoration:
            const InputDecoration(
          labelText:
              "Nama Kategori",
          border:
              OutlineInputBorder(),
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