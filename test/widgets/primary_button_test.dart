import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:southsea_cinema/constants.dart';
import 'package:southsea_cinema/widgets/primary_button.dart';

void main() {
  testWidgets('shows its label and invokes its callback when tapped',
      (WidgetTester tester) async {
    var pressed = false;

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: PrimaryButton(
            label: 'Book tickets',
            onPressed: () => pressed = true,
          ),
        ),
      ),
    );

    expect(find.text('Book tickets'), findsOneWidget);

    final button = tester.widget<ElevatedButton>(find.byType(ElevatedButton));
    final shape = button.style!.shape!.resolve({});
    expect(shape, isA<RoundedRectangleBorder>());
    expect((shape as RoundedRectangleBorder).borderRadius, BorderRadius.zero);
    expect(button.style!.backgroundColor!.resolve({}), cinemaBrand);

    await tester.tap(find.byType(PrimaryButton));
    expect(pressed, isTrue);
  });
}
