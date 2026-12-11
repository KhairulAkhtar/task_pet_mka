import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:task_pet_mka/helper/context_extension.dart';

void main() {
  /// Shows the success variant and closes when the close button is pressed.
  testWidgets('success result sheet displays message and closes', (
    tester,
  ) async {
    await tester.pumpWidget(_buildTestApp(isSuccess: true));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Show result'));
    await tester.pumpAndSettle();

    expect(find.byIcon(Icons.check_circle), findsOneWidget);
    expect(find.text('Action succeeded'), findsOneWidget);
    expect(find.text('Close'), findsOneWidget);

    await tester.tap(find.text('Close'));
    await tester.pumpAndSettle();

    expect(find.byIcon(Icons.check_circle), findsNothing);
    expect(find.text('Show result'), findsOneWidget);
  });

  /// Shows the failure variant and dismisses automatically after three seconds.
  testWidgets('failure result sheet closes automatically after three seconds', (
    tester,
  ) async {
    await tester.pumpWidget(_buildTestApp(isSuccess: false));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Show result'));
    await tester.pumpAndSettle();

    expect(find.byIcon(Icons.cancel), findsOneWidget);
    expect(find.text('Action failed'), findsOneWidget);

    await tester.pump(const Duration(seconds: 2));
    expect(find.byIcon(Icons.cancel), findsOneWidget);

    await tester.pump(const Duration(seconds: 1));
    await tester.pumpAndSettle();

    expect(find.byIcon(Icons.cancel), findsNothing);
    expect(find.text('Show result'), findsOneWidget);
  });
}

Widget _buildTestApp({required bool isSuccess}) {
  return ScreenUtilInit(
    minTextAdapt: true,
    ensureScreenSize: true,
    enableScaleText: () => true,
    fontSizeResolver: (fontSize, instance) =>
        FontSizeResolvers.radius(fontSize, instance),
    splitScreenMode: false,
    child: MaterialApp(
      home: Builder(
        builder: (context) => Scaffold(
          body: Center(
            child: ElevatedButton(
              onPressed: () {
                context.showResultBottomSheet(
                  isSuccess: isSuccess,
                  message: isSuccess ? 'Action succeeded' : 'Action failed',
                );
              },
              child: const Text('Show result'),
            ),
          ),
        ),
      ),
    ),
  );
}
