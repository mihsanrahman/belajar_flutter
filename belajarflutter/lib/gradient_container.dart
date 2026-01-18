import 'package:belajarflutter/dice_roller.dart';
import 'package:belajarflutter/styled_text.dart';
import 'package:flutter/material.dart';

var startAlignment = Alignment.topLeft;
var endAlignment = Alignment.bottomRight;

class GradientContainer extends StatelessWidget {
  GradientContainer(this.colors, {super.key});
  // GradientContainer(this.firstColor, this.secondColor, {super.key});
  // var color = [Colors.yellow, Colors.blue];
  // var firstColor = Colors.yellow;
  // var secondColor = Colors.blue;
  final List<Color> colors;
  

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: colors,
          begin: startAlignment,
          end: endAlignment,
        ),
      ),
      child: Center(
        child: DiceRoller()
      ),
    );
  }
}
