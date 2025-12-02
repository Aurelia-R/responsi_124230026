import 'package:hive/hive.dart';
import 'package:responsi_124230026/Models/movie_model.dart';

class WishlistController {
  static const String boxName = 'wishlistBox';

  Box<MovieModel> get _box => Hive.box<MovieModel>(boxName);

  List<MovieModel> get items => _box.values.toList();

  bool isFavorite(String id) => _box.containsKey(id);

  Future<void> toggleFavorite(MovieModel movie) async {
    if (isFavorite(movie.id)) {
      await _box.delete(movie.id);
    } else {
      await _box.put(movie.id, movie);
    }
  }

  Future<void> removeFavorite(String id) async {
    if (_box.containsKey(id)) {
      await _box.delete(id);

    }
  }

  Future<void> clearAll() async {
    await _box.clear();
  }

  int get favoriteCount => _box.length;
}
