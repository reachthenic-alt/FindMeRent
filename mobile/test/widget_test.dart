import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:mobile/app/app.dart';
import 'package:mobile/app/router.dart';
import 'package:mobile/app/theme/app_theme.dart';

void main() {
  tearDown(() {
    appRouter.go(AppRoutes.home);
  });

  testWidgets('FindMeRent app loads', (WidgetTester tester) async {
    await tester.pumpWidget(const FindMeRentApp());

    expect(find.text('FindMeRent'), findsOneWidget);
    expect(find.byType(Drawer), findsNothing);
    expect(find.byIcon(Icons.menu), findsOneWidget);
  });

  testWidgets('Auth routes render outside application shell', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const FindMeRentApp());

    final authChecks = <String, String>{
      'Login': 'Account Login',
      'Register': 'Create Account',
    };

    for (final entry in authChecks.entries) {
      await tester.scrollUntilVisible(find.text(entry.key), 200);
      await tester.tap(find.text(entry.key));
      await tester.pumpAndSettle();

      expect(find.text(entry.value), findsOneWidget);
      expect(find.byIcon(Icons.menu), findsNothing);

      await tester.tap(find.text('Back to Home'));
      await tester.pumpAndSettle();

      expect(find.text('FindMeRent'), findsOneWidget);
    }
  });

  testWidgets('Portal routes render inside application shell', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const FindMeRentApp());

    final portalChecks = <String, String>{
      'Student': 'Student Portal',
      'Landlord': 'Landlord Portal',
      'Admin': 'Admin Portal',
    };

    for (final entry in portalChecks.entries) {
      await tester.scrollUntilVisible(find.text(entry.key), 200);
      await tester.tap(find.text(entry.key));
      await tester.pumpAndSettle();

      expect(find.text(entry.value), findsOneWidget);
      expect(find.byIcon(Icons.menu), findsOneWidget);

      await tester.tap(find.text('Back to Home'));
      await tester.pumpAndSettle();

      expect(find.text('FindMeRent'), findsOneWidget);
    }
  });

  test('Centralized light and dark themes have matching brightness', () {
    expect(AppTheme.light.brightness, Brightness.light);
    expect(AppTheme.dark.brightness, Brightness.dark);
  });
}
