import 'package:dort_islem/screens/QuizPage/QuizHome/QuizHome.dart';
import 'package:dort_islem/screens/homePage/MyHomePage/homePage/myHomePage.dart';
import 'package:flutter/material.dart';
import '../../../../l10n/language.dart';

class myHome extends StatefulWidget {
  const myHome({super.key});

  @override
  State<myHome> createState() => _myHomeState();
}

class _myHomeState extends State<myHome> {
  int _currentIndex = 0;
  List<Widget> body = [
    const myHomePage(),
    const QuizHome(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: body[_currentIndex],
      ),
      bottomNavigationBar: BottomNavigationBar(
        selectedItemColor: Colors.lightBlue[200],
        unselectedItemColor: Colors.cyan[900],
        backgroundColor: Colors.white60,
        currentIndex: _currentIndex,
        type: BottomNavigationBarType.fixed,
        onTap: (int newIndex) {
          setState(() {
            _currentIndex = newIndex;
          });
        },
        items: [
          BottomNavigationBarItem(
              label: "Sorular".tr,
              icon: Icon(Icons.question_mark),
              backgroundColor: Colors.red),
          BottomNavigationBarItem(
              label: "Quiz",
              icon: Icon(Icons.quiz),
              backgroundColor: Colors.yellow),
        ],
      ),
    );
  }
}
