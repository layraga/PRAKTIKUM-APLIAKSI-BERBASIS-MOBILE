import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/pengaduan.dart';

class DBHelper {
  static Database? _database;

  // Get database instance (singleton pattern)
  static Future<Database> get database async {
    if (_database != null) return _database!;
    
    _database = await _initDB();
    return _database!;
  }

  // Initialize database
  static Future<Database> _initDB() async {
    final databasePath = await getDatabasesPath();
    final path = join(databasePath, 'pengaduan.db');

    return await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE pengaduan (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            judul TEXT NOT NULL,
            isi TEXT NOT NULL,
            tanggal TEXT NOT NULL
          )
        ''');
        print('Database and table created successfully');
      },
    );
  }

  // Insert new complaint
  static Future<int> insertPengaduan(Pengaduan pengaduan) async {
    final db = await database;
    return await db.insert(
      'pengaduan',
      pengaduan.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  // Get all complaints
  static Future<List<Pengaduan>> getPengaduan() async {
    final db = await database;
    final List<Map<String, dynamic>> maps = await db.query('pengaduan');
    
    return List.generate(maps.length, (i) {
      return Pengaduan.fromMap(maps[i]);
    });
  }

  // Get complaint by ID
  static Future<Pengaduan?> getPengaduanById(int id) async {
    final db = await database;
    final List<Map<String, dynamic>> maps = await db.query(
      'pengaduan',
      where: 'id = ?',
      whereArgs: [id],
    );
    
    if (maps.isNotEmpty) {
      return Pengaduan.fromMap(maps.first);
    }
    return null;
  }

  // Delete complaint by ID
  static Future<void> deletePengaduan(int id) async {
    final db = await database;
    await db.delete(
      'pengaduan',
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  // Close database
  static Future<void> close() async {
    final db = await database;
    await db.close();
  }
}