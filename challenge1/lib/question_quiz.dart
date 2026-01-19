import 'package:flutter/material.dart';

class QuestionsScreen extends StatefulWidget {
  const QuestionsScreen({super.key});

  @override
  State<QuestionsScreen> createState() {
    return _QuistionsScreenState();
  }
}

class _QuistionsScreenState extends State<QuestionsScreen> {
  @override
  Widget build(Object context) {
    return Text('question screen');
  }
}
