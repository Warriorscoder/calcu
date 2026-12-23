import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:warriourapp/presentation/widgets/custom_input_field.dart';

void main() {
  testWidgets('renders input field with hint text', (WidgetTester tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: CustomInputField(
            hintText: 'Enter text',
          ),
        ),
      ),
    );

    expect(find.text('Enter text'), findsOneWidget);
  });

  testWidgets('enters text correctly into CustomInputField',
      (WidgetTester tester) async {
    final controller = TextEditingController();
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: CustomInputField(
            controller: controller,
            hintText: 'Enter text',
          ),
        ),
      ),
    );

    await tester.enterText(find.byType(CustomInputField), 'Hello Task');
    expect(controller.text, 'Hello Task');
  });
}
