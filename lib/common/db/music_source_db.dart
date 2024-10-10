import 'package:music_barrage_app/common/db/database_helper.dart';
import 'package:music_barrage_app/common/model/music/music_source.dart';
import 'package:sqflite/sqlite_api.dart';

class MusicSourceDb {
  static final DatabaseHelper instance = DatabaseHelper.instance;

  /// 插入新数据
  static Future<int> insertMusicSource(Map<String, dynamic> row) async {
    Database db = await instance.database;
    return await db.insert(MusicSource.tableName, row);
  }

  /// 获取所有数据
  static Future<List<MusicSource>> getMusicSourceList() async {
    Database db = await instance.database;
    List<Map<String, dynamic>> maps = await db.query(MusicSource.tableName);
    if (maps.isNotEmpty) {
      return List.generate(maps.length, (i) {
        return MusicSource(
          id: maps[i]['_id'],
          sourceName: maps[i]['sourceName'],
          sourceType: maps[i]['sourceType'],
          sourcePath: maps[i]['sourcePath'],
          username: maps[i]['username'],
          password: maps[i]['password'],
        );
      });
    } else {
      return [];
    }
  }

  /// 更新数据
  static Future<int> updateMusicSource(Map<String, dynamic> row) async {
    Database db = await instance.database;
    String sourceName = row['sourceName']; // 假设 `sourceName` 是唯一标识
    return await db.update(
      MusicSource.tableName,
      row,
      where: 'sourceName = ?',
      whereArgs: [sourceName],
    );
  }

  /// 删除数据
  static Future<int> deleteMusicSource(int id) async {
    Database db = await instance.database;
    return await db.delete(
      MusicSource.tableName,
      where: '_id = ?',
      whereArgs: [id],
    );
  }

  /// 创建数据库表
  Future<void> _createDb(Database db, int version) async {
    await db.execute(MusicSource.createSql);
  }
}
