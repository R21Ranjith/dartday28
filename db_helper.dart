import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DBHelper {
  static Database? _db;

  Future<Database> get db async {
    if (_db != null) return _db!;
    _db = await initDB();
    return _db!;
  }

  Future<Database> initDB() async {
    final path = join(await getDatabasesPath(), "notes.db");
    return await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute(
          "CREATE TABLE notes(id INTEGER PRIMARY KEY AUTOINCREMENT, title TEXT, content TEXT)",
        );
      },
    );
  }

  Future<int> insert(String title, String content) async {
    final dbClient = await db;
    return await dbClient.insert("notes", {"title": title, "content": content});
  }

  Future<List<Map<String, dynamic>>> getNotes() async {
    final dbClient = await db;
    return await dbClient.query("notes");
  }

  Future<int> delete(int id) async {
    final dbClient = await db;
    return await dbClient.delete("notes", where: "id = ?", whereArgs: [id]);
  }

  // ✅ NEW: Update note
  Future<int> update(int id, String title, String content) async {
    final dbClient = await db;
    return await dbClient.update(
      "notes",
      {"title": title, "content": content},
      where: "id = ?",
      whereArgs: [id],
    );
  }
}
