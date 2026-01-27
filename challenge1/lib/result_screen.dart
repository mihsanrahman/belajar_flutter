import 'package:challenge1/data/questions.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

class ResultScreen extends StatelessWidget {
  const ResultScreen({super.key, required this.chosenAnswere});

  final List<String> chosenAnswere;

  List<Map<String, Object>> getSummaryData() {
    final List<Map<String, Object>> Summary = [];

    for (var i = 0; i < chosenAnswere.length; i++ ) {
      Summary.add({
        'question_index': 1,
        'questions': questions[i].text,
        'correct_answere': questions[i].answere[0],
        'user_answere': chosenAnswere[i]
      });
    } return Summary;
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: Container(
        margin: EdgeInsets.all(40),
        child: Column(
          children: [
            Text('Kamu menjawab X dari Y pertanyaan yang benar!'),
            const SizedBox(height: 20),
            Text('Daftar jawaban dan pertanyaan'),
            const SizedBox(height: 20),
            TextButton(onPressed: () {}, child: Text('Ulangi Kuis!')),
          ],
        ),
      ),
    );
  }
}
