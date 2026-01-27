import 'package:flutter/material.dart';

class AnswereButton extends StatelessWidget {
  const AnswereButton({
    super.key,
    required this.answeretext,
    required this.onTap,
  });

  final String answeretext;
  final void Function() onTap;

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onTap,
      style: ElevatedButton.styleFrom(
        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 40),
        backgroundColor: const Color.fromARGB(255, 21, 61, 205),
        foregroundColor: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadiusGeometry.circular(20),
        ),
      ),
      child: Text(answeretext),
    );
  }
}
