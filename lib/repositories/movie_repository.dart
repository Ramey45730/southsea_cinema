import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:southsea_cinema/models/movie.dart';

class MovieRepository {
  Future<List<Movie>> loadMoviesFromAsset() async {
    final jsonString = await rootBundle.loadString('assets/data/movies.json');
    final movieJson = jsonDecode(jsonString) as List<dynamic>;
    return movieJson
        .map((json) => Movie.fromJson(json as Map<String, dynamic>))
        .toList();
  }
}
