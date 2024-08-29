import 'package:sqflite/sqflite.dart';

class User {
  // static final table = 'users';

  // static final musicTable = 'music';
  //用户实体类
  final int id;
  final String userName;
  final String password;
  final String email;
  final String avatar;
  final String createTime;
  final String updateTime;
  User(
    this.id, {
    required this.userName,
    required this.password,
    required this.email,
    required this.avatar,
    required this.createTime,
    required this.updateTime,
  });
//表名
  static const String tableName = 'user';
  //创建sql语句
  static String createSql = '''
  CREATE TABLE user (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    userName TEXT NOT NULL,
    password TEXT NOT NULL,
    email TEXT NOT NULL,
    avatar TEXT NOT NULL,
    createTime TEXT NOT NULL,
    updateTime TEXT NOT NULL
  )
  ''';

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'userName': userName,
      'password': password,
      'email': email,
      'avatar': avatar,
      'createTime': createTime,
      'updateTime': updateTime,
    };
  }

  @override
  String toString() {
    return 'User{id: $id, userName: $userName, password: $password, email: $email, avatar: $avatar, createTime: $createTime, updateTime: $updateTime}';
  }

  // Future<void> insertDog(User dog) async {
  //   // Get a reference to the database.
  //   final db = await database;

  //   // Insert the Dog into the correct table. You might also specify the
  //   // `conflictAlgorithm` to use in case the same dog is inserted twice.
  //   //
  //   // In this case, replace any previous data.
  //   await db.insert(
  //     'dogs',
  //     dog.toMap(),
  //     conflictAlgorithm: ConflictAlgorithm.replace,
  //   );
  // }
}
