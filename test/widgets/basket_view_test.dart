import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:southsea_cinema/main.dart';
import 'package:southsea_cinema/models/movie.dart';
import 'package:southsea_cinema/repositories/basket_repository.dart';
import 'package:southsea_cinema/views/basket_view.dart';

void main() {
  setUp(() {
    BasketRepository.instance.clear();
  });

  tearDown(() {
    BasketRepository.instance.clear();
  });

  testWidgets('JSON-loaded tickets can be removed and checked out',
      (WidgetTester tester) async {
    await tester.pumpWidget(const SouthseaCinemaApp());
    await tester.pumpAndSettle();

    await tester.tap(find.text('Dune: Part Three'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Add to basket'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Add to basket'));
    await tester.pumpAndSettle();

    await tester.tap(find.byIcon(Icons.menu));
    await tester.pumpAndSettle();
    await tester.tap(find.text('My Basket'));
    await tester.pumpAndSettle();

    expect(find.text('Dune: Part Three'), findsOneWidget);
    expect(find.text('2 × £12.00'), findsOneWidget);
    expect(find.text('£24.00'), findsNWidgets(2));

    await tester.tap(find.byTooltip('Remove one Dune: Part Three ticket'));
    await tester.pumpAndSettle();

    expect(find.text('1 × £12.00'), findsOneWidget);
    expect(find.text('£12.00'), findsNWidgets(2));

    await tester.tap(find.text('Checkout'));
    await tester.pumpAndSettle();

    expect(find.text('Your basket is empty'), findsOneWidget);
    expect(find.text('Checkout complete'), findsOneWidget);
    expect(BasketRepository.instance.contents, isEmpty);
    expect(BasketRepository.instance.total, 0);
  });

  testWidgets('shows the combined total and can clear all tickets',
      (WidgetTester tester) async {
    BasketRepository.instance.addTickets(
      const Movie(
        id: 'movie_001',
        title: 'Clayface',
        description: 'A dark thriller.',
        imagePath: 'assets/images/clayface.jpeg',
        price: 10.50,
      ),
      quantity: 2,
    );
    BasketRepository.instance.addTickets(
      const Movie(
        id: 'movie_002',
        title: 'Dune: Part Three',
        description: 'An epic adventure.',
        imagePath: 'assets/images/dune3.jpg',
        price: 12.00,
      ),
    );

    await tester.pumpWidget(const MaterialApp(home: BasketView()));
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
