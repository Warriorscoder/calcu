import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:warriourapp/domain/entities/task.dart';
import 'package:warriourapp/presentation/widgets/task_tile.dart';

void main() {
  final tTask = Task(
    id: '1',
    title: 'Test Task Title',
    isCompleted: false,
    createdAt: DateTime(2025, 1, 1),
  );

  testWidgets('renders task title and checkbox correctly', (WidgetTester tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: TaskTile(
            task: tTask,
          ),
        ),
      ),
    );

    expect(find.text('Test Task Title'), findsOneWidget);
    expect(find.byType(Checkbox), findsOneWidget);
    expect(find.byIcon(Icons.delete_outline), findsOneWidget);
  });

  testWidgets('triggers onToggle callback when checkbox is tapped', (WidgetTester tester) async {
    bool? toggledValue;
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: TaskTile(
            task: tTask,
            onToggle: (val) {
              toggledValue = val;
            },
          ),
        ),
      ),
    );

    await tester.tap(find.byType(Checkbox));
    await tester.pumpAndSettle();

    expect(toggledValue, isTrue);
  });

  testWidgets('triggers onDelete callback when delete button is pressed', (WidgetTester tester) async {
    bool deletePressed = false;
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: TaskTile(
            task: tTask,
            onDelete: () {
              deletePressed = true;
            },
          ),
        ),
      ),
    );

    await tester.tap(find.byIcon(Icons.delete_outline));
    await tester.pumpAndSettle();

    expect(deletePressed, isTrue);
  });
}
