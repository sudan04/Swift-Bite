import 'package:flutter/material.dart';
import 'package:swift_bite/core/theme/app_palette.dart';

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
    final palette = AppPalette.of(context);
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
              color: isCompleted ? palette.brandGreen : palette.borderStrong,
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
    final palette = AppPalette.of(context);
    final isCompleted = step < currentStep;
    final isCurrent = step == currentStep;

    Color bgColor;
    Widget child;

    if (isCompleted) {
      bgColor = palette.brandGreen;
      child = const Icon(Icons.check, color: Color(0xFF1E293B), size: 16);
    } else if (isCurrent) {
      bgColor = palette.brandOrange;
      child = Text(
        '$step',
        style: const TextStyle(
          color: Color(0xFF1E293B),
          fontWeight: FontWeight.bold,
          fontSize: 14,
        ),
      );
    } else {
      bgColor = palette.surface1;
      child = Text(
        '$step',
        style: TextStyle(
          color: palette.textMuted,
          fontWeight: FontWeight.bold,
          fontSize: 14,
        ),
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
