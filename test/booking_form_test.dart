import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:se_lab_lab6/dashboard.dart';

void main() {
  testWidgets('error when guest name is empty', (WidgetTester tester) async {
    await tester.pumpWidget(const MaterialApp(home: Dashboard()));
    await tester.ensureVisible(find.text('Book Now'));
    await tester.tap(find.text('Book Now'));
    await tester.pump();
    expect(find.text('Guest name is required'), findsOneWidget);
  });

  testWidgets('no error when guest name is filled', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MaterialApp(home: Dashboard()));
    await tester.enterText(find.byKey(const Key('guestName')), 'Aminah');
    await tester.ensureVisible(find.text('Book Now'));
    await tester.tap(find.text('Book Now'));
    await tester.pump();
    expect(find.text('Guest name is required'), findsNothing);
  });
}
