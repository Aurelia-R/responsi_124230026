import 'package:hive/hive.dart';

part 'movie_model.g.dart';

@HiveType(typeId: 1)
class MovieModel {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final String title;

  @HiveField(2)
  final String release_date;

  @HiveField(3)
  final String imgUrl;

  @HiveField(4)
  final String rating;

  @HiveField(5)
  final List<String>? genre;

  @HiveField(6)
  final String created_at;

  @HiveField(7)
  final String description;

  @HiveField(8)
  final String director;

  @HiveField(9)
  final List<String>? cast;

  @HiveField(10)
  final String language;

  @HiveField(11)
  final String duration;

  MovieModel({
    required this.id,
    required this.title,
    required this.release_date,
    required this.imgUrl,
    required this.rating,
    this.genre,
    required this.created_at,
    required this.description,
    required this.director,
    this.cast,
    required this.language,
    required this.duration,
  });

  factory MovieModel.fromJson(Map<String, dynamic> json) {
    return MovieModel(
      id: _asString(json['id']),
      title: _asString(json['title']),
      release_date: _asString(json['release_date']),
      imgUrl: _asString(json['imgUrl']),
      genre: _asStringList(json['genre']),
      rating: _asString(json['rating']),
      created_at: _asString(json['created_at']),
      description: _asString(json['description']),
      director: _asString(json['director']),
      cast: _asStringList(json['cast']),
      language: _asString(json['language']),
      duration: _asString(json['duration']),
    );
  }
}

String _asString(dynamic value) => value == null ? '' : value.toString();

List<String>? _asStringList(dynamic value) {
  if (value == null) return null;
  if (value is List) {
    return value.map((item) => item.toString()).toList();
  }
  if (value.toString().isEmpty) return null;
  return [value.toString()];
}
