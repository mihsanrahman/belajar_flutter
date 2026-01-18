import 'package:chapter2/styleText.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'dart:math';

final randomizer = Random();

class Diceroll extends StatefulWidget {
  const Diceroll({super.key});

  @override
  State<Diceroll> createState() {
    return _DicerollState();
  }
}

class _DicerollState extends State<Diceroll> {
  var currentDiceRoll = 1;

  void rollDice() {
    setState(() {
      currentDiceRoll = randomizer.nextInt(6) + 1;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Image.asset('assets/images/dice-$currentDiceRoll.png', width: 200),
        SizedBox(height: 15),
        TextButton(onPressed: rollDice, child: Styletext("Roll Dice")),
      ],
    );
  }
}
