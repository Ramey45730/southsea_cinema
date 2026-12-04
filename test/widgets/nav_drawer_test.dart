import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:southsea_cinema/main.dart';

void main() {
  testWidgets('My Basket and My Settings open their named routes',
      (WidgetTester tester) async {
    await tester.pumpWidget(const SouthseaCinemaApp());

    tester.state<ScaffoldState>(find.byType(Scaffold).first).openDrawer();
    await tester.pumpAndSettle();
    await tester.tap(find.text('My Basket'));
    await tester.pumpAndSettle();
    expect(find.text('Basket'), findsNWidgets(2));

    await tester.tap(find.byType(BackButton));
    await tester.pumpAndSettle();
    tester.state<ScaffoldState>(find.byType(Scaffold).first).openDrawer();
    await tester.pumpAndSettle();
    await tester.tap(find.text('My Settings'));
    await tester.pumpAndSettle();
    expect(find.text('Settings'), findsNWidgets(2));
  });
}
