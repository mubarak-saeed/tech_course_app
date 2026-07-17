import 'package:path/path.dart' ;
import 'package:sqflite/sqflite.dart';

class SQLHelper {
  SQLHelper._privateConstructor();
  static final SQLHelper instance = SQLHelper._privateConstructor();

  static Database? _database;

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('tech_app.db');
    return _database!;
  }

  Future<Database> _initDB(String filePath) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, filePath);

    return await openDatabase(path, version: 1, onCreate: _onCreate);
  }

  Future _onCreate(Database db, int version) async {
    await db.execute('''
			CREATE TABLE favorites (
				id INTEGER PRIMARY KEY AUTOINCREMENT,
				course_id INTEGER UNIQUE,
				course_json TEXT,
				added_at TEXT
			)
		''');
  }

  // Add a favorite. courseJson should be a JSON string representing the course.
  Future<int> addFavorite({
    required int courseId,
    required String courseJson,
  }) async {
    final db = await database;
    final data = {
      'course_id': courseId,
      'course_json': courseJson,
      'added_at': DateTime.now().toIso8601String(),
    };
    // use conflictAlgorithm to replace in case course already exists
    return await db.insert(
      'favorites',
      data,
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<int> removeFavorite(int courseId) async {
    final db = await database;
    return await db.delete(
      'favorites',
      where: 'course_id = ?',
      whereArgs: [courseId],
    );
  }

  Future<bool> isFavorite(int courseId) async {
    final db = await database;
    final res = await db.query(
      'favorites',
      where: 'course_id = ?',
      whereArgs: [courseId],
      limit: 1,
    );
    return res.isNotEmpty;
  }

  // Return list of stored favorite course JSON objects as Map
  Future<List<Map<String, dynamic>>> _getFavoritesRaw() async {
    final db = await database;
    final res = await db.query('favorites', orderBy: 'added_at DESC');
    return res;
  }

  // Return list of favorite course ids
  Future<List<int>> getFavoriteIds() async {
    final raw = await _getFavoritesRaw();
    return raw.map<int>((r) => (r['course_id'] as int)).toList();
  }

  // Return list of course JSON strings
  Future<List<String>> getFavoriteCourseJsons() async {
    final raw = await _getFavoritesRaw();
    return raw.map<String>((r) => r['course_json'] as String).toList();
  }

  Future<void> clearAllFavorites() async {
    final db = await database;
    await db.delete('favorites');
  }
}
