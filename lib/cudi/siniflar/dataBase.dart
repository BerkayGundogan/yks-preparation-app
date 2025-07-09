import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import 'not_dataBase.dart';

class NotDatabase {
  static final NotDatabase instance = NotDatabase._init();
  static Database? _database;

  NotDatabase._init();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('notlar.db');
    return _database!;
  }

  Future<Database> _initDB(String filePath) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, filePath);

    return await openDatabase(
      path,
      version: 1,
      onCreate: _createDB,
    );
  }

  Future _createDB(Database db, int version) async {
    await db.execute('''
      CREATE TABLE notlar (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        baslik TEXT NOT NULL,
        icerik TEXT NOT NULL,
        dersId INTEGER NOT NULL
      )
    ''');
  }

  // Ders ID'sine göre notları almak için fonksiyon
  Future<List<Not>> getNotlarByDersId(int dersId) async {
    final db = await instance.database;
    final maps = await db.query(
      'notlar',
      where: 'dersId = ?',
      whereArgs: [dersId], // Sadece bu dersin notlarını çekiyoruz
      orderBy: 'id DESC',
    );
    return maps.map((e) => Not.fromMap(e)).toList();
  }

  Future<int> insertNot(Not not) async {
    final db = await instance.database;
    return await db.insert('notlar', not.toMap());
  }

  Future close() async {
    final db = await instance.database;
    db.close();
  }
}
