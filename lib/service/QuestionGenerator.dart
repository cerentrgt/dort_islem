import 'dart:math';

import 'package:dort_islem/models/questionModel.dart';
import 'package:dort_islem/service/Level.dart';
import '../l10n/language.dart';

class _Problem {
  final String text;
  final int answer;

  const _Problem(this.text, this.answer);
}

/// Soruları internet veya veritabanı olmadan, rastgele üretir.
class QuestionGenerator {
  static const int questionCount = 10;
  static const int optionCount = 4;

  final Level level;
  final Random _random;

  /// Seviye verilmezse ana sayfada seçilen kullanılır.
  QuestionGenerator({Level? level, Random? random})
      : level = level ?? selectedLevel.value,
        _random = random ?? Random();

  List<QuestionModel> toplama() => _multipleChoice(_add);

  List<QuestionModel> cikarma() => _multipleChoice(_subtract);

  List<QuestionModel> carpma() => _multipleChoice(_multiply);

  List<QuestionModel> bolme() => _multipleChoice(_divide);

  /// Dört işlemden karışık çoktan seçmeli sorular.
  List<QuestionModel> karisik() => _multipleChoice(_any);

  List<QuestionModel> dogruYanlis() {
    return _build(_any, (problem) {
      final isTrue = _random.nextBool();
      final shown =
          isTrue ? problem.answer : _wrongAnswers(problem.answer, 1).single;
      return MapEntry('${problem.text} = $shown', {
        'Doğru'.tr: isTrue,
        'Yanlış'.tr: !isTrue,
      });
    });
  }

  List<QuestionModel> _multipleChoice(
    _Problem Function() next,
  ) {
    return _build(next, (problem) {
      final answers = [
        problem.answer,
        ..._wrongAnswers(problem.answer, optionCount - 1),
      ]..shuffle(_random);
      return MapEntry('${problem.text} = ?', {
        for (final answer in answers) '$answer': answer == problem.answer,
      });
    });
  }

  /// Aynı işlem bir testte iki kez sorulmaz.
  List<QuestionModel> _build(
    _Problem Function() next,
    MapEntry<String, Map<String, bool>> Function(_Problem) toQuestion,
  ) {
    final problems = <String, _Problem>{};
    while (problems.length < questionCount) {
      final problem = next();
      problems[problem.text] = problem;
    }
    return [
      for (final problem in problems.values)
        () {
          final question = toQuestion(problem);
          return QuestionModel(
            id: problem.text,
            title: question.key,
            options: question.value,
          );
        }(),
    ];
  }

  /// Doğru cevaba yakın, negatif olmayan, birbirinden farklı yanlış cevaplar.
  List<int> _wrongAnswers(int answer, int count) {
    final candidates = [
      for (var value = max(0, answer - 5); value <= answer + 5; value++)
        if (value != answer) value,
    ]..shuffle(_random);
    return candidates.take(count).toList();
  }

  int _between(int low, int high) => low + _random.nextInt(high - low + 1);

  _Problem _add() {
    final a = _between(level.addMin, level.addMax);
    final b = _between(level.addMin, level.addMax);
    return _Problem('$a + $b', a + b);
  }

  _Problem _subtract() {
    final a = _between(level.addMin, level.addMax);
    final b = _between(level.addMin, a);
    return _Problem('$a - $b', a - b);
  }

  _Problem _multiply() {
    final a = _between(level.factorMin, level.factorMax);
    final b = _between(level.factorMin, level.factorMax);
    return _Problem('$a x $b', a * b);
  }

  _Problem _divide() {
    final divisor = _between(level.factorMin, level.factorMax);
    final quotient = _between(level.factorMin, level.factorMax);
    return _Problem('${divisor * quotient} ÷ $divisor', quotient);
  }

  _Problem _any() =>
      [_add, _subtract, _multiply, _divide][_random.nextInt(4)]();
}
