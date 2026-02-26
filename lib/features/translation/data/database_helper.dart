import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../domain/translation.dart';

class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper._();
  static Database? _database;

  DatabaseHelper._();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, 'linguaoff.db');

    return await openDatabase(
      path,
      version: 1,
      onCreate: _onCreate,
    );
  }

  Future<void> _onCreate(Database db, int version) async {
    await db.execute('''
      CREATE TABLE translations(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        sourceText TEXT NOT NULL,
        translatedText TEXT NOT NULL,
        sourceLanguage TEXT NOT NULL,
        targetLanguage TEXT NOT NULL,
        timestamp INTEGER NOT NULL,
        isFavorite INTEGER DEFAULT 0
      )
    ''');
  }

  Future<int> insertTranslation(Translation translation) async {
    final db = await database;
    return await db.insert('translations', translation.toMap());
  }

  Future<List<Translation>> getTranslations() async {
    final db = await database;
    final maps = await db.query('translations', orderBy: 'timestamp DESC');
    return maps.map((map) => Translation.fromMap(map)).toList();
  }

  Future<List<Translation>> getFavorites() async {
    final db = await database;
    final maps = await db.query(
      'translations',
      where: 'isFavorite = ?',
      whereArgs: [1],
      orderBy: 'timestamp DESC',
    );
    return maps.map((map) => Translation.fromMap(map)).toList();
  }

  Future<int> deleteTranslation(int id) async {
    final db = await database;
    return await db.delete('translations', where: 'id = ?', whereArgs: [id]);
  }

  Future<int> toggleFavorite(int id, bool isFavorite) async {
    final db = await database;
    return await db.update(
      'translations',
      {'isFavorite': isFavorite ? 1 : 0},
      where: 'id = ?',
      whereArgs: [id],
    );
  }
}
