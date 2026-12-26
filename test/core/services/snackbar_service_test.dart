import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:warriourapp/core/services/snackbar_service.dart';

void main() {
  Widget buildTestableWidget(Widget child) {
    return MaterialApp(
      home: Scaffold(
        body: child,
      ),
    );
  }

  testWidgets('showSuccess displays snackbar with success message',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      buildTestableWidget(
        Builder(
          builder: (context) {
            return ElevatedButton(
              onPressed: () {
                SnackBarService.showSuccess(context, 'Success Test');
              },
              child: const Text('Show'),
            );
          },
        ),
      ),
    );

    await tester.tap(find.text('Show'));
    await tester.pump();

    expect(find.text('Success Test'), findsOneWidget);
  });

  testWidgets('showError displays snackbar with error message',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      buildTestableWidget(
        Builder(
          builder: (context) {
            return ElevatedButton(
              onPressed: () {
                SnackBarService.showError(context, 'Error Test');
              },
              child: const Text('Show'),
            );
          },
        ),
      ),
    );

    await tester.tap(find.text('Show'));
    await tester.pump();

    expect(find.text('Error Test'), findsOneWidget);
  });

  testWidgets('showInfo displays snackbar with info message',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      buildTestableWidget(
        Builder(
          builder: (context) {
            return ElevatedButton(
              onPressed: () {
                SnackBarService.showInfo(context, 'Info Test');
              },
              child: const Text('Show'),
            );
          },
        ),
      ),
    );

    await tester.tap(find.text('Show'));
    await tester.pump();

    expect(find.text('Info Test'), findsOneWidget);
  });
}
