import 'package:flutter_test/flutter_test.dart';
import 'package:southsea_cinema/models/basket_item.dart';
import 'package:southsea_cinema/models/movie.dart';
import 'package:southsea_cinema/repositories/basket_repository.dart';

void main() {
  late BasketRepository repository;
  const movie = Movie(
    id: 'movie_test',
    title: 'Test Movie',
    description: 'A test movie.',
    imagePath: 'assets/images/clayface.jpeg',
    price: 10.50,
  );

  setUp(() {
    repository = BasketRepository();
  });

  test('adds and combines tickets and calculates the total', () {
    repository.addTickets(movie);
    repository.addTickets(movie, quantity: 2);

    expect(repository.contents, hasLength(1));
    expect(repository.contents.single, isA<BasketItem>());
    expect(repository.contents.single.quantity, 3);
    expect(repository.total, 31.50);
  });

  test('removes tickets and removes an item when its quantity reaches zero',
      () {
    repository.addTickets(movie, quantity: 3);

    repository.removeTickets(movie.id);
    expect(repository.contents.single.quantity, 2);
    expect(repository.total, 21.00);

    repository.removeTickets(movie.id, quantity: 2);
    expect(repository.contents, isEmpty);
    expect(repository.total, 0);
  });

  test('clears all tickets', () {
    repository.addTickets(movie, quantity: 2);

    repository.clear();

    expect(repository.contents, isEmpty);
    expect(repository.total, 0);
  });

  test('rejects non-positive ticket quantities', () {
    expect(
      () => repository.addTickets(movie, quantity: 0),
      throwsArgumentError,
    );
    expect(
      () => repository.removeTickets(movie.id, quantity: -1),
      throwsArgumentError,
    );
  });
}
