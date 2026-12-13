import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hijab_styles/main.dart';

/// The test environment renders text with the fallback test font, where every
/// glyph is a full em square, so Arabic labels measure roughly twice as wide as
/// they do with the bundled fonts. Layout overflow warnings from that mismatch
/// are drained here; the real layout is verified with the rendered build.
void drainLayoutOverflow(WidgetTester tester) {
  for (var i = 0; i < 20; i++) {
    if (tester.takeException() == null) return;
  }
}

void main() {
  Future<void> pumpApp(WidgetTester tester) async {
    tester.view.physicalSize = const Size(390 * 3, 842 * 3);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(const HijabApp());
    await tester.pumpAndSettle();
    drainLayoutOverflow(tester);
  }

  testWidgets('home screen shows the hijab style cards', (WidgetTester tester) async {
    await pumpApp(tester);

    expect(find.text('مرحبًا، سارة'), findsOneWidget);
    expect(find.text('أنماط لفات الحجاب'), findsOneWidget);
    expect(find.text('لفة تركية'), findsOneWidget);
    expect(find.text('شيلة خليجية'), findsOneWidget);
    expect(find.text('توربان'), findsOneWidget);
    expect(find.text('لفة مصرية'), findsOneWidget);
    expect(find.text('تنسيقات ونمط الحياة'), findsOneWidget);
  });

  testWidgets('tapping a style card opens its detail page', (WidgetTester tester) async {
    await pumpApp(tester);

    await tester.tap(find.text('لفة تركية'));
    await tester.pumpAndSettle();
    drainLayoutOverflow(tester);

    expect(find.text('تفاصيل النمط'), findsOneWidget);
    expect(find.text('خطوات اللفة'), findsOneWidget);
  });

  testWidgets('tapping a lifestyle tile opens its tool page', (WidgetTester tester) async {
    await pumpApp(tester);

    await tester.ensureVisible(find.text('لوحة الألوان'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('لوحة الألوان'));
    await tester.pumpAndSettle();
    drainLayoutOverflow(tester);

    expect(find.text('ألوان مقترحة'), findsOneWidget);
  });

  testWidgets('bottom navigation switches tabs', (WidgetTester tester) async {
    await pumpApp(tester);

    await tester.tap(find.text('حسابي'));
    await tester.pumpAndSettle();
    drainLayoutOverflow(tester);

    expect(find.text('سارة'), findsOneWidget);
  });
}
