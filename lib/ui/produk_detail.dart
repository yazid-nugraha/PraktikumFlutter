import 'package:flutter/material.dart';
import 'package:belajarflutter/bloc/produk_bloc.dart';
import 'package:belajarflutter/model/produk.dart';
import 'package:belajarflutter/ui/produk_form.dart';

class ProdukDetail extends StatefulWidget {
  final Produk? produk;

  const ProdukDetail({super.key, this.produk});

  @override
  State<ProdukDetail> createState() => _ProdukDetailState();
}

class _ProdukDetailState extends State<ProdukDetail> {
  late Produk? _currentProduk;

  @override
  void initState() {
    super.initState();
    _currentProduk = widget.produk;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Detail Produk'),
      ),
      body: Center(
        child: Column(
          children: [
            const SizedBox(height: 12.0),
            Text(
              "Kode : ${_currentProduk?.kodeProduk ?? ''}",
              style: const TextStyle(fontSize: 20.0),
            ),
            const SizedBox(height: 4.0),
            Text(
              "Nama : ${_currentProduk?.namaProduk ?? ''}",
              style: const TextStyle(fontSize: 18.0),
            ),
            const SizedBox(height: 4.0),
            Text(
              "Harga : Rp. ${_currentProduk?.hargaProduk?.toString() ?? ''}",
              style: const TextStyle(fontSize: 18.0),
            ),
            const SizedBox(height: 12.0),
            _tombolHapusEdit()
          ],
        ),
      ),
    );
  }

  Widget _tombolHapusEdit() {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        // Tombol Edit - background hijau sesuai Screenshot 3
        ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.green,
            foregroundColor: Colors.white,
            elevation: 0,
            shape: const RoundedRectangleBorder(
              borderRadius: BorderRadius.zero,
            ),
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
          ),
          onPressed: () async {
            final result = await Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => ProdukForm(
                  produk: _currentProduk,
                ),
              ),
            );
            if (!mounted) return;
            if (result == true) {
              Navigator.pop(context, true);
            }
          },
          child: const Text("EDIT"),
        ),
        const SizedBox(width: 4),
        // Tombol Hapus - background merah sesuai Screenshot 3
        ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.red,
            foregroundColor: Colors.white,
            elevation: 0,
            shape: const RoundedRectangleBorder(
              borderRadius: BorderRadius.zero,
            ),
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          ),
          onPressed: () => confirmHapus(),
          child: const Text("DELETE"),
        ),
      ],
    );
  }

  void confirmHapus() {
    AlertDialog alertDialog = AlertDialog(
      content: const Text("Yakin ingin menghapus data ini?"),
      actions: [
        // tombol hapus
        OutlinedButton(
          child: const Text("Ya"),
          onPressed: () {
            Navigator.pop(context); // Tutup dialog
            _delete();
          },
        ),
        // tombol batal
        OutlinedButton(
          child: const Text("Batal"),
          onPressed: () => Navigator.pop(context),
        )
      ],
    );

    showDialog(builder: (dialogContext) => alertDialog, context: context);
  }

  void _delete() {
    if (_currentProduk?.id == null) return;

    ProdukBloc.deleteProduk(id: _currentProduk!.id!).then((value) {
      if (!mounted) return;
      if (value) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Produk berhasil dihapus')),
        );
        Navigator.pop(context, true);
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Gagal menghapus produk')),
        );
      }
    }).catchError((error) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Kesalahan: ${error.toString().replaceFirst("Exception: ", "")}',
          ),
        ),
      );
    });
  }
}
