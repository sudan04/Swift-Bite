import 'package:flutter/material.dart';

class AddMenuField extends StatelessWidget {
  const AddMenuField({
    super.key,
    this.textInputType,
    required this.hintText,
    this.maxLines,
    this.validator,
    required TextEditingController controller,
  }) : _controller = controller;

  final TextInputType? textInputType;
  final String hintText;
  final int? maxLines;
  final String? Function(String?)? validator;
  final TextEditingController _controller;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: _controller,
      validator: validator,
      keyboardType: textInputType,
      decoration: InputDecoration(hintText: hintText),
      maxLines: maxLines,
      style: TextStyle(fontSize: 16),
    );
  }
}
