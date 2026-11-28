import 'package:flutter/material.dart';
import 'package:swift_bite/core/theme/app_palette.dart';

class AuthButton extends StatelessWidget {
  const AuthButton({
    super.key,
    this.onTap,
    required this.title,
    this.isAuthLoading = false,
  });

  final VoidCallback? onTap;
  final String title;
  final bool isAuthLoading;

  @override
  Widget build(BuildContext context) {
    final AppPalette p = AppPalette.of(context);

    return GestureDetector(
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
            if (isAuthLoading) ...[
              ScaffoldMessenger(child: CircularProgressIndicator()),
            ] else ...[
              Text(
                title,
                style: TextStyle(
                  color: const Color(0xFF1E293B),
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
