import 'package:flutter/material.dart';
import '../../l10n/language.dart';

class QuizPageBody extends StatelessWidget {
  const QuizPageBody(
      {super.key,
      required this.question,
      required this.indexAction,
      required this.totalQuestion});

  final String question;
  final int indexAction;
  final int totalQuestion;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFF0CCBBB),
              Color(0xFF0CCCCC),
              Color(0xFF0BBBBB),
              Color(0xFF0AAAAA),
            ]),
      ),
      child: Column(
        children: [
          Text(
            'Soru {n} / {total}'
                .trWith({'n': indexAction + 1, 'total': totalQuestion}),
            style: const TextStyle(fontSize: 18, color: Colors.white),
          ),
          const SizedBox(height: 12),
          // Uzun sorular satıra bölünmek yerine küçülür.
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              question,
              style: const TextStyle(
                fontSize: 40,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
