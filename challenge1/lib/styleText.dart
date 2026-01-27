import 'package:flutter/material.dart';

class Styletext extends StatelessWidget {
  Styletext(this.text, {super.key});
  String text;

  @override
  Widget build(Object context) {
    return Text(
      text,
      style: TextStyle(color: Colors.white, fontSize: 20),
      textAlign: TextAlign.center,
    );
  }
}
