import 'package:challenge1/answere_button.dart';
import 'package:challenge1/data/questions.dart';
import 'package:challenge1/styleText.dart';
import 'package:flutter/material.dart';

class QuestionsScreen extends StatefulWidget {
  const QuestionsScreen({super.key, required this.onSelectedAnswere});

  final void Function(String answere) onSelectedAnswere;

  @override
  State<QuestionsScreen> createState() {
    return _QuistionsScreenState();
  }
}

class _QuistionsScreenState extends State<QuestionsScreen> {
  var currentQuestionsIndex = 0;

  void answereQuestion(String selectedAnswere) {
    widget.onSelectedAnswere(selectedAnswere);
    //currentQuestionsIndex = currentQuestionsIndex + 1;
    setState(() {
      currentQuestionsIndex++;
    });
  }

  @override
  Widget build(context) {
    final currentQuestions = questions[currentQuestionsIndex];

    return Container(
      color: Colors.purple,
      width: double.infinity,
      child: Container(
        margin: const EdgeInsets.all(40),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Styletext(currentQuestions.text),
            const SizedBox(height: 30),
            ...currentQuestions.getShuffleAnswere().map((answere) {
              return AnswereButton(
                answeretext: answere,
                onTap: () {
                  answereQuestion(answere);
                },
              );
            }),
          ],
        ),
      ),
    );
  }
}
