import 'package:flutter/foundation.dart';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import '/book/favorite.dart';

class DatabaseHandler {
  // For web, we'll use SharedPreferences; for native, we'll use SQLite

  Future<Database?> initializeDB() async {
    if (kIsWeb) {
      return null; // Web doesn't use SQLite
    }
    String path = await getDatabasesPath();
    return openDatabase(
      join(path, 'library_api.db'),
      onCreate: (database, version) async {
        await database.execute(
          '''CREATE TABLE book(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            id_livro TINYTEXT NOT NULL,
            titulo TINYTEXT,
            data_hora TINYTEXT,
            small_thumbnail TINYTEXT)''',
        );
      },
      version: 1,
    );
  }

  Future<int> insertFavorite(List<Favorite> objs) async {
    if (kIsWeb) {
      return await _insertFavoriteWeb(objs);
    }

    int result = 0;
    final Database? db = await initializeDB();
    if (db == null) return 0;

    for (var obj in objs) {
      result = await db.insert('book', obj.toMap());
    }
    return result;
  }

  Future<int> _insertFavoriteWeb(List<Favorite> objs) async {
    final prefs = await SharedPreferences.getInstance();
    List<Favorite> existing = await retrieveFavorites();

    for (var obj in objs) {
      // Check if already exists
      if (!existing.any((e) => e.idLivro == obj.idLivro)) {
        existing.add(obj);
      }
    }

    final jsonList = existing.map((e) => e.toMap()).toList();
    await prefs.setString('favorites', jsonEncode(jsonList));
    return objs.length;
  }

  Future<List<Favorite>> retrieveFavorites() async {
    if (kIsWeb) {
      return await _retrieveFavoritesWeb();
    }

    final Database? db = await initializeDB();
    if (db == null) return [];

    final List<Map<String, Object?>> queryResult = await db.query('book');
    return queryResult.map((e) => Favorite.fromMap(e)).toList();
  }

  Future<List<Favorite>> _retrieveFavoritesWeb() async {
    final prefs = await SharedPreferences.getInstance();
    final String? data = prefs.getString('favorites');

    if (data == null || data.isEmpty) {
      return [];
    }

    final List<dynamic> jsonList = jsonDecode(data);
    return jsonList
        .map((e) => Favorite.fromMap(e as Map<String, dynamic>))
        .toList();
  }

  Future<void> deleteFavorite(String idLivro) async {
    if (kIsWeb) {
      return await _deleteFavoriteWeb(idLivro);
    }

    final db = await initializeDB();
    if (db == null) return;

    await db.delete(
      'book',
      where: "id_livro = ?",
      whereArgs: [idLivro],
    );
  }

  Future<void> _deleteFavoriteWeb(String idLivro) async {
    final prefs = await SharedPreferences.getInstance();
    List<Favorite> existing = await retrieveFavorites();

    existing.removeWhere((e) => e.idLivro == idLivro);

    final jsonList = existing.map((e) => e.toMap()).toList();
    await prefs.setString('favorites', jsonEncode(jsonList));
  }
}
