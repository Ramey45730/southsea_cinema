import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:southsea_cinema/main.dart';
import 'package:southsea_cinema/repositories/basket_repository.dart';
import 'package:southsea_cinema/repositories/movie_repository.dart';

void main() {
  setUp(() {
    BasketRepository.instance.clear();
  });

  tearDown(() {
    BasketRepository.instance.clear();
  });

  testWidgets('a booking appears in the basket and can be removed',
      (WidgetTester tester) async {
    await tester.pumpWidget(const SouthseaCinemaApp());

    await tester.tap(find.text('Dune: Part Three'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Add to basket'));
    await tester.pumpAndSettle();

    await tester.tap(find.byIcon(Icons.menu));
    await tester.pumpAndSettle();
    await tester.tap(find.text('My Basket'));
    await tester.pumpAndSettle();

    expect(find.text('Dune: Part Three'), findsOneWidget);
    expect(find.text('1 × £12.00'), findsOneWidget);
    expect(find.text('£12.00'), findsNWidgets(2));

    await tester.tap(find.byTooltip('Remove one Dune: Part Three ticket'));
    await tester.pumpAndSettle();
    expect(find.text('Your basket is empty'), findsOneWidget);
  });

  testWidgets('shows the combined total and can clear all tickets',
      (WidgetTester tester) async {
    final movies = MovieRepository().getMovies();
    BasketRepository.instance.addTickets(movies[0], quantity: 2);
    BasketRepository.instance.addTickets(movies[1]);

    await tester.pumpWidget(const SouthseaCinemaApp());
    await tester.tap(find.byIcon(Icons.menu));
    await tester.pumpAndSettle();
    await tester.tap(find.text('My Basket'));
    await tester.pumpAndSettle();

    expect(find.text('2 × £10.50'), findsOneWidget);
    expect(find.text('1 × £12.00'), findsOneWidget);
    expect(find.text('£33.00'), findsOneWidget);

    await tester.tap(find.text('Clear basket'));
    await tester.pumpAndSettle();

    expect(find.text('Your basket is empty'), findsOneWidget);
    expect(BasketRepository.instance.total, 0);
  });
}
