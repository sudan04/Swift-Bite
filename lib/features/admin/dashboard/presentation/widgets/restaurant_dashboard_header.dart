import 'package:flutter/material.dart';

class RestaurantDashboardHeader extends StatelessWidget {
  final String title;
  final bool isOpen;
  final ValueChanged<bool> onToggle;

  const RestaurantDashboardHeader({
    super.key,
    required this.title,
    required this.isOpen,
    required this.onToggle,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 150,
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 14),
      decoration: BoxDecoration(
        color: Color(0xFF14532D),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Small label
          Text(
            'Restaurant dashboard',
            style: TextStyle(
              color: Colors.white.withValues(alpha: 0.75),
              fontSize: 14,
            ),
          ),

          const SizedBox(height: 2),

          // Restaurant name
          Text(
            title,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 8),

          // Open for orders toggle
          Container(
            height: 50,
            padding: const EdgeInsets.symmetric(horizontal: 8),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.14),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Switch(
                  padding: EdgeInsets.all(10),
                  value: isOpen,
                  onChanged: onToggle,
                  activeThumbColor: const Color.fromARGB(255, 94, 239, 215),
                  activeTrackColor: Color(0xFF14532D),
                  inactiveThumbColor: Colors.white,
                  inactiveTrackColor: Colors.black26,
                  materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                ),

                const SizedBox(width: 2),

                const Text(
                  'Open for orders',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),

                const SizedBox(width: 4),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
