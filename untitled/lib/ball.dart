import 'package:flutter/material.dart';

class Ball extends StatelessWidget {
  final ballX;
  final ballY;

  Ball({required this.ballY, required this.ballX});

  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment(ballX, ballY),
      child: Container(
        height: 15,
        width: 15,
        decoration: BoxDecoration(
          color: Colors.deepPurple,
          shape: BoxShape.circle,
        ),
      ),
    );
  }
}
