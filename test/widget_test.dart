// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter_test/flutter_test.dart';

import 'package:laophap/main.dart';

void main() {
  testWidgets('shows the Lao Phap welcome screen', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('Lao Phap'), findsOneWidget);
    expect(find.text('เริ่มต้นใช้งาน'), findsOneWidget);
  });

  testWidgets('opens the scanner from the welcome screen', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    await tester.tap(find.text('เริ่มต้นใช้งาน'));
    await tester.pump();

    expect(find.text('LAO PHAP · SCAN'), findsOneWidget);
    expect(find.bySemanticsLabel('สแกนภาพ'), findsOneWidget);
  });
}
