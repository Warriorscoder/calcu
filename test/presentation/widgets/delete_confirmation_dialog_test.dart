import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:warriourapp/core/constants/app_strings.dart';
import 'package:warriourapp/presentation/widgets/delete_confirmation_dialog.dart';

void main() {
  Widget buildTestableWidget(Widget child) {
    return MaterialApp(
      home: Scaffold(
        body: child,
      ),
    );
  }

  testWidgets('renders title and message in delete confirmation dialog',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      buildTestableWidget(
        const DeleteConfirmationDialog(),
      ),
    );

    expect(find.text(AppStrings.deleteConfirmTitle), findsOneWidget);
    expect(find.text(AppStrings.deleteConfirmMessage), findsOneWidget);
    expect(find.text(AppStrings.cancel), findsOneWidget);
    expect(find.text(AppStrings.delete), findsOneWidget);
  });

  testWidgets('triggers onConfirm when delete button is pressed',
      (WidgetTester tester) async {
    bool confirmed = false;

    await tester.pumpWidget(
      buildTestableWidget(
        DeleteConfirmationDialog(
          onConfirm: () {
            confirmed = true;
          },
        ),
      ),
    );

    await tester.tap(find.text(AppStrings.delete));
    await tester.pump();

    expect(confirmed, isTrue);
  });

  testWidgets('triggers onCancel when cancel button is pressed',
      (WidgetTester tester) async {
    bool canceled = false;

    await tester.pumpWidget(
      buildTestableWidget(
        DeleteConfirmationDialog(
          onCancel: () {
            canceled = true;
          },
        ),
      ),
    );

    await tester.tap(find.text(AppStrings.cancel));
    await tester.pump();

    expect(canceled, isTrue);
  });
}
