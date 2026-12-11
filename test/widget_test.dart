import 'package:flutter/material.dart';
import 'package:flutter_practice_2/di/di.dart';
import 'package:flutter_practice_2/main.dart';
import 'package:flutter_practice_2/pages/login_page.dart';
import 'package:flutter_practice_2/pages/register_page.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('Theme switches across routes and preserves form input', (
    tester,
  ) async {
    setupDI();
    addTearDown(() => getIt.reset());

    await tester.pumpWidget(const MyApp());
    await tester.pump(const Duration(seconds: 4));
    await tester.pumpAndSettle();

    Brightness brightnessOf(Type page) {
      return Theme.of(tester.element(find.byType(page))).brightness;
    }

    expect(brightnessOf(LoginPage), Brightness.light);
    final emailField = find.byType(TextFormField).first;
    await tester.enterText(emailField, 'student@example.com');

    await tester.tap(find.byTooltip('Включить тёмную тему'));
    await tester.pumpAndSettle();
    expect(brightnessOf(LoginPage), Brightness.dark);
    expect(find.text('student@example.com'), findsOneWidget);

    await tester.tap(find.text('Нет аккаунта? Зарегистрируйтесь'));
    await tester.pumpAndSettle();
    expect(brightnessOf(RegisterPage), Brightness.dark);

    await tester.tap(find.byTooltip('Включить светлую тему'));
    await tester.pumpAndSettle();
    expect(brightnessOf(RegisterPage), Brightness.light);

    await tester.pageBack();
    await tester.pumpAndSettle();
    expect(brightnessOf(LoginPage), Brightness.light);
    expect(find.text('student@example.com'), findsOneWidget);
  });
}
