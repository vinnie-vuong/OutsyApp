import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class UserDatabase {
  static const _dbName = 'outsy.db';
  static const _dbVersion = 1;
  static const _userTable = 'users';

  Database? _db;

  Future<void> init() async {
    if (_db != null) return;
    final databasesPath = await getDatabasesPath();
    final path = join(databasesPath, _dbName);
    _db = await openDatabase(
      path,
      version: _dbVersion,
      onCreate: (Database db, int version) async {
        await db.execute('''
          CREATE TABLE $_userTable (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            name TEXT NOT NULL,
            email TEXT NOT NULL UNIQUE,
            password TEXT NOT NULL,
            created_at TEXT NOT NULL
          )
        ''');
      },
    );
  }

  Future<int> insertUser({required String name, required String email, required String password}) async {
    final db = _ensureDb();
    final now = DateTime.now().toIso8601String();
    return await db.insert(
      _userTable,
      {
        'name': name,
        'email': email,
        'password': password,
        'created_at': now,
      },
      conflictAlgorithm: ConflictAlgorithm.abort,
    );
  }

  Future<Map<String, dynamic>?> getUserByEmail(String email) async {
    final db = _ensureDb();
    final result = await db.query(
      _userTable,
      where: 'email = ?',
      whereArgs: [email],
      limit: 1,
    );
    if (result.isEmpty) return null;
    return result.first;
  }

  Future<bool> validateCredentials(String email, String password) async {
    final dbUser = await getUserByEmail(email);
    if (dbUser == null) return false;
    return dbUser['password'] == password;
  }

  Database _ensureDb() {
    final db = _db;
    if (db == null) {
      throw StateError('Database not initialized. Call init() first.');
    }
    return db;
  }

  Future<void> close() async {
    final db = _db;
    if (db != null) {
      await db.close();
      _db = null;
    }
  }
}