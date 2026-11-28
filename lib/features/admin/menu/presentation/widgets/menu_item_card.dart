import 'package:flutter/material.dart';
import 'package:swift_bite/core/common/entities/menu_item_entity.dart';
import 'package:swift_bite/core/theme/app_palette.dart';

class MenuItemCard extends StatelessWidget {
  final MenuItemEntity item;
  final ValueChanged<bool>? onAvailabilityChanged;
  final VoidCallback? onEdit;

  const MenuItemCard({
    super.key,
    required this.item,
    this.onAvailabilityChanged,
    this.onEdit,
  });

  @override
  Widget build(BuildContext context) {
    final palette = AppPalette.of(context);
    final dimmed = !item.isAvailable;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 20),
      decoration: BoxDecoration(
        color: palette.surface2,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          _Thumbnail(item: item, dimmed: dimmed),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.name,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: dimmed ? palette.textMuted : palette.textPrimary,
                  ),
                ),
                const SizedBox(height: 2),
                Row(
                  children: [
                    Text(
                      '₨ ${item.price.toStringAsFixed(0)}',
                      style: TextStyle(
                        fontSize: 14,
                        color: dimmed
                            ? palette.textMuted
                            : palette.textSecondary,
                      ),
                    ),
                    if (dimmed) ...[
                      Text(' · ', style: TextStyle(color: palette.textMuted)),
                      Text(
                        'Unavailable',
                        style: TextStyle(
                          fontSize: 14,
                          color: palette.textMuted,
                        ),
                      ),
                    ],
                  ],
                ),
              ],
            ),
          ),
          Switch(
            value: item.isAvailable,
            onChanged: onAvailabilityChanged,
            activeThumbColor: palette.surface2,
            activeTrackColor: palette.brandGreen,
          ),
          IconButton(
            onPressed: onEdit,
            icon: Icon(Icons.edit, size: 22, color: palette.brandOrange),
            splashRadius: 20,
          ),
        ],
      ),
    );
  }
}

class _Thumbnail extends StatelessWidget {
  final MenuItemEntity item;
  final bool dimmed;
  const _Thumbnail({required this.item, required this.dimmed});

  @override
  Widget build(BuildContext context) {
    final palette = AppPalette.of(context);
    return Opacity(
      opacity: dimmed ? 0.5 : 1,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(10),
        child: item.image == null
            ? Container(
                width: 60,
                height: 60,
                color: palette.brandOrangeLight,
                alignment: Alignment.center,
                child: const Icon(Icons.food_bank),
              )
            : Image.network(
                item.image!,
                width: 60,
                height: 60,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) => Container(
                  width: 60,
                  height: 60,
                  color: palette.brandOrangeLight,
                  child: const Icon(Icons.image_not_supported, size: 18),
                ),
                loadingBuilder: (context, child, progress) {
                  if (progress == null) return child;
                  return Container(
                    width: 60,
                    height: 60,
                    color: palette.brandOrangeLight,
                    alignment: Alignment.center,
                    child: const SizedBox(
                      width: 16,
                      height: 16,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    ),
                  );
                },
              ),
      ),
    );
  }
}
