import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:swift_bite/core/theme/app_palette.dart';

class GoogleSignInButton extends StatelessWidget {
  const GoogleSignInButton({super.key, this.onTap});

  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final palette = AppPalette.of(context);
    return Container(
      padding: EdgeInsets.symmetric(vertical: 10, horizontal: 16),
      height: 52,
      decoration: BoxDecoration(
        color: palette.surface2,
        border: Border.all(color: palette.borderStrong, width: 0.6),
        borderRadius: BorderRadius.circular(15),
      ),
      child: GestureDetector(
        onTap: onTap,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            FaIcon(
              FontAwesomeIcons.google,
              size: 20,
              color: const Color.fromARGB(255, 2, 235, 48),
              shadows: [Shadow(offset: Offset(1, 2))],
            ),

            SizedBox(width: 12),

            Text(
              "Continue with Google",
              style: TextStyle(
                fontSize: 16,
                color: palette.textPrimary,
                fontWeight: FontWeight.w400,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
