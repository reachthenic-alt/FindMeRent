import 'package:flutter_test/flutter_test.dart';

import 'package:mobile/app/app.dart';

void main() {
  testWidgets('FindMeRent app loads', (WidgetTester tester) async {
    await tester.pumpWidget(const FindMeRentApp());

    expect(find.text('FindMeRent'), findsOneWidget);
  });
}