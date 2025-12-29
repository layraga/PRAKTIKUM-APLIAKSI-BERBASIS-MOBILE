import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/pengaduan_provider.dart';

class TambahPengaduanScreen extends StatefulWidget {
  const TambahPengaduanScreen({super.key});

  @override
  State<TambahPengaduanScreen> createState() => _TambahPengaduanScreenState();
}

class _TambahPengaduanScreenState extends State<TambahPengaduanScreen> {
  final _formKey = GlobalKey<FormState>();
  final _judulController = TextEditingController();
  final _isiController = TextEditingController();
  String _selectedKategori = 'umum';

  final List<Map<String, dynamic>> _kategoriOptions = [
    {'value': 'umum', 'label': 'Umum', 'icon': Icons.message, 'color': Colors.blue},
    {'value': 'infrastruktur', 'label': 'Infrastruktur', 'icon': Icons.construction, 'color': Colors.orange},
    {'value': 'administrasi', 'label': 'Administrasi', 'icon': Icons.description, 'color': Colors.green},
  ];

  void _submitForm() {
    if (_formKey.currentState!.validate()) {
      // Tambah pengaduan melalui provider
      context.read<PengaduanProvider>().tambahPengaduan(
        _judulController.text,
        _isiController.text,
        _selectedKategori,
      );

      // Kembali ke halaman sebelumnya
      Navigator.pop(context);

      // Tampilkan pesan sukses
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('✅ Pengaduan berhasil ditambahkan!'),
          backgroundColor: Colors.green,
        ),
      );
    }
  }

  @override
  void dispose() {
    _judulController.dispose();
    _isiController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tambah Pengaduan'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Judul Field
              const Text(
                'Judul Pengaduan',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              TextFormField(
                controller: _judulController,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Judul tidak boleh kosong';
                  }
                  if (value.length < 5) {
                    return 'Judul minimal 5 karakter';
                  }
                  return null;
                },
                decoration: const InputDecoration(
                  hintText: 'Masukkan judul pengaduan',
                  border: OutlineInputBorder(),
                ),
              ),
              
              const SizedBox(height: 20),
              
              // Kategori Selection
              const Text(
                'Kategori',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              Wrap(
                spacing: 10,
                runSpacing: 10,
                children: _kategoriOptions.map((kategori) {
                  final isSelected = _selectedKategori == kategori['value'];
                  return ChoiceChip(
                    label: Text(kategori['label']),
                    selected: isSelected,
                    onSelected: (selected) {
                      setState(() {
                        _selectedKategori = kategori['value'];
                      });
                    },
                  );
                }).toList(),
              ),
              
              const SizedBox(height: 20),
              
              // Isi Field
              const Text(
                'Deskripsi Pengaduan',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              TextFormField(
                controller: _isiController,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Deskripsi tidak boleh kosong';
                  }
                  if (value.length < 20) {
                    return 'Deskripsi minimal 20 karakter';
                  }
                  return null;
                },
                decoration: const InputDecoration(
                  hintText: 'Jelaskan pengaduan Anda...',
                  border: OutlineInputBorder(),
                ),
                maxLines: 5,
              ),
              
              const SizedBox(height: 30),
              
              // Tombol Simpan
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: _submitForm,
                  child: const Text('Simpan Pengaduan'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}