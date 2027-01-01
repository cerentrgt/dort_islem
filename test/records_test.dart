import 'package:dort_islem/main.dart';
import 'package:dort_islem/models/questionModel.dart';
import 'package:dort_islem/screens/QuizPage/NextButton.dart';
import 'package:dort_islem/screens/QuizPage/QuizPage.dart';
import 'package:dort_islem/service/Level.dart';
import 'package:dort_islem/service/Records.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    await records.load();
  });

  test('yıldız sınırları', () {
    expect([0, 4, 5, 7, 8, 9, 10].map((s) => starsFor(s, 10)),
        [0, 0, 1, 1, 2, 2, 3]);
  });

  test('yalnızca daha iyi skor saklanır, seviyeler ayrıdır', () {
    expect(records.submit('toplama', Level.kolay, 0), isFalse);
    expect(records.submit('toplama', Level.kolay, 7), isTrue);
    expect(records.submit('toplama', Level.kolay, 7), isFalse);
    expect(records.submit('toplama', Level.kolay, 5), isFalse);
    expect(records.best('toplama', Level.kolay), 7);
    expect(records.best('toplama', Level.zor), 0);
    expect(records.best('bolme', Level.kolay), 0);
  });

  test('rekor ve seviye uygulama yeniden açılınca hatırlanır', () async {
    records.submit('carpma', Level.zor, 9);
    selectedLevel.value = Level.zor;
    await pumpEventQueue();

    final reopened = Records();
    await reopened.load();
    expect(reopened.best('carpma', Level.zor), 9);
    expect(selectedLevel.value, Level.zor);
  });

  testWidgets('sonuçta rekor, menüde yıldız görünür', (tester) async {
    Future<void> wait() async {
      await tester.pump();
      await tester.pump(const Duration(seconds: 1));
    }

    Future<void> answer(String option) async {
      await tester.tap(find.text(option));
      await tester.pump();
      await tester.tap(find.byType(NextButton));
      await wait();
    }

    tester.view.physicalSize = const Size(450, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(const MyApp());
    await wait();
    expect(find.byIcon(Icons.star), findsNothing);

    tester.state<NavigatorState>(find.byType(Navigator)).push(
          MaterialPageRoute(
            builder: (_) => QuizPage(
              quizId: 'toplama',
              createQuestions: (_) => [
                for (var i = 0; i < 10; i++)
                  QuestionModel(
                      id: '$i',
                      title: '1 + 1 = ?',
                      options: {'2': true, '3': false}),
              ],
            ),
          ),
        );
    await wait();
    for (var i = 0; i < 10; i++) {
      await answer('2');
    }
    expect(find.text('Yeni rekor!'), findsOneWidget);

    await tester.tap(find.text('Baştan Başla '));
    await wait();
    for (var i = 0; i < 10; i++) {
      await answer(i < 8 ? '2' : '3');
    }
    expect(find.text('En iyi: 10/10'), findsOneWidget);

    await tester.tap(find.text('Ana Menü'));
    await wait();
    expect(find.byIcon(Icons.star), findsNWidgets(3));
    await tester.tap(find.text('Zor'));
    await wait();
    expect(find.byIcon(Icons.star), findsNothing);
  });
}
