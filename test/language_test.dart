import 'dart:io';

import 'package:dort_islem/l10n/en.dart';
import 'package:dort_islem/l10n/language.dart';
import 'package:dort_islem/main.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

final _turkish = RegExp('[çğıöşüÇĞİÖŞÜ]');

void main() {
  // Animasyonlar durmadığı için pumpAndSettle yerine süre verilir.
  Future<void> wait(WidgetTester tester) async {
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));
  }

  test('koddaki her Türkçe metnin çevirisi var', () {
    final missing = <String>[];
    final files = Directory('lib')
        .listSync(recursive: true)
        .whereType<File>()
        .where((f) => f.path.endsWith('.dart') && !f.path.contains('l10n'));
    for (final file in files) {
      for (final line in file.readAsLinesSync()) {
        final code = line.trim();
        if (code.startsWith('//') || code.contains('debugPrint(')) continue;
        for (final m in RegExp('"([^"]*)"|\'([^\']*)\'').allMatches(line)) {
          final text = (m[1] ?? m[2])!;
          final translated = line.substring(m.end).startsWith('.tr');
          if ((translated || _turkish.hasMatch(text)) &&
              !english.containsKey(text)) {
            missing.add('${file.path}: $text');
          }
        }
      }
    }
    expect(missing, isEmpty);
  });

  testWidgets('dil ana sayfadan değişir ve testlerde de geçerlidir',
      (tester) async {
    tester.view.physicalSize = const Size(320, 568);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(const MyApp());
    await wait(tester);
    await tester.tap(find.byTooltip('Dil'));
    await wait(tester);
    await tester.tap(find.text('English'));
    await wait(tester);
    await wait(tester);
    expect(language.chosen, AppLanguage.english);

    void expectEnglish(String where) {
      final left = tester
          .widgetList<Text>(find.byType(Text))
          .map((t) => t.data ?? '')
          .where(_turkish.hasMatch);
      expect(left, isEmpty, reason: where);
      expect(tester.takeException(), isNull, reason: where);
    }

    expect(find.text('Hard'), findsOneWidget);
    expectEnglish('menü');
    await tester.tap(find.text('ADDITION '));
    await wait(tester);
    expect(find.text('Question 1 / 10'), findsOneWidget);
    expectEnglish('sorular');
    await tester.pageBack();
    await wait(tester);
    await tester.tap(find.text('Quiz'));
    await wait(tester);
    expectEnglish('quiz');
    await tester.ensureVisible(find.text('True or False'));
    await tester.pump();
    await tester.tap(find.text('True or False'));
    await wait(tester);
    expect(find.text('True'), findsOneWidget);
    expectEnglish('doğru/yanlış');
  });
}
