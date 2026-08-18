import 'package:flutter/material.dart';

class RegistrationStepper extends StatelessWidget {
  final int currentStep; // 1, 2, or 3
  final int totalSteps;

  const RegistrationStepper({
    super.key,
    required this.currentStep,
    this.totalSteps = 3,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: List.generate(totalSteps * 2 - 1, (index) {
        // Even indices = circles, odd indices = connector lines
        if (index.isEven) {
          final step = (index ~/ 2) + 1;
          return _StepCircle(step: step, currentStep: currentStep);
        } else {
          final leftStep = (index ~/ 2) + 1;
          final isCompleted = leftStep < currentStep;
          return Expanded(
            child: Container(
              height: 2,
              color: isCompleted ? const Color(0xFF2E9E5B) : Colors.grey.shade300,
            ),
          );
        }
      }),
    );
  }
}

class _StepCircle extends StatelessWidget {
  final int step;
  final int currentStep;

  const _StepCircle({required this.step, required this.currentStep});

  @override
  Widget build(BuildContext context) {
    final isCompleted = step < currentStep;
    final isCurrent = step == currentStep;

    Color bgColor;
    Widget child;

    if (isCompleted) {
      bgColor = const Color(0xFF2E9E5B); // green
      child = const Icon(Icons.check, color: Colors.white, size: 16);
    } else if (isCurrent) {
      bgColor = const Color(0xFFFF7A1E); // orange
      child = Text(
        '$step',
        style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 14),
      );
    } else {
      bgColor = Colors.grey.shade200;
      child = Text(
        '$step',
        style: TextStyle(color: Colors.grey.shade400, fontWeight: FontWeight.bold, fontSize: 14),
      );
    }

    return Container(
      width: 32,
      height: 32,
      decoration: BoxDecoration(color: bgColor, shape: BoxShape.circle),
      alignment: Alignment.center,
      child: child,
    );
  }
}