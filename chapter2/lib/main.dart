import 'package:chapter2/gradientContainer.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(
    MaterialApp(
      home: Scaffold(body: GradientContainer(Colors.yellow, Colors.blue)),
    ),
  );
}
