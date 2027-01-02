import 'package:dort_islem/service/Level.dart';
import 'package:dort_islem/service/QuestionGenerator.dart';
import 'package:dort_islem/service/Records.dart';
import 'package:flutter/material.dart';
import '../l10n/language.dart';

class Stars extends StatelessWidget {
  const Stars({super.key, required this.count, this.size = 18});

  final int count;
  final double size;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: '{n} yıldız'.trWith({'n': count}),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          for (var i = 0; i < 3; i++)
            Icon(
              i < count ? Icons.star : Icons.star_border,
              size: size,
              color: i < count ? Colors.amber : Colors.white70,
            ),
        ],
      ),
    );
  }
}

/// Menü düğmesinin yazısı; altında seçili seviyedeki yıldızlar durur.
class QuizButtonLabel extends StatelessWidget {
  const QuizButtonLabel({super.key, required this.text, required this.quizId});

  final String text;
  final String quizId;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          text,
          style: const TextStyle(
              fontStyle: FontStyle.italic, fontSize: 16, color: Colors.white),
        ),
        AnimatedBuilder(
          animation: Listenable.merge([records, selectedLevel]),
          builder: (context, _) => Stars(
            count: starsFor(records.best(quizId, selectedLevel.value),
                QuestionGenerator.questionCount),
          ),
        ),
      ],
    );
  }
}
