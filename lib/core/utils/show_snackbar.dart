import 'package:flutter/material.dart';
import 'package:swift_bite/core/theme/app_palette.dart';

void showSnackbar(
  BuildContext context,
  String content, {
  bool isError = false,
}) {
  final palette = AppPalette.of(context);
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(
      SnackBar(
        content: Text(
          content,
          style: TextStyle(color: isError ? palette.brandRed : null),
        ),
      ),
    );
}
