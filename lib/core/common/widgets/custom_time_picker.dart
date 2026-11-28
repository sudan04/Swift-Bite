import 'package:flutter/material.dart';
import 'package:swift_bite/core/theme/app_palette.dart';

class CustomTimePicker extends StatelessWidget {
  final String labelText;
  final TimeOfDay? selectedTime;
  final ValueChanged<TimeOfDay> onTimeSelected;

  const CustomTimePicker({
    super.key,
    required this.labelText,
    required this.selectedTime,
    required this.onTimeSelected,
  });

  @override
  Widget build(BuildContext context) {
    final palette = AppPalette.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          labelText,
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: selectedTime != null
                ? palette.textPrimary
                : palette.textSecondary,
          ),
        ),
        const SizedBox(height: 8),

        GestureDetector(
          onTap: () async {
            final TimeOfDay? picked = await showTimePicker(
              context: context,
              initialTime: selectedTime ?? TimeOfDay.now(),
            );

            if (picked != null) {
              onTimeSelected(picked);
            }
          },

          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
            decoration: BoxDecoration(
              border: Border.all(color: palette.borderStrong),
              borderRadius: BorderRadius.circular(8),
              color: palette.surface1,
            ),

            child: Row(
              children: [
                const Icon(Icons.access_time),
                const SizedBox(width: 12),

                Text(
                  selectedTime != null
                      ? selectedTime!.format(context)
                      : "Select $labelText",
                  style: TextStyle(
                    fontSize: 14,
                    color: selectedTime != null
                        ? palette.textPrimary
                        : palette.textSecondary,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
