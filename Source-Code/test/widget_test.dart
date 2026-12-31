import 'package:flutter_test/flutter_test.dart';

import 'package:rainwater_calculator/app.dart';

void main() {
  testWidgets('Dream Dairy shell renders navigation', (tester) async {
    await tester.pumpWidget(const DreamDairyApp());
    expect(find.text('Dream Dairy'), findsOneWidget);
    expect(find.text('Home'), findsOneWidget);
    expect(find.text('My Dreams'), findsOneWidget);
    expect(find.text('Insights'), findsOneWidget);
  });
}
