import 'package:music_barrage_app/common/db/database_helper.dart';
import 'package:music_barrage_app/common/model/music/music_source.dart';
import 'package:sqflite/sqlite_api.dart';

class MusicSourceDb {
  static final DatabaseHelper instance = DatabaseHelper.instance;

  static Future<int> insertMusicSource(Map<String, dynamic> row) async {
    Database db = await instance.database;
    return await db.insert(MusicSource.tableName, row);
  }
  static Future<List<MusicSource>> getMusicSourceList() async {
    Database db = await instance.database;
    // return await db.query(Music.tableName);
    List<Map<String, dynamic>> maps = await db.query(MusicSource.tableName);
    if (maps.isNotEmpty) {
      return List.generate(maps.length, (i) {
        return MusicSource(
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
  Future<void> _createDb(Database db, int version) async {
    await db.execute(MusicSource.createSql);
  }

}
