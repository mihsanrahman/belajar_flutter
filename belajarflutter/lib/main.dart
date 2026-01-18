import 'package:belajarflutter/gradient_container.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(
    MaterialApp(
      home: Scaffold(body: GradientContainer([Colors.yellow, Colors.blue])),
    ),
  );
}
