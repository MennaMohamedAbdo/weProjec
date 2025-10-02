import 'package:sqflite/sqflite.dart';
import 'package:flutter/material.dart';
// =====================
// باليت الألوان (UI)
// =====================
class AppColors {
  static const Color background = Color(0xFFFDEEEB);
  static const Color primary = Color(0xFFD29CA3);
  static const Color secondary = Color(0xFF6D4C41);
  static const Color textDark = Color(0xFF3E2723);
  static const Color white = Color(0xFFFFFFFF);
}

// =====================
// كلاس قاعدة البيانات
// =====================
class GlowSafeUserDB {
  static Database? _database;

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB();
    return _database!;
  }

  Future<Database> _initDB() async {
    String databasesPath = await getDatabasesPath();
    String path = '$databasesPath/glowsafe_admin.db';

    return await openDatabase(
      path,
      version: 1,
      onCreate: _createDB,
    );
  }

  Future<void> _createDB(Database db, int version) async {
    await db.execute('''
      CREATE TABLE users (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT NOT NULL,
        email TEXT NOT NULL UNIQUE,
        password TEXT NOT NULL
      )
    ''');
    print("TABLE CREATED SUCCESSFULLY");
  }

  Future<void> createTable() async {
    await database; // Initialize DB
  }

  Future<String> insertAdmin({
    required String name,
    required String email,
    required String password,
  }) async {
    try {
      final db = await database;
      await db.insert(
        'users',
        {
          'name': name,
          'email': email,
          'password': password,
        },
        conflictAlgorithm: ConflictAlgorithm.replace,
      );
      return "تم إضافة المسؤول بنجاح";
    } catch (e) {
      if (e.toString().contains('UNIQUE constraint failed')) {
        return "البريد الإلكتروني مستخدم بالفعل";
      }
      return "خطأ في إضافة المسؤول: $e";
    }
  }

  Future<List<Map<String, dynamic>>> showAdmins() async {
    try {
      final db = await database;
      return await db.query('users', orderBy: 'id DESC');
    } catch (e) {
      print("Query error: $e");
      return [];
    }
  }

  Future<bool> validateAdmin({required email, required password}) async {
    final db = await database;
    List<Map> result = await db.query(
      'users',
      where: 'email=? AND password=?',
      whereArgs: [email, password],
    );
    return result.isNotEmpty;
  }

  Future<void> closeDB() async {
    final db = _database;
    if (db != null) {
      await db.close();
      _database = null;
    }
  }
}
