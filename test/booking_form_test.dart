import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:se_lab_lab6/dashboard.dart';

void main() {
  testWidgets('shows snackbar when dates are missing on View Available Rooms', (
  WidgetTester tester,
) async {
  await tester.pumpWidget(const MaterialApp(home: Dashboard()));
  final button = find.text('View Available Rooms');
  await tester.ensureVisible(button);
  await tester.tap(button);
  await tester.pump();
  expect(
    find.text('Please select check-in and check-out dates'),
    findsOneWidget,
  );
});
}
