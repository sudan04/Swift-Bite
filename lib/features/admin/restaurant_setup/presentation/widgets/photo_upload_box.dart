import 'dart:io';

import 'package:flutter/material.dart';
import 'package:swift_bite/core/theme/app_palette.dart';
import 'package:swift_bite/core/utils/pick_image.dart';

class PhotoUploadBox extends StatelessWidget {
  const PhotoUploadBox({
    super.key,
    required this.onImageSelected,
    required this.image,
  });

  final Function(File) onImageSelected;
  final File? image;
  @override
  Widget build(BuildContext context) {
    final palette = AppPalette.of(context);
    return GestureDetector(
      onTap: () async {
        final picked = await pickImage();
        if (picked != null) {
          onImageSelected(picked);
        }
      },
      child: Container(
        height: 150,
        width: double.infinity,
        decoration: BoxDecoration(
          border: Border.all(color: palette.border, style: BorderStyle.solid),
          borderRadius: BorderRadius.circular(10),
          color: palette.surface1,
        ),
        child: image == null
            ? Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.camera_alt_outlined,
                    color: palette.textMuted,
                    size: 26,
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'Upload restaurant photo',
                    style: TextStyle(
                      color: palette.textSecondary,
                      fontSize: 16,
                    ),
                  ),
                ],
              )
            : ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: Image.file(
                  image!,
                  width: double.infinity,
                  height: 150,
                  fit: BoxFit.cover,
                ),
              ),
      ),
    );
  }
}
