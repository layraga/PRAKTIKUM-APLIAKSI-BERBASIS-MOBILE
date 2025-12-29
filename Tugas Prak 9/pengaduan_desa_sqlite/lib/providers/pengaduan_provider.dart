import 'package:flutter/material.dart';
import '../models/pengaduan.dart';
import '../db/db_helper.dart';

class PengaduanProvider with ChangeNotifier {
  List<Pengaduan> _daftarPengaduan = [];
  bool _isLoading = false;

  List<Pengaduan> get daftarPengaduan => _daftarPengaduan;
  bool get isLoading => _isLoading;

  // Load all complaints from database
  Future<void> loadPengaduan() async {
    _isLoading = true;
    notifyListeners();

    try {
      _daftarPengaduan = await DBHelper.getPengaduan();
      print('Loaded ${_daftarPengaduan.length} complaints');
    } catch (error) {
      print('Error loading complaints: $error');
      _daftarPengaduan = [];
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // Add new complaint
  Future<void> tambahPengaduan(String judul, String isi) async {
    if (judul.isEmpty || isi.isEmpty) {
      throw Exception('Judul dan isi tidak boleh kosong');
    }

    final pengaduan = Pengaduan(
      judul: judul,
      isi: isi,
      tanggal: DateTime.now(),
    );

    try {
      await DBHelper.insertPengaduan(pengaduan);
      await loadPengaduan(); // Reload data setelah menambah
    } catch (error) {
      print('Error adding complaint: $error');
      rethrow;
    }
  }

  // Delete complaint
  Future<void> hapusPengaduan(int id) async {
    try {
      await DBHelper.deletePengaduan(id);
      await loadPengaduan(); // Reload data setelah menghapus
    } catch (error) {
      print('Error deleting complaint: $error');
      rethrow;
    }
  }

  // Clear all data (for testing)
  Future<void> clearAllData() async {
    _daftarPengaduan.clear();
    notifyListeners();
  }
}