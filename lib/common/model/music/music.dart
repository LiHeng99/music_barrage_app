class Music {
  int? id;
  //音乐名称
  String title;
  //歌手名称
  String artist;
  //专辑名称
  String album;
  //流派
  String genre;
  //时长
  double duration;
  //封面图片
  String coverImage;
  //音频地址
  String audioUrl;
  //歌词地址
  String lrcUrl;
  //历史进度
  double progress;

  Music({
    this.id,
    required this.title,
    required this.artist,
    required this.album,
    required this.genre,
    required this.duration,
    required this.coverImage,
    required this.audioUrl,
    required this.lrcUrl,
    required this.progress,
  });

  static Music init() {
    return Music(
      title: '',
      artist: '',
      album: '',
      genre: '',
      duration: 0.0,
      coverImage: '',
      audioUrl: '',
      lrcUrl: '',
      progress: 0.0,
    );
  }

  //表名
  static const String tableName = 'music';
  // 初始化sql title不能重复
  static const String createSql =
      'CREATE TABLE $tableName(_id INTEGER PRIMARY KEY AUTOINCREMENT,title TEXT,artist TEXT,album TEXT,genre TEXT,duration DOUBLE,coverImage TEXT,audioUrl TEXT,lrcUrl TEXT,progress DOUBLE)';

  Map<String, dynamic> toMap() {
    var map = <String, dynamic>{
      'title': title,
      'artist': artist,
      'album': album,
      'genre': genre,
      'duration': duration,
      'coverImage': coverImage,
      'audioUrl': audioUrl,
      'lrcUrl': lrcUrl,
      'progress': progress,
    };
    if (id != null) {
      map['_id'] = id;
    }
    return map;
  }

  fromMap(Map<String, dynamic> map) {
    id = map['_id'];
    title = map['title'];
    artist = map['artist'];
    album = map['album'];
    genre = map['genre'];
    duration = map['duration'];
    coverImage = map['coverImage'];
    audioUrl = map['audioUrl'];
    lrcUrl = map['lrcUrl'];
    progress = map['progress'];
    return this;
  }
}
