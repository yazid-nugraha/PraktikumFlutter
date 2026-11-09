import 'package:flutter/material.dart';
import 'package:belajarflutter/bloc/produk_bloc.dart';
import 'package:belajarflutter/model/produk.dart';

class ProdukForm extends StatefulWidget {
  final Produk? produk;

  const ProdukForm({super.key, this.produk});

  @override
  State<ProdukForm> createState() => _ProdukFormState();
}

class _ProdukFormState extends State<ProdukForm> {
  final _formKey = GlobalKey<FormState>();
  bool _isLoading = false;
  String judul = "Tambah Produk";
  String tombolSubmit = "Simpan";

  final _kodeProdukTextboxController = TextEditingController();
  final _namaProdukTextboxController = TextEditingController();
  final _hargaProdukTextboxController = TextEditingController();

  @override
  void initState() {
    super.initState();
    isUpdate();
  }

  @override
  void didUpdateWidget(ProdukForm oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.produk != oldWidget.produk) {
      isUpdate();
    }
  }

  @override
  void dispose() {
    _kodeProdukTextboxController.dispose();
    _namaProdukTextboxController.dispose();
    _hargaProdukTextboxController.dispose();
    super.dispose();
  }

  void isUpdate() {
    if (widget.produk != null) {
      judul = "UBAH PRODUK";
      tombolSubmit = "UBAH";
      _kodeProdukTextboxController.text = widget.produk!.kodeProduk ?? '';
      _namaProdukTextboxController.text = widget.produk!.namaProduk ?? '';
      _hargaProdukTextboxController.text =
          widget.produk!.hargaProduk?.toString() ?? '';
    } else {
      judul = "Tambah Produk";
      tombolSubmit = "Simpan";
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(judul)),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                _kodeProdukTextField(),
                _namaProdukTextField(),
                _hargaProdukTextField(),
                const SizedBox(height: 20.0),
                _buttonSubmit()
              ],
            ),
          ),
        ),
      ),
    );
  }

  // Membuat Textbox Kode Produk
  Widget _kodeProdukTextField() {
    return TextFormField(
      decoration: const InputDecoration(labelText: "Kode Produk"),
      keyboardType: TextInputType.text,
      controller: _kodeProdukTextboxController,
      validator: (value) {
        if (value == null || value.trim().isEmpty) {
          return "Kode Produk harus diisi";
        }
        return null;
      },
    );
  }

  // Membuat Textbox Nama Produk
  Widget _namaProdukTextField() {
    return TextFormField(
      decoration: const InputDecoration(labelText: "Nama Produk"),
      keyboardType: TextInputType.text,
      controller: _namaProdukTextboxController,
      validator: (value) {
        if (value == null || value.trim().isEmpty) {
          return "Nama Produk harus diisi";
        }
        return null;
      },
    );
  }

  // Membuat Textbox Harga Produk
  Widget _hargaProdukTextField() {
    return TextFormField(
      decoration: const InputDecoration(labelText: "Harga"),
      keyboardType: TextInputType.number,
      controller: _hargaProdukTextboxController,
      validator: (value) {
        if (value == null || value.trim().isEmpty) {
          return "Harga harus diisi";
        }
        if (int.tryParse(value.trim()) == null) {
          return "Harga harus berupa angka valid";
        }
        return null;
      },
    );
  }

  // Membuat Tombol Simpan/Ubah
  Widget _buttonSubmit() {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.grey.shade300,
        foregroundColor: Colors.black87,
        elevation: 1,
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
      ),
      onPressed: _isLoading
          ? null
          : () {
              var validate = _formKey.currentState!.validate();
              if (validate) {
                if (widget.produk != null) {
                  _ubah();
                } else {
                  _simpan();
                }
              }
            },
      child: _isLoading
          ? const SizedBox(
              width: 18,
              height: 18,
              child: CircularProgressIndicator(strokeWidth: 2),
            )
          : Text(
              tombolSubmit,
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
    );
  }

  void _simpan() {
    setState(() {
      _isLoading = true;
    });

    Produk createProduk = Produk(
      kodeProduk: _kodeProdukTextboxController.text.trim(),
      namaProduk: _namaProdukTextboxController.text.trim(),
      hargaProduk: int.parse(_hargaProdukTextboxController.text.trim()),
    );

    ProdukBloc.addProduk(produk: createProduk).then((value) {
      if (!mounted) return;
      setState(() {
        _isLoading = false;
      });
      if (value) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Produk berhasil ditambahkan')),
        );
        Navigator.of(context).pop(true);
      } else {
        _showErrorDialog("Gagal menyimpan data produk.");
      }
    }).catchError((error) {
      if (!mounted) return;
      setState(() {
        _isLoading = false;
      });
      _showErrorDialog(error.toString().replaceFirst("Exception: ", ""));
    });
  }

  void _ubah() {
    setState(() {
      _isLoading = true;
    });

    Produk updateProduk = Produk(
      id: widget.produk!.id,
      kodeProduk: _kodeProdukTextboxController.text.trim(),
      namaProduk: _namaProdukTextboxController.text.trim(),
      hargaProduk: int.parse(_hargaProdukTextboxController.text.trim()),
    );

    ProdukBloc.updateProduk(produk: updateProduk).then((value) {
      if (!mounted) return;
      setState(() {
        _isLoading = false;
      });
      if (value) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Produk berhasil diperbarui')),
        );
        Navigator.of(context).pop(true);
      } else {
        _showErrorDialog("Gagal memperbarui data produk.");
      }
    }).catchError((error) {
      if (!mounted) return;
      setState(() {
        _isLoading = false;
      });
      _showErrorDialog(error.toString().replaceFirst("Exception: ", ""));
    });
  }

  void _showErrorDialog(String pesan) {
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text("Gagal"),
        content: Text(pesan),
        actions: [
          OutlinedButton(
            child: const Text("OK"),
            onPressed: () => Navigator.of(dialogContext).pop(),
          ),
        ],
      ),
    );
  }
}
