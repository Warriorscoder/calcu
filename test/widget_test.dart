import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:warriourapp/core/constants/app_strings.dart';
import 'package:warriourapp/core/di/service_locator.dart';
import 'package:warriourapp/main.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    await sl.reset();
    await setupServiceLocator();
  });

  testWidgets('MyApp smoke test - renders TodoListScreen',
      (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();

    expect(find.text(AppStrings.todoListTitle), findsOneWidget);
  });
}
