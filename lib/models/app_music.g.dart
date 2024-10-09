// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_music.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AppMusic _$AppMusicFromJson(Map<String, dynamic> json) => AppMusic(
      id: (json['ID'] as int).toInt(),
      title: json['title'] as String,
      artist: json['artist'] as String?,
      album: json['album'] as String?,
      genre: json['genre'] as String?,
      releaseDate: json['releaseDate'] == null
          ? null
          : DateTime.parse(json['releaseDate'] as String),
      duration: (json['duration'] as num?)?.toInt(),
      url: json['url'] as String?,
      coverImage: json['coverImage'] as String?,
      recommendationUrl: json['recommendationUrl'] as String?,
    );

Map<String, dynamic> _$AppMusicToJson(AppMusic instance) => <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'artist': instance.artist,
      'album': instance.album,
      'genre': instance.genre,
      'releaseDate': instance.releaseDate?.toIso8601String(),
      'duration': instance.duration,
      'url': instance.url,
      'coverImage': instance.coverImage,
      'recommendationUrl': instance.recommendationUrl,
    };
