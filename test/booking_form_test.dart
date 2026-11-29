import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:se_lab_lab6/dashboard.dart';

void main() {
  testWidgets(
    'renders Dashboard header, date buttons, and View Available Rooms',
    (WidgetTester tester) async {
      await tester.pumpWidget(const MaterialApp(home: Dashboard()));

      expect(find.text('Hotel Reservation App'), findsOneWidget);
      expect(find.text('Reservation Details'), findsOneWidget);
      expect(find.textContaining('Check-in:'), findsOneWidget);
      expect(find.textContaining('Check-out:'), findsOneWidget);
      expect(find.text('View Available Rooms'), findsOneWidget);
    },
  );

  testWidgets('updates Adults and Children labels when sliders are dragged', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MaterialApp(home: Dashboard()));

    expect(find.text('Adults: 1'), findsOneWidget);
    expect(find.text('Children: 0'), findsOneWidget);

    final sliders = find.byType(Slider);
    expect(sliders, findsNWidgets(2));

    await tester.ensureVisible(sliders.first);
    await tester.drag(sliders.first, const Offset(120, 0));
    await tester.pump();
    expect(find.textContaining('Adults: '), findsOneWidget);

    await tester.ensureVisible(sliders.last);
    await tester.drag(sliders.last, const Offset(120, 0));
    await tester.pump();
    expect(find.textContaining('Children: '), findsOneWidget);
  });

  testWidgets('toggles Extras checkboxes', (WidgetTester tester) async {
    await tester.pumpWidget(const MaterialApp(home: Dashboard()));

    for (final extra in ['Breakfast', 'Airport Pickup', 'Spa Access']) {
      final tileText = find.text(extra);
      await tester.ensureVisible(tileText);
      await tester.tap(tileText);
      await tester.pump();

      final checkbox = tester.widget<CheckboxListTile>(
        find.ancestor(of: tileText, matching: find.byType(CheckboxListTile)),
      );
      expect(checkbox.value, isTrue);
    }
  });

  testWidgets('switches Room View radio selection', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MaterialApp(home: Dashboard()));

    final seaView = find.text('Sea View');
    await tester.ensureVisible(seaView);
    await tester.tap(seaView);
    await tester.pump();

    final seaRadioTile = tester.widget<RadioListTile<String>>(
      find.ancestor(of: seaView, matching: find.byType(RadioListTile<String>)),
    );
    expect(seaRadioTile.groupValue, 'Sea View');
  });

  testWidgets(
    'shows snackbar when tapping View Available Rooms without dates',
    (WidgetTester tester) async {
      await tester.pumpWidget(const MaterialApp(home: Dashboard()));

      final button = find.text('View Available Rooms');
      await tester.ensureVisible(button);
      await tester.tap(button);
      await tester.pump();

      expect(
        find.text('Please select check-in and check-out dates'),
        findsOneWidget,
      );
    },
  );
}
