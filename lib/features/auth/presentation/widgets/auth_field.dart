import 'package:flutter/material.dart';

class AuthField extends StatelessWidget {
  const AuthField({
    super.key,
    required this.emailController,
    required this.labelText,
    required this.hintText,
    this.obscuredText = false,
    required this.validator,
  });

  final TextEditingController emailController;
  final String labelText;
  final String hintText;
  final bool obscuredText;
  final String? Function(String?)? validator; 

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          labelText,
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Color(0xff8390A2),
          ),
        ),
        TextFormField(
          validator: validator,
          controller: emailController,
          obscureText: obscuredText,
          decoration: InputDecoration(
            hint: Text(
              hintText,
              style: TextStyle(fontSize: 18, color: Color(0xff94A3B8)),
            ),
          ),
          style: TextStyle(fontSize: 18),
        ),
      ],
    );
  }
}
