import 'dart:io';

import 'package:image_picker/image_picker.dart';

Future<File?> pickImage() async {
  try {
    final xFile = await ImagePicker().pickImage(
      source: ImageSource.gallery,
    );

    print("xFile: $xFile");

    if (xFile != null) {
      print("Path: ${xFile.path}");
      return File(xFile.path);
    }

    return null;
  } catch (e, stackTrace) {
    print("Image picker error: $e");
    print(stackTrace);
    return null;
  }
}