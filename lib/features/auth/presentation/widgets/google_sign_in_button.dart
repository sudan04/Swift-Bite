import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class GoogleSignInButton extends StatelessWidget {
  const GoogleSignInButton({super.key, this.onTap});

  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 12, horizontal: 16),
      height: 60,
      decoration: BoxDecoration(
        color: Color(0xffEEF2F6),
        border: Border.all(
          color: const Color.fromARGB(255, 175, 148, 148),
          width: 0.6,
        ),
        borderRadius: BorderRadius.circular(15),
      ),
      child: GestureDetector(
        onTap: onTap,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            FaIcon(
              FontAwesomeIcons.google,
              color: const Color.fromARGB(255, 2, 235, 48),
              shadows: [Shadow(offset: Offset(1, 2))],
            ),

            SizedBox(width: 15),

            Text(
              "Continue with Google",
              style: TextStyle(
                fontSize: 22,
                color: Colors.black,
                fontWeight: FontWeight.w400,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
