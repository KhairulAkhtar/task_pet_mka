import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:task_pet_mka/ui/widget/result_bottom_sheet.dart';

void main() {
  /// Shows the success variant and closes when the close button is pressed.
  testWidgets('success result sheet displays message and closes', (
    tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: ResultBottomSheet(isSuccess: true, message: 'Action succeeded'),
        ),
      ),
    );

    expect(find.byIcon(Icons.check_circle), findsOneWidget);
    expect(find.text('Action succeeded'), findsOneWidget);
    expect(find.text('Close'), findsOneWidget);

    await tester.tap(find.text('Close'));
    await tester.pumpAndSettle();
    expect(find.byType(ResultBottomSheet), findsNothing);
  });

  /// Shows the failure variant and dismisses automatically after three seconds.
  testWidgets('failure result sheet closes automatically after three seconds', (
    tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: ResultBottomSheet(isSuccess: false, message: 'Action failed'),
        ),
      ),
    );

    expect(find.byIcon(Icons.cancel), findsOneWidget);
    expect(find.text('Action failed'), findsOneWidget);

    await tester.pump(const Duration(seconds: 2, milliseconds: 999));
    expect(find.byType(ResultBottomSheet), findsOneWidget);
    await tester.pump(const Duration(milliseconds: 1));
    await tester.pumpAndSettle();
    expect(find.byType(ResultBottomSheet), findsNothing);
  });
}
