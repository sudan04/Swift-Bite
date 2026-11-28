import 'package:flutter/material.dart';
import 'package:swift_bite/core/theme/app_palette.dart';

class AuthField extends StatelessWidget {
  const AuthField({
    super.key,
    required this.emailController,
    required this.labelText,
    required this.hintText,
    this.obscuredText = false,
    required this.validator,
    this.textInputType,
  });

  final TextEditingController emailController;
  final String labelText;
  final String hintText;
  final bool obscuredText;
  final String? Function(String?)? validator;
  final TextInputType? textInputType;

  @override
  Widget build(BuildContext context) {
    final palette = AppPalette.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          labelText,
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: palette.textSecondary,
          ),
        ),
        TextFormField(
          validator: validator,
          controller: emailController,
          obscureText: obscuredText,
          decoration: InputDecoration(
            hint: Text(
              hintText,
              style: TextStyle(fontSize: 18, color: palette.textMuted),
            ),
          ),
          keyboardType: textInputType ?? TextInputType.text,
          style: TextStyle(fontSize: 18),
        ),
      ],
    );
  }
}
