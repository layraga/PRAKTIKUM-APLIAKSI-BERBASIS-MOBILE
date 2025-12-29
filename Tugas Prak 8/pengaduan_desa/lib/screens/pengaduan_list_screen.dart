import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/pengaduan_provider.dart';
import '../widgets/pengaduan_card.dart';
import 'tambah_pengaduan_screen.dart';

class PengaduanListScreen extends StatelessWidget {
  const PengaduanListScreen({super.key});

  void _showPengaduanDetail(BuildContext context, Pengaduan pengaduan) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(pengaduan.judul),
        content: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(pengaduan.isi),
              const SizedBox(height: 16),
              Text(
                'Status: ${pengaduan.status}',
                style: TextStyle(
                  color: pengaduan.statusColor,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              Text('Tanggal: ${pengaduan.formattedDate}'),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Tutup'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<PengaduanProvider>();
    final daftarPengaduan = provider.daftarPengaduan;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Daftar Pengaduan Desa'),
      ),
      body: daftarPengaduan.isEmpty
          ? const Center(
              child: Text('Belum ada pengaduan'),
            )
          : ListView.builder(
              itemCount: daftarPengaduan.length,
              itemBuilder: (context, index) {
                final pengaduan = daftarPengaduan[index];
                return PengaduanCard(
                  pengaduan: pengaduan,
                  onDelete: () => provider.hapusPengaduan(pengaduan.id),
                  onTap: () => _showPengaduanDetail(context, pengaduan),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const TambahPengaduanScreen(),
            ),
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}