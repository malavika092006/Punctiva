import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:punctiva/app.dart';
import 'package:punctiva/state/punctiva_controller.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  testWidgets('Punctiva shell renders 4 bottom nav destinations', (tester) async {
    final controller = PunctivaController();
    await controller.init();
    await tester.pumpWidget(PunctivaApp(controller: controller));

    expect(find.text('Punctiva'), findsOneWidget);
    expect(find.text('Home'), findsOneWidget);
    expect(find.text('Learn'), findsOneWidget);
    expect(find.text('Practice'), findsOneWidget);
    expect(find.text('Progress'), findsOneWidget);
  });

  testWidgets('Navigating to Learn shows punctuation rules and filters',
      (tester) async {
    final controller = PunctivaController();
    await controller.init();
    await tester.pumpWidget(PunctivaApp(controller: controller));

    await tester.tap(find.text('Learn'));
    await tester.pumpAndSettle();

    expect(find.text('Learn Rules'), findsOneWidget);
    expect(find.text('Period'), findsOneWidget);
    expect(find.text('Comma'), findsOneWidget);
  });

  testWidgets('Quick quiz flows through answering and showing explanation',
      (tester) async {
    final controller = PunctivaController();
    await controller.init();
    await tester.pumpWidget(PunctivaApp(controller: controller));

    await tester.tap(find.text('Practice'));
    await tester.pumpAndSettle();

    expect(find.text('Quick Quiz'), findsOneWidget);
    await tester.tap(find.text('5 Qs'));
    await tester.pumpAndSettle();

    expect(find.text('Question 1 of 5'), findsOneWidget);
    await tester.tap(find.byType(InkWell).first);
    await tester.pumpAndSettle();

    expect(find.text('Next Question'), findsOneWidget);
  });

  testWidgets('Settings switches theme mode cleanly', (tester) async {
    final controller = PunctivaController();
    await controller.init();
    await tester.pumpWidget(PunctivaApp(controller: controller));

    await tester.tap(find.byIcon(Icons.settings_outlined));
    await tester.pumpAndSettle();

    expect(find.text('Theme Mode'), findsOneWidget);
    await tester.tap(find.text('Dark'));
    await tester.pumpAndSettle();

    expect(controller.settings.themeMode, ThemeMode.dark);
  });
}
