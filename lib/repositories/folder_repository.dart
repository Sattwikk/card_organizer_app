import '../database/database_helper.dart';
import '../models/folder.dart';
import 'package:sqflite/sqflite.dart';

class FolderRepository {
  final dbHelper = DatabaseHelper.instance;

  Future<int> insertFolder(Folder folder) async {
    final db = await dbHelper.database;
    return await db.insert('folders', folder.toMap());
  }

  Future<List<Folder>> getFolders() async {
    final db = await dbHelper.database;
    final maps = await db.query('folders');
    return maps.map((e) => Folder.fromMap(e)).toList();
  }

  Future<int> updateFolder(Folder folder) async {
    final db = await dbHelper.database;
    return await db.update('folders', folder.toMap(),
        where: 'id = ?', whereArgs: [folder.id]);
  }

  Future<int> deleteFolder(int id) async {
    final db = await dbHelper.database;
    return await db.delete('folders', where: 'id = ?', whereArgs: [id]);
  }
}
