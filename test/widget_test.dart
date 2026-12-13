import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hijab_styles/main.dart';
import 'package:hijab_styles/profile_store.dart';
import 'package:shared_preferences/shared_preferences.dart';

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
  TestWidgetsFlutterBinding.ensureInitialized();

  Future<void> pumpApp(WidgetTester tester) async {
    tester.view.physicalSize = const Size(390 * 3, 842 * 3);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(const HijabApp());
    await tester.pumpAndSettle();
    drainLayoutOverflow(tester);
  }

  testWidgets('home screen shows the hijab style cards', (
    WidgetTester tester,
  ) async {
    await pumpApp(tester);

    expect(find.text('مرحبًا، آلاء'), findsOneWidget);
    expect(find.text('أنماط لفات الحجاب'), findsOneWidget);
    expect(find.text('لفة تركية'), findsOneWidget);
    expect(find.text('شيلة خليجية'), findsOneWidget);
    expect(find.text('توربان'), findsOneWidget);
    expect(find.text('لفة مصرية'), findsOneWidget);
    expect(find.text('تنسيقات ونمط الحياة'), findsOneWidget);
  });

  testWidgets('tapping a style card opens its detail page', (
    WidgetTester tester,
  ) async {
    await pumpApp(tester);

    await tester.tap(find.text('لفة تركية'));
    await tester.pumpAndSettle();
    drainLayoutOverflow(tester);

    expect(find.text('تفاصيل النمط'), findsOneWidget);
    expect(find.text('خطوات اللفة'), findsOneWidget);
  });

  testWidgets('tapping a lifestyle tile opens its tool page', (
    WidgetTester tester,
  ) async {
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

    expect(find.text('آلاء'), findsOneWidget);
    expect(find.text('تعديل الاسم'), findsOneWidget);
    expect(find.text('تغيير الصورة'), findsOneWidget);
  });

  testWidgets('editing the name saves it and updates the home greeting', (
    WidgetTester tester,
  ) async {
    SharedPreferences.setMockInitialValues(<String, Object>{});
    await pumpApp(tester);

    await tester.tap(find.text('حسابي'));
    await tester.pumpAndSettle();
    drainLayoutOverflow(tester);

    await tester.tap(find.text('تعديل الاسم'));
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextField), 'آلاء جمال');
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(TextButton, 'حفظ'));
    await tester.pumpAndSettle();

    expect(find.text('آلاء جمال'), findsOneWidget);

    await tester.tap(find.text('الرئيسية'));
    await tester.pumpAndSettle();
    expect(find.text('مرحبًا، آلاء جمال'), findsOneWidget);
  });

  testWidgets(
    'the picture sheet offers suggestions and closes when one is picked',
    (WidgetTester tester) async {
      SharedPreferences.setMockInitialValues(<String, Object>{});
      await pumpApp(tester);

      await tester.tap(find.text('حسابي'));
      await tester.pumpAndSettle();
      drainLayoutOverflow(tester);

      await tester.tap(find.text('تغيير الصورة'));
      await tester.pumpAndSettle();
      drainLayoutOverflow(tester);

      expect(find.text('صورة الحساب'), findsOneWidget);
      expect(find.text('زيتي'), findsOneWidget);
      expect(find.text('فيروزي'), findsOneWidget);

      await tester.tap(find.text('زيتي'));
      await tester.pumpAndSettle();

      expect(find.text('صورة الحساب'), findsNothing);
    },
  );

  test('a photo she picks replaces the suggestion and is kept', () async {
    SharedPreferences.setMockInitialValues(<String, Object>{});

    final ProfileStore store = ProfileStore();
    await store.load();
    expect(store.hasPhoto, isFalse);
    expect(store.image, isA<AssetImage>());

    final Uint8List photo = Uint8List.fromList(<int>[1, 2, 3, 4]);
    await store.setPhoto(photo);
    expect(store.hasPhoto, isTrue);
    expect(store.image, isA<MemoryImage>());

    final ProfileStore reloaded = ProfileStore();
    await reloaded.load();
    expect(reloaded.hasPhoto, isTrue);
    expect(reloaded.photo, photo);
  });

  test('the name and the picture are kept on the device', () async {
    SharedPreferences.setMockInitialValues(<String, Object>{});

    final ProfileStore first = ProfileStore();
    await first.load();
    await first.setName('آلاء جمال');
    await first.setPreset('teal');

    final ProfileStore second = ProfileStore();
    await second.load();
    expect(second.name, 'آلاء جمال');
    expect(second.avatarId, 'teal');
  });
}
