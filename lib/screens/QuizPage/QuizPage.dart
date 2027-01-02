import 'package:dort_islem/models/questionModel.dart';
import 'package:dort_islem/screens/QuizPage/OptionCard.dart';
import 'package:dort_islem/service/Level.dart';
import 'package:dort_islem/service/QuestionGenerator.dart';
import 'package:dort_islem/service/Records.dart';
import 'package:flutter/material.dart';

import '../../colors.dart';
import 'NextButton.dart';
import 'QuizPageBody.dart';
import 'ResultBox.dart';
import '../../l10n/language.dart';

/// Bütün testlerin ortak ekranı; hangi soruların geleceğini
/// [createQuestions] belirler.
class QuizPage extends StatefulWidget {
  const QuizPage(
      {super.key, required this.quizId, required this.createQuestions});

  /// Rekorun saklandığı ad.
  final String quizId;

  final List<QuestionModel> Function(QuestionGenerator) createQuestions;

  @override
  State<QuizPage> createState() => _QuizPageState();
}

class _QuizPageState extends State<QuizPage> {
  late List<QuestionModel> _questions;
  int _index = 0;
  int _score = 0;
  String? _selected;

  @override
  void initState() {
    super.initState();
    _questions = widget.createQuestions(QuestionGenerator());
  }

  void _nextQuestion() {
    if (_selected == null) {
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(SnackBar(
          behavior: SnackBarBehavior.floating,
          duration: Duration(seconds: 2),
          content: Text("Önce bir cevap seç".tr),
        ));
    } else if (_index == _questions.length - 1) {
      final level = selectedLevel.value;
      final isRecord = records.submit(widget.quizId, level, _score);
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (context) => ResultBox(
          result: _score,
          best: records.best(widget.quizId, level),
          isRecord: isRecord,
          onPressed: _startOver,
          questionLength: _questions.length,
        ),
      );
    } else {
      setState(() {
        _index++;
        _selected = null;
      });
    }
  }

  void _select(String option) {
    if (_selected != null) return;
    setState(() {
      _selected = option;
      if (_questions[_index].options[option]!) _score++;
    });
  }

  void _startOver() {
    setState(() {
      _questions = widget.createQuestions(QuestionGenerator());
      _index = 0;
      _score = 0;
      _selected = null;
    });
    Navigator.pop(context);
  }

  /// Cevaptan sonra doğru şık yeşil, seçilen yanlış şık kırmızı olur.
  Color _colorOf(String option, bool isCorrect) {
    if (_selected == null) return natural;
    if (isCorrect) return correct;
    return option == _selected ? incorrect : natural;
  }

  @override
  Widget build(BuildContext context) {
    final question = _questions[_index];
    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: AppBar(
        title: Text("SORULAR".tr),
        backgroundColor: backgroundColor,
        shadowColor: Colors.transparent,
        actions: [
          Center(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Text(
                'Skor {n}'.trWith({'n': _score}),
                style: const TextStyle(fontSize: 20),
              ),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        // Alttaki düğme son şıkkın üstüne binmesin.
        padding: const EdgeInsets.fromLTRB(10, 0, 10, 90),
        child: Column(
          children: [
            QuizPageBody(
              question: question.title,
              indexAction: _index,
              totalQuestion: _questions.length,
            ),
            const Divider(color: natural),
            const SizedBox(height: 25),
            for (final option in question.options.entries)
              GestureDetector(
                onTap: () => _select(option.key),
                child: OptionCard(
                  option: option.key,
                  color: _colorOf(option.key, option.value),
                ),
              ),
          ],
        ),
      ),
      floatingActionButton: GestureDetector(
        onTap: _nextQuestion,
        child: const Padding(
          padding: EdgeInsets.symmetric(horizontal: 10.0),
          child: NextButton(),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }
}
