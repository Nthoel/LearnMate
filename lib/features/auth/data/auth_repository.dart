import 'package:flutter/foundation.dart';
import '../../../core/database/app_database.dart';
import '../domain/models/user_model.dart';

class AuthRepository {
  const AuthRepository();

  Future<bool> registerUser({
    required String fullName,
    required String email,
    required String password,
  }) async {
    final db = await AppDatabase.instance.database;

    final existing = await db.query(
      'users',
      where: 'email = ?',
      whereArgs: [email.trim().toLowerCase()],
      limit: 1,
    );
    if (existing.isNotEmpty) return false;

    await db.insert('users', {
      'full_name': fullName.trim(),
      'email': email.trim().toLowerCase(),
      'password': password,
    });
    return true;
  }

  Future<UserModel?> login({
    required String email,
    required String password,
  }) async {
    final db = await AppDatabase.instance.database;

    final result = await db.query(
      'users',
      where: 'email = ? AND password = ?',
      whereArgs: [email.trim().toLowerCase(), password],
      limit: 1,
    );

    if (result.isEmpty) return null;
    return UserModel.fromMap(result.first);
  }

  Future<void> seedMockUserIfNeeded() async {
    final db = await AppDatabase.instance.database;
    const mockEmail = 'mock@learnmate.dev';

    final existing = await db.query(
      'users',
      where: 'email = ?',
      whereArgs: [mockEmail],
      limit: 1,
    );

    if (existing.isEmpty) {
      await db.insert('users', {
        'full_name': 'Mock User',
        'email': mockEmail,
        'password': '123456',
      });
      debugPrint('[DEBUG][SQLite] Mock user inserted: $mockEmail');
    } else {
      debugPrint('[DEBUG][SQLite] Mock user already exists: $mockEmail');
    }
  }

  Future<List<Map<String, Object?>>> debugGetUsers() async {
    final db = await AppDatabase.instance.database;
    final rows = await db.query('users', orderBy: 'id DESC');
    debugPrint('[DEBUG][SQLite] Total users: ${rows.length}');
    for (final row in rows) {
      debugPrint('[DEBUG][SQLite] User row: $row');
    }
    return rows;
  }
}
