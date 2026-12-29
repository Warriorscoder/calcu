import 'package:bloc_test/bloc_test.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:warriourapp/core/theme/app_theme.dart';
import 'package:warriourapp/domain/entities/task.dart';
import 'package:warriourapp/domain/entities/task_filter.dart';
import 'package:warriourapp/presentation/bloc/task_bloc.dart';
import 'package:warriourapp/presentation/bloc/task_event.dart';
import 'package:warriourapp/presentation/bloc/task_state.dart';
import 'package:warriourapp/presentation/bloc/theme_cubit.dart';
import 'package:warriourapp/presentation/screens/todo_list_screen.dart';

class MockTaskBloc extends MockBloc<TaskEvent, TaskState> implements TaskBloc {}
class MockThemeCubit extends MockCubit<ThemeMode> implements ThemeCubit {}

void main() {
  late MockTaskBloc mockTaskBloc;
  late MockThemeCubit mockThemeCubit;

  final tTasks = [
    Task(
      id: '1',
      title: 'Buy Groceries',
      isCompleted: false,
      createdAt: DateTime(2025, 1, 1),
    ),
    Task(
      id: '2',
      title: 'Finish Flutter App',
      isCompleted: true,
      createdAt: DateTime(2025, 1, 1),
    ),
  ];

  setUp(() {
    mockTaskBloc = MockTaskBloc();
    mockThemeCubit = MockThemeCubit();

    when(() => mockTaskBloc.state).thenReturn(
      TaskLoaded(tasks: tTasks, filter: TaskFilter.all),
    );
    when(() => mockThemeCubit.state).thenReturn(ThemeMode.light);
  });

  Widget buildWidget({required ThemeMode themeMode}) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<TaskBloc>.value(value: mockTaskBloc),
        BlocProvider<ThemeCubit>.value(value: mockThemeCubit),
      ],
      child: MaterialApp(
        theme: AppTheme.lightTheme,
        darkTheme: AppTheme.darkTheme,
        themeMode: themeMode,
        home: const TodoListScreen(),
      ),
    );
  }

  testWidgets('renders TodoListScreen correctly in Light Mode', (WidgetTester tester) async {
    await tester.pumpWidget(buildWidget(themeMode: ThemeMode.light));
    await tester.pumpAndSettle();

    expect(find.text('Buy Groceries'), findsOneWidget);
    expect(find.text('Finish Flutter App'), findsOneWidget);
    expect(find.byType(TodoListScreen), findsOneWidget);
  });

  testWidgets('renders TodoListScreen correctly in Dark Mode', (WidgetTester tester) async {
    when(() => mockThemeCubit.state).thenReturn(ThemeMode.dark);

    await tester.pumpWidget(buildWidget(themeMode: ThemeMode.dark));
    await tester.pumpAndSettle();

    expect(find.text('Buy Groceries'), findsOneWidget);
    expect(find.text('Finish Flutter App'), findsOneWidget);
    expect(find.byType(TodoListScreen), findsOneWidget);
  });
}
