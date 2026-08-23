import 'package:flutter/material.dart';
import 'package:swift_bite/core/common/entities/menu_item_entity.dart';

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
    final dimmed = !item.isAvailable;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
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
                    color: dimmed ? Colors.grey.shade500 : Colors.black87,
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
                            ? Colors.grey.shade400
                            : Colors.grey.shade600,
                      ),
                    ),
                    if (dimmed) ...[
                      Text(
                        ' · ',
                        style: TextStyle(color: Colors.grey.shade400),
                      ),
                      Text(
                        'Unavailable',
                        style: TextStyle(
                          fontSize: 13,
                          color: Colors.grey.shade400,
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
            activeColor: Colors.green.shade600,
          ),
          IconButton(
            onPressed: onEdit,
            icon: const Icon(Icons.edit, size: 22, color: Color(0xFFE8A93A)),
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
    return Opacity(
      opacity: dimmed ? 0.5 : 1,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(10),
        child: item.image == null
            ? Center(child: Icon(Icons.food_bank))
            : Image.network(
                item.image!,
                width: 60,
                height: 60,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) => Container(
                  width: 44,
                  height: 44,
                  color: const Color(0xFFFBEFDD),
                  child: const Icon(
                    Icons.image_not_supported,
                    size: 18,
                    color: Colors.grey,
                  ),
                ),
                loadingBuilder: (context, child, progress) {
                  if (progress == null) return child;
                  return Container(
                    width: 44,
                    height: 44,
                    color: const Color(0xFFFBEFDD),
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
