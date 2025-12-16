import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../model/diary_entry.dart';

class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper._init();
  static Database? _database;

  DatabaseHelper._init();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('mydiary.db');
    return _database!;
  }

  Future<Database> _initDB(String filePath) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, filePath);

    return await openDatabase(path, version: 1, onCreate: _createDB);
  }

  Future _createDB(Database db, int version) async {
    // SQL query to create the table
    await db.execute('''
    CREATE TABLE diary_entries (
      id INTEGER PRIMARY KEY AUTOINCREMENT,
      title TEXT NOT NULL,
      content TEXT NOT NULL,
      dateTime TEXT NOT NULL,
      imagePath TEXT
    )
    ''');
  }

  // Create (Insert)
  Future<int> create(DiaryEntry entry) async {
    final db = await instance.database;
    return await db.insert('diary_entries', entry.toMap());
  }

  // Read (Get All)
  Future<List<DiaryEntry>> readAllEntries() async {
    final db = await instance.database;
    final result = await db.query('diary_entries', orderBy: 'dateTime DESC');
    return result.map((json) => DiaryEntry.fromMap(json)).toList();
  }

  // Update
  Future<int> update(DiaryEntry entry) async {
    final db = await instance.database;
    return db.update(
      'diary_entries',
      entry.toMap(),
      where: 'id = ?',
      whereArgs: [entry.id],
    );
  }

  // Delete
  Future<int> delete(int id) async {
    final db = await instance.database;
    return await db.delete('diary_entries', where: 'id = ?', whereArgs: [id]);
  }
}
