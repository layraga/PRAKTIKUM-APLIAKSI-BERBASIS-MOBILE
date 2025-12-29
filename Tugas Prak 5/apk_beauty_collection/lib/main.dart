// Impor material.dart untuk menggunakan komponen UI Flutter
import 'package:flutter/material.dart';
import 'package:flutter/services.dart'; // Untuk TextInputFormatter

// Fungsi main, titik masuk utama aplikasi Flutter
void main() {
  runApp(const MyApp());
}

// Model data untuk merepresentasikan barang
class Barang {
  final String kode;
  final String nama;
  final String kategori;
  final double harga;
  final int stok;

  Barang({
    required this.kode,
    required this.nama,
    required this.kategori,
    required this.harga,
    required this.stok,
  });
}

// Widget utama aplikasi
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      // Judul aplikasi
      title: 'Input Data Barang',
      // Tema aplikasi
      theme: ThemeData(
        primarySwatch: Colors.teal,
        useMaterial3: true,
        brightness: Brightness.light,
        scaffoldBackgroundColor: Colors.grey[100],
        appBarTheme: AppBarTheme(
          backgroundColor: Colors.teal[600],
          foregroundColor: Colors.white,
          elevation: 4,
        ),
        inputDecorationTheme: InputDecorationTheme(
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12.0),
          ),
          filled: true,
          fillColor: Colors.white,
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.teal[500],
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(vertical: 16.0),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12.0),
            ),
            textStyle:
                const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
        ),
      ),
      // Halaman utama aplikasi
      home: const HalamanInputBarang(),
      debugShowCheckedModeBanner: false, // Menghilangkan banner debug
    );
  }
}

// Halaman utama yang berisi form input dan daftar barang
class HalamanInputBarang extends StatefulWidget {
  const HalamanInputBarang({super.key});

  @override
  State<HalamanInputBarang> createState() => _HalamanInputBarangState();
}

class _HalamanInputBarangState extends State<HalamanInputBarang> {
  // GlobalKey untuk validasi form
  final _formKey = GlobalKey<FormState>();

  // Controller untuk mengambil data dari TextField
  final _kodeController = TextEditingController();
  final _namaController = TextEditingController();
  final _hargaController = TextEditingController();
  final _stokController = TextEditingController();

  // Controller untuk scroll
  final _scrollController = ScrollController();

  // Variabel untuk menyimpan kategori yang dipilih
  String? _kategoriTerpilih;
  final List<String> _daftarKategori = [
    'Alat Make Up',
    'Skincare',
    'Body Care',
    'Hair Care'
  ];

  // Daftar untuk menyimpan barang yang telah diinput
  final List<Barang> _daftarBarang = [];

  // Variabel untuk melacak index data yang sedang di-edit
  // null berarti mode "Tambah Baru"
  int? _indexEdit;

  // Fungsi untuk membersihkan form
  void _bersihkanForm() {
    _formKey.currentState?.reset();
    _kodeController.clear();
    _namaController.clear();
    _hargaController.clear();
    _stokController.clear();
    setState(() {
      _kategoriTerpilih = null;
      _indexEdit = null; // Reset mode edit
    });
  }

