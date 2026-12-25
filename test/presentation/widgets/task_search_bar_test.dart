import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:warriourapp/core/constants/app_strings.dart';
import 'package:warriourapp/presentation/widgets/task_search_bar.dart';

void main() {
  testWidgets('renders search hint and triggers onSearchChanged when typed',
      (WidgetTester tester) async {
    String searchResult = '';

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: TaskSearchBar(
            onSearchChanged: (query) {
              searchResult = query;
            },
          ),
        ),
      ),
    );

    expect(find.text(AppStrings.searchHint), findsOneWidget);

    await tester.enterText(find.byType(TextField), 'Buy');
    await tester.pumpAndSettle();

    expect(searchResult, equals('Buy'));
    expect(find.byIcon(Icons.clear), findsOneWidget);

    await tester.tap(find.byIcon(Icons.clear));
    await tester.pumpAndSettle();

    expect(searchResult, equals(''));
  });
}
