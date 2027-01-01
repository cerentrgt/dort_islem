import 'dart:math';

import 'package:dort_islem/models/questionModel.dart';
import 'package:dort_islem/service/Level.dart';
import 'package:dort_islem/service/QuestionGenerator.dart';
import 'package:flutter_test/flutter_test.dart';

int solve(String text) {
  final parts = text.split(' ');
  final a = int.parse(parts[0]);
  final b = int.parse(parts[2]);
  switch (parts[1]) {
    case '+':
      return a + b;
    case '-':
      return a - b;
    case 'x':
      return a * b;
    case '÷':
      expect(a % b, 0, reason: text);
      return a ~/ b;
  }
  throw ArgumentError(text);
}

void main() {
  void checkChoices(List<QuestionModel> questions) {
    expect(questions.length, QuestionGenerator.questionCount);
    expect(questions.map((q) => q.title).toSet().length, questions.length);
    for (final q in questions) {
      final options = q.options;
      expect(options.length, QuestionGenerator.optionCount, reason: q.title);
      final right = options.keys.where((k) => options[k]!);
      expect(right, ['${solve(q.title)}'], reason: q.title);
      expect(options.keys.every((k) => int.parse(k) >= 0), isTrue);
    }
  }

  test('çoktan seçmeli soruların tek ve doğru bir cevabı var', () {
    for (var seed = 0; seed < 300; seed++) {
      final generator = QuestionGenerator(
          level: Level.values[seed % 3], random: Random(seed));
      checkChoices(generator.toplama());
      checkChoices(generator.cikarma());
      checkChoices(generator.carpma());
      checkChoices(generator.bolme());
      checkChoices(generator.karisik());
    }
  });

  test('sayılar seçilen seviyenin aralığında', () {
    for (final level in Level.values) {
      for (var seed = 0; seed < 100; seed++) {
        final generator = QuestionGenerator(level: level, random: Random(seed));
        for (final q in generator.toplama()) {
          final parts = q.title.split(' ');
          for (final n in [int.parse(parts[0]), int.parse(parts[2])]) {
            expect(n, inInclusiveRange(level.addMin, level.addMax));
          }
        }
        for (final q in generator.carpma()) {
          final parts = q.title.split(' ');
          for (final n in [int.parse(parts[0]), int.parse(parts[2])]) {
            expect(n, inInclusiveRange(level.factorMin, level.factorMax));
          }
        }
      }
    }
  });

  test('doğru/yanlış sorularında işaretli cevap gerçekten doğru', () {
    for (var seed = 0; seed < 300; seed++) {
      final questions =
          QuestionGenerator(level: Level.values[seed % 3], random: Random(seed))
              .dogruYanlis();
      expect(questions.length, QuestionGenerator.questionCount);
      for (final q in questions) {
        final sides = q.title.split(' = ');
        final isTrue = solve(sides[0]) == int.parse(sides[1]);
        expect(q.options, {'Doğru': isTrue, 'Yanlış': !isTrue},
            reason: q.title);
      }
    }
  });
}
