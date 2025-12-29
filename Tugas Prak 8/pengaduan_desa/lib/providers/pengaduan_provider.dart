import 'package:flutter/material.dart';
import '../models/pengaduan.dart';

class PengaduanProvider with ChangeNotifier {
  final List<Pengaduan> _daftarPengaduan = [];
  String _searchQuery = '';
  String _filterStatus = 'semua';

  List<Pengaduan> get daftarPengaduan {
    // Filter data
    var filteredList = _daftarPengaduan.where((pengaduan) {
      // Cari berdasarkan judul atau isi
      final matchesSearch = pengaduan.judul
              .toLowerCase()
              .contains(_searchQuery.toLowerCase()) ||
          pengaduan.isi.toLowerCase().contains(_searchQuery.toLowerCase());
      
      // Filter berdasarkan status
      final matchesStatus = _filterStatus == 'semua' || 
          pengaduan.status == _filterStatus;
      
      return matchesSearch && matchesStatus;
    }).toList();

    // Urutkan dari yang terbaru
    filteredList.sort((a, b) => b.tanggal.compareTo(a.tanggal));
    
    return filteredList;
  }

  // Get all pengaduan (tanpa filter)
  List<Pengaduan> get allPengaduan => [..._daftarPengaduan];

  // Tambah pengaduan baru
  void tambahPengaduan(String judul, String isi, String kategori) {

    final newPengaduan = Pengaduan(
      id: uuid.v4(),
      judul: judul,
      isi: isi,
      kategori: kategori,
      tanggal: DateTime.now(),
    );
    
    _daftarPengaduan.add(newPengaduan);
    notifyListeners();
  }

  // Hapus pengaduan
  void hapusPengaduan(String id) {
    _daftarPengaduan.removeWhere((pengaduan) => pengaduan.id == id);
    notifyListeners();
  }

  // Update status pengaduan
  void updateStatus(String id, String newStatus) {
    final index = _daftarPengaduan.indexWhere((p) => p.id == id);
    if (index != -1) {
      final oldPengaduan = _daftarPengaduan[index];
      final updatedPengaduan = Pengaduan(
        id: oldPengaduan.id,
        judul: oldPengaduan.judul,
        isi: oldPengaduan.isi,
        kategori: oldPengaduan.kategori,
        tanggal: oldPengaduan.tanggal,
        status: newStatus,
      );
      
      _daftarPengaduan[index] = updatedPengaduan;
      notifyListeners();
    }
  }

  // Set search query
  void setSearchQuery(String query) {
    _searchQuery = query;
    notifyListeners();
  }

  // Set filter status
  void setFilterStatus(String status) {
    _filterStatus = status;
    notifyListeners();
  }

  // Get statistics
  Map<String, int> get statistics {
    return {
      'total': _daftarPengaduan.length,
      'baru': _daftarPengaduan.where((p) => p.status == 'baru').length,
      'diproses': _daftarPengaduan.where((p) => p.status == 'diproses').length,
      'selesai': _daftarPengaduan.where((p) => p.status == 'selesai').length,
    };
  }
}