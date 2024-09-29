class MusicSource {
  int? id;
  String sourceName;  // 音乐源名称
  String sourcePath;  // 本地文件夹地址或云盘地址
  String sourceType;  // 类型：本地、云盘等
  String? username;   // 云盘账户
  String? password;   // 云盘密码

  MusicSource({
    this.id,
    required this.sourceName,
    required this.sourcePath,
    required this.sourceType,
    this.username,
    this.password,
  });

  static MusicSource init() => MusicSource(
    sourceName: '',
    sourcePath: '',
    sourceType: '',
    username: null,
    password: null,
  );

  static const String tableName = 'music_source';
  static const String createSql =
      'CREATE TABLE $tableName(_id INTEGER PRIMARY KEY AUTOINCREMENT,sourceName TEXT,sourcePath TEXT,sourceType TEXT,username TEXT,password TEXT)';

  Map<String, dynamic> toMap() => {
    if (id != null) '_id': id,
    'sourceName': sourceName,
    'sourcePath': sourcePath,
    'sourceType': sourceType,
    'username': username,
    'password': password,
  };

  MusicSource fromMap(Map<String, dynamic> map) {
    id = map['_id'];
    sourceName = map['sourceName'];
    sourcePath = map['sourcePath'];
    sourceType = map['sourceType'];
    username = map['username'];
    password = map['password'];
    return this;
  }
}
