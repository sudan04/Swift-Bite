import 'package:flutter/material.dart';
import 'package:swift_bite/core/theme/app_palette.dart';

class OnboardingNextButton extends StatelessWidget {
  const OnboardingNextButton({
    super.key,
    this.isGetStartedButton = false,
    this.onTap,
  });
  final VoidCallback? onTap;

  final bool isGetStartedButton;

  @override
  Widget build(BuildContext context) {
    final p = AppPalette.of(context);
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          height: 52,
          padding: EdgeInsets.symmetric(vertical: 8, horizontal: 20),
          decoration: BoxDecoration(
            color: p.brandOrange,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            mainAxisSize: MainAxisSize.max,
            children: [
              Text(
                isGetStartedButton ? "Get started" : "Next",
                style: TextStyle(
                  color: const Color(0xFF1E293B),
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),

              if (!isGetStartedButton) ...[
                SizedBox(width: 8),

                Icon(Icons.arrow_forward, color: const Color(0xFF1E293B)),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
