import 'dart:async';

// Conditional import: use sqflite-backed DB on mobile, in-memory stub on web
import '../datasources/local/user_db_mobile.dart'
    if (dart.library.html) '../datasources/local/user_db_web_stub.dart';

class DuplicateEmailException implements Exception {
  final String email;
  DuplicateEmailException(this.email);
  @override
  String toString() => 'DuplicateEmailException: $email already exists';
}

class AuthRepository {
  final UserDatabase _db = UserDatabase();
  bool _initialized = false;

  Future<void> init() async {
    if (_initialized) return;
    await _db.init();
    _initialized = true;
  }

  Future<void> signUp({required String name, required String email, required String password}) async {
    await init();
    final existing = await _db.getUserByEmail(email);
    if (existing != null) {
      throw DuplicateEmailException(email);
    }
    await _db.insertUser(name: name, email: email, password: password);
  }

  Future<bool> signIn({required String email, required String password}) async {
    await init();
    return _db.validateCredentials(email, password);
  }

  Future<Map<String, dynamic>?> getUserByEmail(String email) async {
    await init();
    return _db.getUserByEmail(email);
  }
}