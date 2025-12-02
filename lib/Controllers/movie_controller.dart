import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:responsi_124230026/Models/movie_model.dart';

class MovieController {
  static const String baseUrl =
      'https://681388b3129f6313e2119693.mockapi.io/api/v1/movie/';

  Future<List<MovieModel>> fetchMovies() async {
    try {
      final response = await http.get(Uri.parse(baseUrl));

      if (response.statusCode == 200) {
        final dynamic decoded = json.decode(response.body);
        final List<dynamic> data;

        if (decoded is List) {
          data = decoded;
        } else if (decoded is Map<String, dynamic> &&
            decoded['movie'] is List) {
          data = decoded['movie'] as List<dynamic>;
        } else {
          throw Exception('Unexpected response format');
        }

        return data
            .map(
              (json) => MovieModel.fromJson(
                json as Map<String, dynamic>,
              ),
            )
            .toList();
      } else {
        throw Exception('Failed to load movies');
      }
    } catch (e) {
      throw Exception('Error: $e');
    }
  }
}
