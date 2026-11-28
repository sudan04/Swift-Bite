import 'dart:io';

import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:line_icons/line_icons.dart';
import 'package:swift_bite/core/theme/app_palette.dart';
import 'package:swift_bite/core/utils/pick_image.dart';

class MenuItemPhotoUploadBox extends StatefulWidget {
  const MenuItemPhotoUploadBox({
    super.key,
    required this.onImageSelected,
    this.initialImageUrl,
  });

  final Function(File) onImageSelected;
  final String? initialImageUrl;

  @override
  State<MenuItemPhotoUploadBox> createState() => _MenuItemPhotoUploadBoxState();
}

class _MenuItemPhotoUploadBoxState extends State<MenuItemPhotoUploadBox> {
  File? pickedImage;

  @override
  Widget build(BuildContext context) {
    final palette = AppPalette.of(context);
    // Once the user picks a new photo, it takes priority over the existing
    // network image — otherwise fall back to whatever was passed in.
    final hasPickedImage = pickedImage != null;
    final hasExistingImage = widget.initialImageUrl != null;

    return GestureDetector(
      onTap: () async {
        final picked = await pickImage();
        if (picked != null) {
          widget.onImageSelected(picked);
          setState(() {
            pickedImage = picked;
          });
        }
      },
      child: !hasPickedImage && !hasExistingImage
          ? DottedBorder(
              options: RoundedRectDottedBorderOptions(
                color: palette.borderStrong,
                dashPattern: const [10, 6],
                strokeCap: StrokeCap.round,
                radius: const Radius.circular(10),
                strokeWidth: 1,
              ),
              child: Container(
                color: palette.surface1,
                height: 150,
                width: double.infinity,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: const [
                    Icon(LineIcons.utensils, size: 60),
                    SizedBox(height: 15),
                    Text("Upload dish image", style: TextStyle(fontSize: 16)),
                  ],
                ),
              ),
            )
          : Stack(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: hasPickedImage
                      ? Image.file(
                          pickedImage!,
                          width: double.infinity,
                          height: 150,
                          fit: BoxFit.cover,
                        )
                      : Image.network(
                          widget.initialImageUrl!,
                          width: double.infinity,
                          height: 150,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) =>
                              Container(
                                color: palette.surface1,
                                height: 150,
                                width: double.infinity,
                                child: Icon(
                                  Icons.image_not_supported,
                                  size: 40,
                                  color: palette.textSecondary,
                                ),
                              ),
                          loadingBuilder: (context, child, progress) {
                            if (progress == null) return child;
                            return Container(
                              color: palette.surface1,
                              height: 150,
                              width: double.infinity,
                              alignment: Alignment.center,
                              child: const CircularProgressIndicator(
                                strokeWidth: 2,
                              ),
                            );
                          },
                        ),
                ),
                Positioned(
                  top: 8,
                  right: 8,
                  child: Container(
                    padding: const EdgeInsets.all(4),
                    decoration: const BoxDecoration(
                      color: Colors.black54,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.edit,
                      size: 16,
                      color: Colors.white,
                    ),
                  ),
                ),
              ],
            ),
    );
  }
}
