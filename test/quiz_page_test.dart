import 'package:dort_islem/colors.dart';
import 'package:dort_islem/main.dart';
import 'package:dort_islem/models/questionModel.dart';
import 'package:dort_islem/screens/QuizPage/NextButton.dart';
import 'package:dort_islem/screens/QuizPage/OptionCard.dart';
import 'package:dort_islem/screens/QuizPage/QuizPage.dart';
import 'package:dort_islem/screens/QuizPage/ResultBox.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  // Animasyonlar durmadığı için pumpAndSettle yerine süre verilir.
  Future<void> wait(WidgetTester tester) async {
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));
  }

  List<QuestionModel> two() => [
        for (final title in ['1 + 1 = ?', '2 + 0 = ?'])
          QuestionModel(
              id: title,
              title: title,
              options: {'1': false, '2': true, '3': false}),
      ];

  Color colorOf(WidgetTester tester, String option) => tester
      .widgetList<OptionCard>(find.byType(OptionCard))
      .firstWhere((card) => card.option == option)
      .color;

  Future<void> next(WidgetTester tester) async {
    await tester.tap(find.byType(NextButton));
    await wait(tester);
  }

  testWidgets('cevap vermeden ilerlenemez, son soruda da bitirilemez',
      (tester) async {
    await tester.pumpWidget(MaterialApp(
        home: QuizPage(quizId: 'deneme', createQuestions: (_) => two())));
    await next(tester);
    expect(find.text('1 + 1 = ?'), findsOneWidget);
    expect(find.text('Önce bir cevap seç'), findsOneWidget);
    await tester.pump(const Duration(seconds: 3));
    await wait(tester);

    await tester.tap(find.text('2'));
    await tester.pump();
    await next(tester);
    expect(find.text('2 + 0 = ?'), findsOneWidget);
    await next(tester);
    expect(find.byType(ResultBox), findsNothing);
    await tester.pump(const Duration(seconds: 3));
    await wait(tester);

    await tester.tap(find.text('2'));
    await tester.pump();
    await next(tester);
    expect(find.text('2/2'), findsOneWidget);
  });

  testWidgets('yalnızca seçilen yanlış kırmızı olur, cevap değiştirilemez',
      (tester) async {
    await tester.pumpWidget(MaterialApp(
        home: QuizPage(quizId: 'deneme', createQuestions: (_) => two())));
    await tester.tap(find.text('3'));
    await tester.pump();
    expect(colorOf(tester, '3'), incorrect);
    expect(colorOf(tester, '2'), correct);
    expect(colorOf(tester, '1'), natural);
    await tester.tap(find.text('2'));
    await tester.pump();
    expect(find.text('Skor 0'), findsOneWidget);
  });

  testWidgets('çarpım tablosundan dönünce sayfa birikmez', (tester) async {
    tester.view.physicalSize = const Size(400, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(const MyApp());
    await wait(tester);
    final navigator = tester.state<NavigatorState>(find.byType(Navigator));
    await tester.ensureVisible(find.text('ÇARPIM TABLOSU '));
    await tester.tap(find.text('ÇARPIM TABLOSU '));
    await wait(tester);
    await tester.tap(find.text('7'));
    await wait(tester);
    expect(find.text('7 * 5 = 35'), findsOneWidget);
    await tester.tap(find.byIcon(Icons.arrow_back_ios_new));
    await wait(tester);
    await tester.ensureVisible(find.text('Geri Dön'));
    await tester.tap(find.text('Geri Dön'));
    await wait(tester);
    expect(find.text('TOPLAMA '), findsOneWidget);
    expect(navigator.canPop(), isFalse);
  });

  testWidgets('sonuçtaki Ana Menü ilk sayfaya döner', (tester) async {
    await tester.pumpWidget(const MyApp());
    await wait(tester);
    final navigator = tester.state<NavigatorState>(find.byType(Navigator));
    navigator.push(MaterialPageRoute(
        builder: (_) =>
            QuizPage(quizId: 'deneme', createQuestions: (_) => [two().first])));
    await wait(tester);
    await tester.tap(find.text('2'));
    await tester.pump();
    await next(tester);
    await tester.tap(find.text('Ana Menü'));
    await wait(tester);
    expect(find.text('TOPLAMA '), findsOneWidget);
    expect(navigator.canPop(), isFalse);
  });
}
