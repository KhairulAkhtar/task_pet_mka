// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:task_pet_mka/main.dart';
import 'package:task_pet_mka/ui/widget/result_bottom_sheet.dart';

void main() {
  /// Confirms the current home screen content and mock tasks are displayed.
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
    expect(find.text('Earn coins by completing tasks!'), findsOneWidget);
    expect(find.text('Open App'), findsOneWidget);
    expect(find.text('View Tutorial'), findsOneWidget);
    expect(find.text('View Content'), findsOneWidget);
    expect(find.text('Check In'), findsOneWidget);
    expect(find.text('View'), findsNWidgets(2));
  });

  /// Confirms completing a home-screen task rewards a coin and shows its result.
  testWidgets('Completing a task updates the balance and shows success', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();

    await tester.ensureVisible(find.text('Check In'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Check In'));
    await tester.pump(const Duration(seconds: 1));
    await tester.pumpAndSettle();

    expect(
      find.descendant(
        of: find.byType(ResultBottomSheet),
        matching: find.byIcon(Icons.check_circle),
      ),
      findsOneWidget,
    );
    expect(find.text('Task completed! +1 coin'), findsOneWidget);
    expect(find.text('1'), findsOneWidget);
  });
}
