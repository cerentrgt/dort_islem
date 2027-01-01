import 'package:dort_islem/main.dart';
import 'package:dort_islem/screens/QuizPage/NextButton.dart';
import 'package:dort_islem/service/Level.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  setUp(() => selectedLevel.value = Level.kolay);

  // Animasyonlar durmadığı için pumpAndSettle yerine süre verilir.
  Future<void> wait(WidgetTester tester) async {
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));
  }

  testWidgets('uygulama girişsiz açılır ve seçilen seviyede soru sorar',
      (tester) async {
    await tester.pumpWidget(const MyApp());
    await wait(tester);
    expect(find.text('Profil'), findsNothing);

    await tester.tap(find.text('Zor'));
    await wait(tester);
    expect(selectedLevel.value, Level.zor);

    await tester.tap(find.text('TOPLAMA '));
    await wait(tester);
    expect(find.byType(NextButton), findsOneWidget);
    final title = tester.widget<Text>(find.textContaining(' + ')).data!;
    expect(int.parse(title.split(' ').first), greaterThanOrEqualTo(10));
  });

  testWidgets('küçük telefonda iki sekme de taşmaz', (tester) async {
    tester.view.physicalSize = const Size(320, 568);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(const MyApp());
    await wait(tester);
    await tester.tap(find.text('Quiz'));
    await wait(tester);
    expect(find.text('Zor'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
