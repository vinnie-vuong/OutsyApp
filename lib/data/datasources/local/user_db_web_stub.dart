/// Web stub for UserDatabase to allow building on web without sqflite.
class UserDatabase {
  final Map<String, Map<String, dynamic>> _users = {};

  Future<void> init() async {
    // No-op for web stub
  }

  Future<int> insertUser({required String name, required String email, required String password}) async {
    if (_users.containsKey(email)) {
      // Mimic a uniqueness violation similar to sqflite's abort behavior
      throw StateError('UNIQUE constraint failed: users.email');
    }
    _users[email] = {
      'id': _users.length + 1,
      'name': name,
      'email': email,
      'password': password,
      'created_at': DateTime.now().toIso8601String(),
    };
    return 1; // Affected row count
  }

  Future<Map<String, dynamic>?> getUserByEmail(String email) async {
    return _users[email];
  }

  Future<bool> validateCredentials(String email, String password) async {
    final user = _users[email];
    if (user == null) return false;
    return user['password'] == password;
  }

  Future<void> close() async {}
}