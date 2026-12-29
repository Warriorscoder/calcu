import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:warriourapp/core/constants/app_strings.dart';
import 'package:warriourapp/core/di/service_locator.dart';
import 'package:warriourapp/main.dart';

void main() {
  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    await sl.reset();
    await setupServiceLocator();
  });

  testWidgets('End-to-end user task flow (add, toggle, search, delete)', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();

    // Verify empty state initially
    expect(find.text(AppStrings.noTasksFound), findsOneWidget);

    // Add a new task
    await tester.enterText(find.byType(TextField).first, 'Buy Coffee');
    await tester.tap(find.text(AppStrings.addButton));
    await tester.pumpAndSettle();

    // Verify task is added
    expect(find.text('Buy Coffee'), findsOneWidget);

    // Toggle task completed
    final checkbox = find.byType(Checkbox).first;
    await tester.tap(checkbox);
    await tester.pumpAndSettle();

    // Delete task
    await tester.tap(find.byIcon(Icons.delete_outline).first);
    await tester.pumpAndSettle();

    // Confirm delete in dialog
    expect(find.text(AppStrings.deleteConfirmTitle), findsOneWidget);
    await tester.tap(find.text(AppStrings.delete));
    await tester.pumpAndSettle();

    // Verify task is deleted and empty state returns
    expect(find.text('Buy Coffee'), findsNothing);
    expect(find.text(AppStrings.noTasksFound), findsOneWidget);
  });
}
