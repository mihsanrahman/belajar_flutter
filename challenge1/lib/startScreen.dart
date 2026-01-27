import 'package:challenge1/styleText.dart';
import 'package:flutter/material.dart';

class StartScreen extends StatelessWidget {
  const StartScreen(this.startQuiz, {super.key});

  final void Function() startQuiz;

  @override
  Widget build(Object context) {
    return Container(
      decoration: BoxDecoration(color: Colors.deepPurple),
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.asset(
              'assets/images/quiz-logo.png',
              width: 300,
              color: Colors.red,
            ),
            // Opacity(
            //   opacity: 0.5,
            //   child: Image.asset('assets/images/quiz-logo.png', width: 300),
            // ),
            const SizedBox(height: 30),
            Styletext('Learn Flutter in the fun way!'),
            const SizedBox(height: 30),
            OutlinedButton.icon(
              onPressed: () {
                startQuiz();
              },
              style: OutlinedButton.styleFrom(foregroundColor: Colors.white),
              icon: Icon(Icons.arrow_right_alt),
              label: Styletext('Start Quiz'),
            ),
          ],
        ),
      ),
    );
  }
}
