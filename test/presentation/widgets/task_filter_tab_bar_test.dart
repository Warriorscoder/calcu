import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:warriourapp/core/constants/app_strings.dart';
import 'package:warriourapp/domain/entities/task_filter.dart';
import 'package:warriourapp/presentation/widgets/task_filter_tab_bar.dart';

void main() {
  testWidgets('renders all filter options and triggers callback on tap',
      (WidgetTester tester) async {
    TaskFilter selectedFilter = TaskFilter.all;

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: TaskFilterTabBar(
            currentFilter: selectedFilter,
            onFilterSelected: (filter) {
              selectedFilter = filter;
            },
          ),
        ),
      ),
    );

    expect(find.text(AppStrings.filterAll), findsOneWidget);
    expect(find.text(AppStrings.filterPending), findsOneWidget);
    expect(find.text(AppStrings.filterCompleted), findsOneWidget);

    await tester.tap(find.text(AppStrings.filterPending));
    await tester.pumpAndSettle();

    expect(selectedFilter, equals(TaskFilter.pending));
  });
}