  // Fungsi untuk submit data (tambah atau update)
  void _submitData() {
    // Validasi form
    if (_formKey.currentState!.validate()) {
      // Buat objek Barang baru
      final barangBaru = Barang(
        kode: _kodeController.text,
        nama: _namaController.text,
        kategori: _kategoriTerpilih!,
        harga: double.tryParse(_hargaController.text) ?? 0.0,
        stok: int.tryParse(_stokController.text) ?? 0,
      );

      // Tambahkan barang baru ke daftar dan perbarui UI
      setState(() {
        if (_indexEdit != null) {
          // --- Mode Update ---
          _daftarBarang[_indexEdit!] = barangBaru;
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('${barangBaru.nama} berhasil di-update!'),
              backgroundColor: Colors.blue[600],
              duration: const Duration(seconds: 2),
            ),
          );
        } else {
          // --- Mode Tambah Baru ---
          _daftarBarang.add(barangBaru);
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('${barangBaru.nama} berhasil ditambahkan!'),
              backgroundColor: Colors.green[600],
              duration: const Duration(seconds: 2),
            ),
          );
        }
      });

      // Bersihkan form (sekaligus reset _indexEdit)
      _bersihkanForm();
    }
  }

  // Fungsi untuk memulai mode edit
  void _mulaiEditBarang(int index) {
    final barang = _daftarBarang[index];

    // Isi controller dengan data yang ada
    _kodeController.text = barang.kode;
    _namaController.text = barang.nama;
    _hargaController.text = barang.harga.toStringAsFixed(0);
    _stokController.text = barang.stok.toString();

    setState(() {
      // Set kategori yang dipilih
      _kategoriTerpilih = barang.kategori;
      // Set index yang sedang di-edit
      _indexEdit = index;
    });

    // Scroll ke atas form
    _scrollController.animateTo(
      0.0,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeOut,
    );
  }

  // Fungsi untuk menghapus barang (dengan konfirmasi)
  void _hapusBarang(int index) {
    final barang = _daftarBarang[index];
    // Tampilkan dialog konfirmasi
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Konfirmasi Hapus'),
        content: Text('Anda yakin ingin menghapus "${barang.nama}"?'),
        actions: [
          TextButton(
            child: const Text('Batal'),
            onPressed: () {
              Navigator.of(ctx).pop(); // Tutup dialog
            },
          ),
          TextButton(
            child: const Text('Hapus', style: TextStyle(color: Colors.red)),
            onPressed: () {
              // Hapus data dari daftar
              setState(() {
                _daftarBarang.removeAt(index);
              });
              Navigator.of(ctx).pop(); // Tutup dialog

              // Tampilkan notifikasi
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('${barang.nama} berhasil dihapus.'),
                  backgroundColor: Colors.red[600],
                  duration: const Duration(seconds: 2),
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    // Bersihkan controller saat widget di-dispose
    _kodeController.dispose();
    _namaController.dispose();
    _hargaController.dispose();
    _stokController.dispose();
    _scrollController.dispose(); // Jangan lupa dispose scroll controller
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Input Data Barang'),
      ),
      body: SingleChildScrollView(
        controller: _scrollController, // Set controller di sini
        // Tambahkan SingleChildScrollView agar bisa di-scroll
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // --- Form Input ---
              _buildFormInput(),
              const SizedBox(height: 24),
              // --- Tombol Submit / Update ---
              ElevatedButton(
                onPressed: _submitData,
                child: Text(_indexEdit == null ? 'Simpan Data' : 'Update Data'),
                style: ElevatedButton.styleFrom(
                  backgroundColor:
                      _indexEdit == null ? Colors.teal[500] : Colors.blue[500],
                ),
              ),
              // --- Tombol Batal Edit (hanya tampil saat mode edit) ---
              if (_indexEdit != null)
                Padding(
                  padding: const EdgeInsets.only(top: 8.0),
                  child: TextButton(
                    onPressed: _bersihkanForm, // Cukup panggil _bersihkanForm
                    child: const Text('Batal Edit'),
                  ),
                ),
              const SizedBox(height: 24),
              // --- Daftar Barang ---
              const Text(
                'Daftar Barang Tersimpan',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const Divider(height: 16, thickness: 1),
              _buildDaftarBarang(),
            ],
          ),
        ),
      ),
    );
  }

  // Widget untuk membangun form input
  Widget _buildFormInput() {
    return Form(
      key: _formKey,
      child: Container(
        padding: const EdgeInsets.all(16.0),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12.0),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Formulir Input Barang',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 16),
            // Input Kode Barang
            TextFormField(
              controller: _kodeController,
              decoration: const InputDecoration(
                labelText: 'Kode Barang',
                hintText: 'Contoh: SKN001',
                prefixIcon: Icon(Icons.qr_code_2),
              ),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Kode barang tidak boleh kosong';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),
            // Input Nama Barang
            TextFormField(
              controller: _namaController,
              decoration: const InputDecoration(
                labelText: 'Nama Barang',
                hintText: 'Contoh: Serum Wajah',
                prefixIcon: Icon(Icons.shopping_bag),
              ),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Nama barang tidak boleh kosong';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),
            // Input Kategori
            DropdownButtonFormField<String>(
              value: _kategoriTerpilih,
              decoration: const InputDecoration(
                labelText: 'Kategori',
                prefixIcon: Icon(Icons.category),
              ),
              hint: const Text('Pilih Kategori'),
              items: _daftarKategori.map((String kategori) {
                return DropdownMenuItem<String>(
                  value: kategori,
                  child: Text(kategori),
                );
              }).toList(),
              onChanged: (newValue) {
                setState(() {
                  _kategoriTerpilih = newValue;
                });
              },
              validator: (value) {
                if (value == null) {
                  return 'Kategori harus dipilih';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),
            // Input Harga
            TextFormField(
              controller: _hargaController,
              decoration: const InputDecoration(
                labelText: 'Harga',
                hintText: 'Contoh: 150000',
                prefixIcon: Icon(Icons.attach_money),
              ),
              keyboardType: TextInputType.number,
              inputFormatters: [FilteringTextInputFormatter.digitsOnly],
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Harga tidak boleh kosong';
                }
                if (double.tryParse(value) == null) {
                  return 'Format harga tidak valid';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),
            // Input Stok
            TextFormField(
              controller: _stokController,
              decoration: const InputDecoration(
                labelText: 'Stok',
                hintText: 'Contoh: 50',
                prefixIcon: Icon(Icons.inventory_2),
              ),
              keyboardType: TextInputType.number,
              inputFormatters: [FilteringTextInputFormatter.digitsOnly],
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Stok tidak boleh kosong';
                }
                if (int.tryParse(value) == null) {
                  return 'Format stok tidak valid';
                }
                return null;
              },
            ),
          ],
        ),
      ),
    );
  }

  // Widget untuk membangun tampilan daftar barang
  Widget _buildDaftarBarang() {
    // Jika daftar kosong, tampilkan pesan
    if (_daftarBarang.isEmpty) {
      return const Center(
        child: Padding(
          padding: EdgeInsets.symmetric(vertical: 32.0),
          child: Text(
            'Belum ada data barang yang disimpan.',
            style: TextStyle(fontSize: 16, color: Colors.grey),
          ),
        ),
      );
    }

    // Jika ada data, tampilkan sebagai ListView
    return ListView.builder(
      // Penting: shrinkWrap dan physics untuk ListView di dalam SingleChildScrollView
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: _daftarBarang.length,
      itemBuilder: (context, index) {
        final barang = _daftarBarang[index];
        return Card(
          margin: const EdgeInsets.symmetric(vertical: 8.0),
          elevation: 2,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12.0),
          ),
          child: ListTile(
            leading: CircleAvatar(
              backgroundColor: Colors.teal[100],
              child: Text(
                barang.nama[0], // Ambil huruf pertama dari nama
                style: TextStyle(
                    fontWeight: FontWeight.bold, color: Colors.teal[800]),
              ),
            ),
            title: Text(
              barang.nama,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            subtitle: Text(
              '${barang.kode} | ${barang.kategori}\nStok: ${barang.stok}',
            ),
            trailing: Row(
              mainAxisSize:
                  MainAxisSize.min, // Penting agar Row tidak makan tempat
              children: [
                // Tampilkan harga
                Text(
                  'Rp ${barang.harga.toStringAsFixed(0)}',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.teal[700],
                    fontSize: 15,
                  ),
                ),
                // Tombol Opsi (Edit & Hapus)
                PopupMenuButton(
                  icon: const Icon(Icons.more_vert),
                  itemBuilder: (context) => [
                    const PopupMenuItem(
                      value: 'edit',
                      child: Row(
                        children: [
                          Icon(Icons.edit, size: 20),
                          SizedBox(width: 8),
                          Text('Edit'),
                        ],
                      ),
                    ),
                    const PopupMenuItem(
                      value: 'delete',
                      child: Row(
                        children: [
                          Icon(Icons.delete, size: 20, color: Colors.red),
                          SizedBox(width: 8),
                          Text('Hapus', style: TextStyle(color: Colors.red)),
                        ],
                      ),
                    ),
                  ],
                  onSelected: (value) {
                    if (value == 'edit') {
                      _mulaiEditBarang(index);
                    } else if (value == 'delete') {
                      _hapusBarang(index);
                    }
                  },
                ),
              ],
            ),
            isThreeLine: true,
          ),
        );
      },
    );
  }
}
