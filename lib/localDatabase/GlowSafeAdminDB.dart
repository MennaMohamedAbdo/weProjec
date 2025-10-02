import 'package:flutter/material.dart';
import 'package:sqflite/sqflite.dart';

// =====================
// باليت الألوان
// =====================
class AppColors {
  static const Color background = Color(0xFFFDEEEB);
  static const Color card = Color(0xFFF9E4DC);
  static const Color primary = Color(0xFFD29CA3);
  static const Color secondary = Color(0xFF6D4C41);
  static const Color textDark = Color(0xFF3E2723);
  static const Color textLight = Color(0xFF8D6E63);
  static const Color white = Color(0xFFFFFFFF);
  static const Color greyLight = Color(0xFFF5F5F5);
}

// =====================
// كلاس قاعدة البيانات
// =====================
class GlowSafeAdminDB {
  static Database? _database;

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB();
    return _database!;
  }

  Future<Database> _initDB() async {
    String databasesPath = await getDatabasesPath();
    String path = '$databasesPath/glowsafe_admin.db';
    return await openDatabase(path, version: 17, onCreate: _createDB, onUpgrade: _upgradeDB);
  }

  Future<void> _createDB(Database db, int version) async {
    await db.execute('''
      CREATE TABLE users (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT NOT NULL,
        email TEXT NOT NULL UNIQUE,
        password TEXT NOT NULL,
        role TEXT NOT NULL DEFAULT 'user'
      )
    ''');

    // إضافة admin افتراضي (يتم تعديله من قبل المطور)
    await db.insert('users', {
      'name': 'المسؤول',
      'email': 'admin@glowsafe.com',
      'password': 'admin123',
      'role': 'admin',
    });

    await db.execute('''
      CREATE TABLE products (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT NOT NULL,
        WhyToUse TEXT NOT NULL,
        HowToUse TEXT NOT NULL,
        Warnings TEXT NOT NULL,
        ingredients TEXT NOT NULL,
        category TEXT NOT NULL,
        user_id INTEGER NOT NULL,
        FOREIGN KEY (user_id) REFERENCES users (id) ON DELETE CASCADE
      )
    ''');

    await db.execute('''
      CREATE TABLE comments (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        text TEXT NOT NULL,
        user_id INTEGER NOT NULL,
        FOREIGN KEY (user_id) REFERENCES users (id) ON DELETE CASCADE
      )
    ''');

    await db.execute('''
      CREATE TABLE wishlist (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT NOT NULL,
        img TEXT NOT NULL
      )
    ''');

    print("TABLE CREATED SUCCESSFULLY");
  }

  Future<void> _upgradeDB(Database db, int oldVersion, int newVersion) async {
    if (oldVersion < 17) {
      await db.execute('ALTER TABLE users ADD COLUMN role TEXT DEFAULT "user"');
    }
  }

  Future<void> createTable() async {
    await database;
  }

  // دالة إضافة مستخدم عادي (للتسجيل)
  Future<String> insertUser({
    required String name,
    required String email,
    required String password,
  }) async {
    try {
      final db = await database;
      await db.insert('users', {
        'name': name,
        'email': email,
        'password': password,
        'role': 'user',
      }, conflictAlgorithm: ConflictAlgorithm.replace);
      return "تم إنشاء الحساب بنجاح";
    } catch (e) {
      if (e.toString().contains('UNIQUE constraint failed')) {
        return "البريد الإلكتروني مستخدم بالفعل";
      }
      return "خطأ في إنشاء الحساب: $e";
    }
  }

  Future<String> insertProduct({
    required String name,
    required String WhyToUse,
    required String HowToUse,
    required String Warnings,
    required String ingredients,
    required String category,
    required int UserId,
  }) async {
    try {
      final db = await database;
      await db.insert('products', {
        'name': name,
        'WhyToUse': WhyToUse,
        'HowToUse': HowToUse,
        'Warnings': Warnings,
        'ingredients': ingredients,
        'category': category,
        'user_id': UserId,
      });
      return "تم إضافة المنتج بنجاح";
    } catch (e) {
      return "خطأ في إضافة المنتج: $e";
    }
  }

  Future<String> insertComment({
    required String comment,
    required int UserId,
  }) async {
    try {
      final db = await database;
      await db.insert('comments', {
        'text': comment,
        'user_id': UserId,
      });
      return "تم إضافة التعليق بنجاح";
    } catch (e) {
      return "خطأ في إضافة التعليق: $e";
    }
  }

  Future<String> insertWishlist({
    required String name,
    required String Img,
  }) async {
    try {
      final db = await database;
      await db.insert('wishlist', {
        'name': name,
        'img': Img,
      });
      return "تم إضافة المنتج للمفضلة بنجاح";
    } catch (e) {
      return "خطأ في الإضافة: $e";
    }
  }

  Future<List<Map<String, dynamic>>> showComment({required int id}) async {
    try {
      final db = await database;
      return await db.query('comments',
          where: 'user_id=?',
          orderBy: 'id DESC',
          whereArgs: [id]
      );
    } catch (e) {
      return [];
    }
  }

  Future<List<Map<String, dynamic>>> showWishlist() async {
    try {
      final db = await database;
      return await db.query('wishlist', orderBy: 'id DESC');
    } catch (e) {
      return [];
    }
  }
  // دالة إضافة مسؤول (للـ Admin فقط)
  Future<String> insertAdmin({
    required String name,
    required String email,
    required String password,
  }) async {
    try {
      final db = await database;
      await db.insert('users', {
        'name': name,
        'email': email,
        'password': password,
        'role': 'admin',
      }, conflictAlgorithm: ConflictAlgorithm.replace);
      return "تم إنشاء حساب المسؤول بنجاح";
    } catch (e) {
      if (e.toString().contains('UNIQUE constraint failed')) {
        return "البريد الإلكتروني مستخدم بالفعل";
      }
      return "خطأ في إنشاء حساب المسؤول: $e";
    }
  }

  Future<String> deleteWishlist(String name) async {
    try {
      final db = await database;
      int count = await db.delete('wishlist', where: 'name = ?', whereArgs: [name]);
      return (count > 0) ? "تم الحذف بنجاح" : "لم يتم العثور على المنتج";
    } catch (e) {
      return "خطأ في الحذف: $e";
    }
  }

  Future<List<Map<String, dynamic>>> showProducts({required int id}) async {
    try {
      final db = await database;
      return await db.query('products',
          where: 'user_id=?',
          orderBy: 'id DESC',
          whereArgs: [id]
      );
    } catch (e) {
      return [];
    }
  }

  // دالة جديدة: جلب جميع المنتجات (لعرضها للمستخدمين)
  Future<List<Map<String, dynamic>>> getAllProducts() async {
    try {
      final db = await database;
      return await db.query('products', orderBy: 'id DESC');
    } catch (e) {
      return [];
    }
  }


  Future<String> deleteProduct(int productId) async {
    try {
      final db = await database;
      int count = await db.delete('products', where: 'id = ?', whereArgs: [productId]);
      return (count > 0) ? "تم حذف المنتج بنجاح" : "لم يتم العثور على المنتج";
    } catch (e) {
      print("Delete product error: $e");
      return "خطأ في حذف المنتج: $e";
    }
  }

  Future<List<Map<String, dynamic>>> showFilterdProducts({required String category}) async {
    try {
      final db = await database;
      return await db.query('products',
          where: 'category=?',
          orderBy: 'id DESC',
          whereArgs: [category]
      );
    } catch (e) {
      return [];
    }
  }

  // دالة التحقق من المستخدم وإرجاع بياناته
  Future<Map<String, dynamic>?> validateUser({required String email, required String password}) async {
    try {
      final db = await database;
      print('Searching for user with email: $email and password: $password');

      List<Map> result = await db.query(
        'users',
        where: 'email=? AND password=?',
        whereArgs: [email, password],
      );

      print('Found ${result.length} users');
      if (result.isNotEmpty) {
        print('User data: ${result.first}');
      }

      return result.isNotEmpty ? Map<String, dynamic>.from(result.first) : null;
    } catch (e) {
      print("Validate user error: $e");
      return null;
    }
  }

  Future<void> closeDB() async {
    final db = _database;
    if (db != null) {
      await db.close();
      _database = null;
    }
  }
}