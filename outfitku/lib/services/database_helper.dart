import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper._init();

  static Database? _database;

  DatabaseHelper._init();

  Future<Database> get database async {
    if (_database != null) return _database!;

    _database = await _initDB('outfitku.db');
    return _database!;
  }

  Future<Database> _initDB(String fileName) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, fileName);

    return await openDatabase(
      path,
      version: 2,
      onCreate: _createDB,
      onUpgrade: (db, oldVersion, newVersion) async {
        if (oldVersion < 2) {
          await db.execute(
            'ALTER TABLE pakaian ADD COLUMN foto TEXT',
          );
        }
      },
    );
  }

  Future<void> _createDB(Database db, int version) async {
    await db.execute('''
      CREATE TABLE pakaian (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        nama TEXT NOT NULL,
        kategori TEXT NOT NULL,
        warna TEXT NOT NULL,
        foto TEXT
      )
    ''');
  }

  Future<int> tambahPakaian(Map<String, dynamic> data) async {
    final db = await database;
    return await db.insert('pakaian', data);
  }

  Future<List<Map<String, dynamic>>> ambilSemuaPakaian() async {
    final db = await database;
    return await db.query('pakaian', orderBy: 'id DESC');
  }

  Future<int> hapusPakaian(int id) async {
    final db = await database;
    return await db.delete(
      'pakaian',
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  Future<int> ubahPakaian(
    int id,
    Map<String, dynamic> data,
  ) async {
    final db = await database;
    return await db.update(
      'pakaian',
      data,
      where: 'id = ?',
      whereArgs: [id],
    );
  }
}