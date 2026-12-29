import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:warriourapp/core/constants/app_strings.dart';
import 'package:warriourapp/presentation/widgets/task_input_bar.dart';

void main() {
  testWidgets('renders input bar with text field and add button', (WidgetTester tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: TaskInputBar(
            onAddTask: (_) {},
          ),
        ),
      ),
    );

    expect(find.byType(TextField), findsOneWidget);
    expect(find.text(AppStrings.addButton), findsOneWidget);
  });

  testWidgets('triggers onAddTask when button is clicked with non-empty text', (WidgetTester tester) async {
    String? addedText;
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: TaskInputBar(
            onAddTask: (text) {
              addedText = text;
            },
          ),
        ),
      ),
    );

    await tester.enterText(find.byType(TextField), 'New Task Item');
    await tester.tap(find.text(AppStrings.addButton));
    await tester.pumpAndSettle();

    expect(addedText, equals('New Task Item'));
  });

  testWidgets('does not trigger onAddTask when text is empty', (WidgetTester tester) async {
    bool triggered = false;
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: TaskInputBar(
            onAddTask: (_) {
              triggered = true;
            },
          ),
        ),
      ),
    );

    await tester.tap(find.text(AppStrings.addButton));
    await tester.pumpAndSettle();

    expect(triggered, isFalse);
  });
}
