import 'package:chapter2/diceRoll.dart';
import 'package:chapter2/styleText.dart';
import 'package:flutter/material.dart';

const begin = Alignment.topLeft;
const end = Alignment.bottomRight;

class GradientContainer extends StatelessWidget {
  GradientContainer(this.firstColor, this.secondColor, {super.key});

  final Color firstColor;
  final Color secondColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [firstColor, secondColor],
          begin: begin,
          end: end,
        ),
      ),
      child: Center(child: Diceroll()),
    );
  }
}
