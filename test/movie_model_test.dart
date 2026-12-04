import 'package:flutter_test/flutter_test.dart';
import 'package:southsea_cinema/models/movie.dart';

void main() {
  group('Movie', () {
    test('assigns constructor properties', () {
      const movie = Movie(
        id: 'movie_001',
        title: 'Clayface',
        description: 'A dark thriller.',
        imagePath: 'assets/images/clayface.jpeg',
        price: 10.5,
      );

      expect(movie.id, 'movie_001');
      expect(movie.title, 'Clayface');
      expect(movie.description, 'A dark thriller.');
      expect(movie.imagePath, 'assets/images/clayface.jpeg');
      expect(movie.price, 10.5);
    });

    test('fromJson reads every field and a whole-pound price', () {
      final movie = Movie.fromJson({
        'id': 'movie_003',
        'title': 'Test Film',
        'description': 'A test description.',
        'imagePath': 'assets/images/test.jpg',
        'price': 10,
      });

      expect(movie.id, 'movie_003');
      expect(movie.title, 'Test Film');
      expect(movie.description, 'A test description.');
      expect(movie.imagePath, 'assets/images/test.jpg');
      expect(movie.price, 10.0);
      expect(movie.formattedPrice, '£10.00');
    });

    test('toJson writes every field', () {
      const movie = Movie(
        id: 'movie_004',
        title: 'Another Test Film',
        description: 'Another test description.',
        imagePath: 'assets/images/another.jpg',
        price: 12.5,
      );

      expect(movie.toJson(), {
        'id': 'movie_004',
        'title': 'Another Test Film',
        'description': 'Another test description.',
        'imagePath': 'assets/images/another.jpg',
        'price': 12.5,
      });
    });

    group('formattedPrice', () {
      test('formats whole-pound prices with two decimal places', () {
        const movie = Movie(
          id: 'movie_001',
          title: 'Clayface',
          description: 'A dark thriller.',
          imagePath: 'assets/images/clayface.jpeg',
          price: 10,
        );

        expect(movie.formattedPrice, '£10.00');
      });

      test('formats prices with pence to two decimal places', () {
        const movie = Movie(
          id: 'movie_002',
          title: 'Dune: Part Three',
          description: 'An epic adventure.',
          imagePath: 'assets/images/dune3.jpg',
          price: 12.5,
        );

        expect(movie.formattedPrice, '£12.50');
      });
    });
  });
}
