import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import 'package:flutter_application_2/birikenSorular/siniflar/birikenSorular.dart';

class DBHelper {
  static Database? _db;

  static Future<Database> get database async {
    if (_db != null) return _db!;
    _db = await initDB();
    return _db!;
  }

  static Future<Database> initDB() async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, 'sorular.db');

    return await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE sorular (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            dersAdi TEXT,
            imagePath TEXT,
            baslik TEXT,
            tarih TEXT
          )
        ''');
      },
    );
  }

  static Future<void> insertSoru(SoruModel soru) async {
    final db = await database;
    await db.insert(
      'sorular',
      soru.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace, //
    );
  }

  static Future<List<SoruModel>> getSorularByDers(String dersAdi) async {
    final db = await database;
    final List<Map<String, dynamic>> maps = await db.query(
      'sorular',
      where: 'dersAdi = ?',
      whereArgs: [dersAdi],
    );
    return List.generate(maps.length, (i) => SoruModel.fromMap(maps[i]));
  }
}
