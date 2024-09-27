import 'package:json_annotation/json_annotation.dart';

part 'app_music.g.dart'; // 确保这一行存在
@JsonSerializable()
class AppMusic {
  final int id;
  final String title;
  final String? artist;
  final String? album;
  final String? genre;
  final DateTime? releaseDate;
  final int? duration;
  final String? url;
  final String? coverImage;
  final String? recommendationUrl;

  AppMusic({
    required this.id,
    required this.title,
    required this.artist,
    this.album,
    this.genre,
    this.releaseDate,
    this.duration,
    this.url,
    this.coverImage,
    this.recommendationUrl,
  });

  factory AppMusic.fromJson(Map<String, dynamic> json) => _$AppMusicFromJson(json);
  Map<String, dynamic> toJson() => _$AppMusicToJson(this);
  //flutter pub run build_runner build
}
