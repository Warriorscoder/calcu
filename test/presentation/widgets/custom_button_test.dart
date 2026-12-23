import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:warriourapp/presentation/widgets/custom_button.dart';

void main() {
  testWidgets('renders button text correctly', (WidgetTester tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: CustomButton(
            text: 'Submit',
            onPressed: () {},
          ),
        ),
      ),
    );

    expect(find.text('Submit'), findsOneWidget);
  });

  testWidgets('calls onPressed when tapped', (WidgetTester tester) async {
    bool tapped = false;
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: CustomButton(
            text: 'Submit',
            onPressed: () {
              tapped = true;
            },
          ),
        ),
      ),
    );

    await tester.tap(find.byType(CustomButton));
    expect(tapped, isTrue);
  });

  testWidgets('shows loading indicator when isLoading is true',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: CustomButton(
            text: 'Submit',
            isLoading: true,
            onPressed: () {},
          ),
        ),
      ),
    );

    expect(find.byType(CircularProgressIndicator), findsOneWidget);
    expect(find.text('Submit'), findsNothing);
  });
}
