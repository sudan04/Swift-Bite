import 'dart:io';

import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:line_icons/line_icons.dart';
import 'package:swift_bite/core/utils/pick_image.dart';

class MenuItemPhotoUploadBox extends StatefulWidget {
  const MenuItemPhotoUploadBox({super.key, required this.onImageSelected});

  final Function(File) onImageSelected;

  @override
  State<MenuItemPhotoUploadBox> createState() => _MenuItemPhotoUploadBoxState();
}

class _MenuItemPhotoUploadBoxState extends State<MenuItemPhotoUploadBox> {
  File? image;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () async {
        final picked = await pickImage();
        if (picked != null) {
          widget.onImageSelected(picked);
          setState(() {
            image = picked;
          });
        }
      },
      child: image == null
          ? DottedBorder(
              options: RoundedRectDottedBorderOptions(
                color: const Color.fromARGB(255, 28, 28, 53),
                dashPattern: [10, 6],
                strokeCap: StrokeCap.round,
                radius: Radius.circular(10),
                strokeWidth: 1,
              ),
              child: Container(
                color: Color(0xffF1F5F9),
                height: 150,
                width: double.infinity,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(LineIcons.utensils, size: 60),

                    SizedBox(height: 15),

                    Text("Upload dish image", style: TextStyle(fontSize: 20)),
                  ],
                ),
              ),
            )
          : ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: Image.file(
                image!,
                width: double.infinity,
                height: 150,
                fit: BoxFit.fill,
              ),
            ),
    );
  }
}
