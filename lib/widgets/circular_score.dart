import 'package:flutter/material.dart';

class CircularScore extends StatelessWidget {
  final int score;

  const CircularScore({super.key, required this.score});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 200,
      height: 200,
      child: Stack(
        alignment: Alignment.center,
        children: [
          CircularProgressIndicator(
            value: score / 100,
            strokeWidth: 12,
          ),
          Text(
            "$score",
            style: const TextStyle(fontSize: 40, fontWeight: FontWeight.bold),
          )
        ],
      ),
    );
  }
}