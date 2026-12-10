// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter_test/flutter_test.dart';

import 'package:task_pet_mka/main.dart';

void main() {
  testWidgets('Home screen displays pet and balances', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();

    expect(find.text('Task Pet'), findsOneWidget);
    expect(find.text('Dash'), findsOneWidget);
    expect(find.text('Coins'), findsOneWidget);
    expect(find.text('Food'), findsOneWidget);
    expect(find.text('Feed Pet'), findsOneWidget);
    expect(find.text('Buy Kibble (2 coins)'), findsOneWidget);
    expect(find.text('Your Tasks'), findsOneWidget);
    expect(find.text('Open App'), findsOneWidget);
    expect(find.text('Check In'), findsOneWidget);
  });
}
