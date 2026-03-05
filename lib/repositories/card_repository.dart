import '../database/database_helper.dart';
import '../models/card.dart';
import 'package:sqflite/sqflite.dart';

class CardRepository {
  final dbHelper = DatabaseHelper.instance;

  Future<int> insertCard(CardModel card) async {
    final db = await dbHelper.database;
    return await db.insert('cards', card.toMap());
  }

  Future<List<CardModel>> getCardsByFolder(int folderId) async {
    final db = await dbHelper.database;
    final maps =
        await db.query('cards', where: 'folder_id = ?', whereArgs: [folderId]);
    return maps.map((e) => CardModel.fromMap(e)).toList();
  }

  Future<int> updateCard(CardModel card) async {
    final db = await dbHelper.database;
    return await db
        .update('cards', card.toMap(), where: 'id = ?', whereArgs: [card.id]);
  }

  Future<int> deleteCard(int id) async {
    final db = await dbHelper.database;
    return await db.delete('cards', where: 'id = ?', whereArgs: [id]);
  }
}
