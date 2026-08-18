import 'package:flutter/material.dart';

void showSnackbar(
  BuildContext context,
  String content, {
  bool isError = false,
}) {
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(
      SnackBar(
        content: Text(
          content,
          style: TextStyle(color: isError ? Colors.red : null),
        ),
      ),
    );
}
