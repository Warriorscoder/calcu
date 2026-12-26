import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:warriourapp/core/constants/app_strings.dart';
import 'package:warriourapp/presentation/widgets/clear_completed_action_bar.dart';

void main() {
  Widget buildTestableWidget(Widget child) {
    return MaterialApp(
      home: Scaffold(
        body: child,
      ),
    );
  }

  testWidgets('renders empty widget when completedCount is 0',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      buildTestableWidget(
        ClearCompletedActionBar(
          completedCount: 0,
          onClearCompleted: () {},
        ),
      ),
    );

    expect(find.text(AppStrings.clearCompleted), findsNothing);
  });

  testWidgets('renders action bar and triggers callback on tap',
      (WidgetTester tester) async {
    bool wasCleared = false;

    await tester.pumpWidget(
      buildTestableWidget(
        ClearCompletedActionBar(
          completedCount: 3,
          onClearCompleted: () {
            wasCleared = true;
          },
        ),
      ),
    );

    expect(find.text(AppStrings.clearCompleted), findsOneWidget);
    expect(find.text('3 completed tasks'), findsOneWidget);

    await tester.tap(find.text(AppStrings.clearCompleted));
    await tester.pump();

    expect(wasCleared, isTrue);
  });
}
