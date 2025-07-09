import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class SQLdataBase {
  static final SQLdataBase _instance = SQLdataBase._internal();
  static Database? _veritabani;

  SQLdataBase._internal();

  factory SQLdataBase() => _instance;

  Future<Database> _veritabaniOlustur() async {
    final veritabaniYolu = await getDatabasesPath();
    final yol = join(veritabaniYolu, 'yapilacaklar.db');

    // await deleteDatabase(yol); ---> Ekleye basınca database hatası verdiği
    // için db yi silip tekrar oluşturdum 1 kez

    return await openDatabase(
      yol,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE gorevler(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            metin TEXT,
            tamamlandi INTEGER
          )
        ''');
      },
    );
  }

  Future<Database> get veritabani async {
    _veritabani ??= await _veritabaniOlustur();
    return _veritabani!;
  }

  Future<int> gorevEkle(String metin) async {
    final db = await veritabani;
    print("Veritabanına yazılıyor: $metin");
    return await db.insert('gorevler', {'metin': metin, 'tamamlandi': 0});
  }

  Future<List<Map<String, dynamic>>> gorevleriGetir() async {
    final db = await veritabani;
    return await db.query('gorevler');
  }

  Future<int> gorevSil(int id) async {
    final db = await veritabani;
    return await db.delete('gorevler', where: 'id = ?', whereArgs: [id]);
  }

  Future<int> gorevGuncelle(int id, String yeniMetin) async {
    final db = await veritabani;
    return await db.update(
      'gorevler',
      {'metin': yeniMetin},
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  Future<int> gorevDurumGuncelle(int id, bool yeniDurum) async {
    final db = await veritabani;
    return await db.update(
      'gorevler',
      {'tamamlandi': yeniDurum ? 1 : 0},
      where: 'id = ?',
      whereArgs: [id],
    );
  }
}
