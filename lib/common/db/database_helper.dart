import 'dart:async';
import 'dart:developer';
import 'dart:io';
import 'package:flutter/services.dart' show ByteData, rootBundle;
import 'package:music_barrage_app/common/model/music/music.dart';
import 'package:music_barrage_app/common/model/music/music_source.dart';
import 'package:music_barrage_app/common/model/user/user.dart';
// import 'package:music_barrage_app/feature/home/pages/home_page.dart';
// ignore: depend_on_referenced_packages
import 'package:path/path.dart' show join;
// ignore: depend_on_referenced_packages
import "package:path_provider/path_provider.dart"
    show getApplicationDocumentsDirectory;
import 'package:sqflite/sqflite.dart';

class DatabaseHelper {
  static const _databaseName = "music_barrage_app.db";
  static const _databaseVersion = 1;

  DatabaseHelper._privateConstructor();

  static final DatabaseHelper instance = DatabaseHelper._privateConstructor();

  static Database? _database;

  Future<Database> get database async {
    if (_database != null) return _database!;

    _database = await _initDatabase();
    return _database!;
  }

  _initDatabase() async {
    Directory documentsDirectory = await getApplicationDocumentsDirectory();
    String path = join(documentsDirectory.path, _databaseName);

    bool exists = await databaseExists(path);

    if (!exists) {
      ByteData data = await rootBundle.load(join("assets", _databaseName));
      List<int> bytes =
          data.buffer.asUint8List(data.offsetInBytes, data.lengthInBytes);
      await File(path).writeAsBytes(bytes, flush: true);
    }

    return await openDatabase(path,
        version: _databaseVersion, onCreate: _onCreate, onUpgrade: _onUpgrade);
  }

  Future<void> _onCreate(Database db, int version) async {
    await db.execute(User.createSql);
    await db.execute(Music.createSql);
    await db.execute(MusicSource.createSql);
  }

  Future<void> _onUpgrade(Database db, int oldVersion, int newVersion) async {
    // 数据库升级逻辑
  }

  Future<int> insertUser(Map<String, dynamic> row) async {
    Database db = await instance.database;
    return await db.insert(User.tableName, row);
  }

  Future<int> insertMusic(Map<String, dynamic> row) async {
    Database db = await instance.database;
    //title不能重复
    List<Map<String, dynamic>> maps = await db.query(Music.tableName,
        columns: ['title'], where: 'title = ?', whereArgs: [row['title']]);
    if (maps.isEmpty) {
      return await db.insert(Music.tableName, row);
    }
    log("音乐已存在");
    return 0;
  }

  Future<List<Map<String, dynamic>>> getAllUsers() async {
    Database db = await instance.database;
    return await db.query(User.tableName);
  }

  Future<List<Music>> getAllMusic() async {
    Database db = await instance.database;
    // return await db.query(Music.tableName);
    List<Map<String, dynamic>> maps = await db.query(Music.tableName);
    if (maps.isNotEmpty) {
      return List.generate(maps.length, (i) {
        return Music(
          title: maps[i]['title'],
          artist: maps[i]['artist'],
          album: maps[i]['album'],
          genre: maps[i]['genre'],
          duration: maps[i]['duration'],
          coverImage: maps[i]['coverImage'],
          audioUrl: maps[i]['audioUrl'],
          lrcUrl: maps[i]['lrcUrl'],
          progress: maps[i]['progress'],
        );
      });
    } else {
      return [];
    }
  }

  //根据名称查询音乐
  Future<List<Music>> getMusicByName(String name) async {
    Database db = await instance.database;
    // return await db.query(Music.tableName);
    List<Map<String, dynamic>> maps = await db
        .query(Music.tableName, where: 'title like ?', whereArgs: ['%$name%']);
    if (maps.isNotEmpty) {
      return List.generate(maps.length, (i) {
        return Music(
          title: maps[i]['title'],
          artist: maps[i]['artist'],
          album: maps[i]['album'],
          genre: maps[i]['genre'],
          duration: maps[i]['duration'],
          coverImage: maps[i]['coverImage'],
          audioUrl: maps[i]['audioUrl'],
          lrcUrl: maps[i]['lrcUrl'],
          progress: maps[i]['progress'],
        );
      });
    } else {
      return [];
    }
  }

  //删除音乐
  Future<int> deleteMusic(String title) async {
    Database db = await instance.database;
    return await db
        .delete(Music.tableName, where: 'title = ?', whereArgs: [title]);
  }
}
