import 'package:flutter/material.dart';
import 'package:percent_indicator/percent_indicator.dart';

class ProgressLine extends StatelessWidget {
  const ProgressLine({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 10,
      width: MediaQuery.widthOf(context) * 0.5,
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(30)),
      child: LinearPercentIndicator(
        // restartAnimation: true,
        barRadius: Radius.circular(30),
        animation: true,
        percent: 1,
        animationDuration: 1000,
        lineHeight: 10,
        progressColor: Colors.white,
        backgroundColor: Colors.white24,
      ),
    );
  }
}
