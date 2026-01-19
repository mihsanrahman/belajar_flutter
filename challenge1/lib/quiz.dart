import 'package:challenge1/question_quiz.dart';
import 'package:challenge1/startScreen.dart';
import 'package:flutter/material.dart';

class Quiz extends StatefulWidget {
  const Quiz({super.key});

  @override
  State<Quiz> createState() {
    return _QuizState();
  }
}

class _QuizState extends State<Quiz> {
  Widget activeScreen = const StartScreen();

  void switchScreen() {
    setState(() {
      activeScreen = QuestionsScreen();
    });
  }

  @override
  Widget build(BuildContext context) {
    // return MaterialApp(home: Scaffold(body: activeScreen()));
    return MaterialApp(
      home: Scaffold(body: Container(child: activeScreen)),
    );
  }
}
