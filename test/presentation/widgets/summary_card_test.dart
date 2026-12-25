import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:warriourapp/presentation/widgets/summary_card.dart';

void main() {
  testWidgets('renders correct completed count and percentage',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: SummaryCard(
            totalTasks: 4,
            completedTasks: 3,
          ),
        ),
      ),
    );

    expect(find.text('Task Progress'), findsOneWidget);
    expect(find.text('3 of 4 tasks completed'), findsOneWidget);
    expect(find.text('75%'), findsOneWidget);
  });
}
