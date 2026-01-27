import 'package:challenge1/data/questions.dart';
import 'package:challenge1/question_quiz.dart';
import 'package:challenge1/result_screen.dart';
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
  List<String> selectedAnswere = [];
  var activeScreen = 'start-screen';

  // Widget ? activeScreen;

  // @override
  // void initState() {
  //   activeScreen = StartScreen(switchScreen);
  //   super.initState();
  // }

  void switchScreen() {
    setState(() {
      activeScreen = 'questions-screen';
    });
  }

  void chooseAnswere(String answere) {
    selectedAnswere.add(answere);

    if (selectedAnswere.length == questions.length) {
      setState(() {
        selectedAnswere = [];
        activeScreen = 'results-screen';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    Widget screenWidget = StartScreen(switchScreen);


    if (activeScreen == 'questions-screen') {
      screenWidget = QuestionsScreen(onSelectedAnswere: chooseAnswere);
    }
    
    if (activeScreen == 'results-screen') {
      screenWidget = ResultScreen(chosenAnswere: selectedAnswere,);
    }

    // return MaterialApp(home: Scaffold(body: activeScreen()));
    return MaterialApp(
      home: Scaffold(body: Container(child: screenWidget)),
    );
  }
}
