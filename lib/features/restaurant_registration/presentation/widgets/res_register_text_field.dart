import 'package:flutter/material.dart';

class ResRegisterTextField extends StatelessWidget {
  const ResRegisterTextField({
    super.key,
    this.textInputType,
    required this.hintText,
    required this.onChanged,
    this.maxLines,
    this.validator,
    this.initialValue,
  });
  
  final void Function(String) onChanged;
  final TextInputType? textInputType;
  final String hintText;
  final int? maxLines;
  final String? Function(String?)? validator;
  final String? initialValue;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      initialValue: initialValue,
      validator: validator,
      onChanged: onChanged,
      keyboardType: textInputType,
      decoration: InputDecoration(hintText: hintText),
      maxLines: maxLines,
      style: TextStyle(fontSize: 18),
    );
  }
}
