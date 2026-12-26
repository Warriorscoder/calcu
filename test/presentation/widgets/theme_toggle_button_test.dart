import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:warriourapp/presentation/bloc/theme_cubit.dart';
import 'package:warriourapp/presentation/widgets/theme_toggle_button.dart';

void main() {
  Widget buildTestableWidget(ThemeCubit themeCubit, {VoidCallback? onToggle}) {
    return BlocProvider<ThemeCubit>.value(
      value: themeCubit,
      child: MaterialApp(
        home: Scaffold(
          body: ThemeToggleButton(onToggle: onToggle),
        ),
      ),
    );
  }

  testWidgets('renders dark mode icon when brightness is light',
      (WidgetTester tester) async {
    final themeCubit = ThemeCubit(initialMode: ThemeMode.light);

    await tester.pumpWidget(buildTestableWidget(themeCubit));

    expect(find.byIcon(Icons.dark_mode_outlined), findsOneWidget);
  });

  testWidgets('toggles theme when button is pressed',
      (WidgetTester tester) async {
    final themeCubit = ThemeCubit(initialMode: ThemeMode.light);

    await tester.pumpWidget(buildTestableWidget(themeCubit));

    await tester.tap(find.byType(IconButton));
    await tester.pump();

    expect(themeCubit.state, equals(ThemeMode.dark));
  });

  testWidgets('calls onToggle callback when provided',
      (WidgetTester tester) async {
    final themeCubit = ThemeCubit(initialMode: ThemeMode.light);
    bool customToggled = false;

    await tester.pumpWidget(
      buildTestableWidget(
        themeCubit,
        onToggle: () {
          customToggled = true;
        },
      ),
    );

    await tester.tap(find.byType(IconButton));
    await tester.pump();

    expect(customToggled, isTrue);
  });
}
