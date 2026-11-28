import 'package:flutter/material.dart';
import 'package:swift_bite/core/theme/app_palette.dart';
import '../../domain/entities/customer_restaurant_entity.dart';

class RestaurantCard extends StatelessWidget {
  final CustomerRestaurantEntity restaurant;
  final VoidCallback? onTap;

  const RestaurantCard({super.key, required this.restaurant, this.onTap});

  @override
  Widget build(BuildContext context) {
    final palette = AppPalette.of(context);
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: palette.surface2,
          borderRadius: BorderRadius.circular(14),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.04),
              blurRadius: 10,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: restaurant.photoUrl != null
                  ? Image.network(
                      restaurant.photoUrl!,
                      width: 64,
                      height: 64,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) =>
                          _placeholder(context),
                    )
                  : _placeholder(context),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    restaurant.name,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    restaurant.cuisineType,
                    style: TextStyle(
                      fontSize: 14,
                      color: palette.textSecondary,
                    ),
                  ),
                  const SizedBox(height: 4),
                  if (restaurant.deliveryFee != null)
                    Text(
                      'Delivery ₨ ${restaurant.deliveryFee!.toStringAsFixed(0)}',
                      style: TextStyle(fontSize: 14, color: palette.textMuted),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _placeholder(BuildContext context) {
    final palette = AppPalette.of(context);
    return Container(
      width: 64,
      height: 64,
      color: palette.surface1,
      child: Icon(Icons.storefront, color: palette.textSecondary),
    );
  }
}
