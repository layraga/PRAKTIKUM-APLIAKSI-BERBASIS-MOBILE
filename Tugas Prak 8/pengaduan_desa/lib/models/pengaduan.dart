import 'package:flutter/material.dart';

class Pengaduan {
  final String id;
  final String judul;
  final String isi;
  final DateTime tanggal;
  final String status;
  final String kategori;

  Pengaduan({
    required this.id,
    required this.judul,
    required this.isi,
    required this.tanggal,
    this.status = 'baru',
    this.kategori = 'umum',
  });

  Color get statusColor {
    switch (status) {
      case 'baru':
        return Colors.blue;
      case 'diproses':
        return Colors.orange;
      case 'selesai':
        return Colors.green;
      default:
        return Colors.grey;
    }
  }

  IconData get kategoriIcon {
    switch (kategori) {
      case 'infrastruktur':
        return Icons.construction;
      case 'administrasi':
        return Icons.description;
      default:
        return Icons.message;
    }
  }

  String get formattedDate {
    return '${tanggal.day}/${tanggal.month}/${tanggal.year}';
  }

  String get formattedTime {
    return '${tanggal.hour}:${tanggal.minute.toString().padLeft(2, '0')}';
  }
}