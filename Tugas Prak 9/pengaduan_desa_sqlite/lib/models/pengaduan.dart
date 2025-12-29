class Pengaduan {
  final int? id;
  final String judul;
  final String isi;
  final DateTime tanggal;

  Pengaduan({
    this.id,
    required this.judul,
    required this.isi,
    required this.tanggal,
  });

  // Convert Pengaduan object to Map for database
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'judul': judul,
      'isi': isi,
      'tanggal': tanggal.toIso8601String(),
    };
  }

  // Convert Map from database to Pengaduan object
  factory Pengaduan.fromMap(Map<String, dynamic> map) {
    return Pengaduan(
      id: map['id'],
      judul: map['judul'],
      isi: map['isi'],
      tanggal: DateTime.parse(map['tanggal']),
    );
  }
}