import 'package:flutter/material.dart';
import 'package:swift_bite/core/common/entities/order_entity.dart';
import 'package:swift_bite/core/common/entities/order_item_entity.dart';
import 'package:swift_bite/core/common/models/order_status.dart';
import 'package:swift_bite/core/theme/app_palette.dart';

class IncomingOrderCard extends StatelessWidget {
  final OrderEntity order;
  final VoidCallback? onAccept;
  final VoidCallback? onReject;
  final VoidCallback? onMarkReady;

  const IncomingOrderCard({
    super.key,
    required this.order,
    this.onAccept,
    this.onReject,
    this.onMarkReady,
  });

  bool get _isNew => order.status == OrderStatus.pending;

  String get _timeLabel {
    final elapsed = DateTime.now().difference(order.createdAt);

    if (elapsed.inSeconds < 60) return 'Just now';
    if (elapsed.inMinutes < 60) return '${elapsed.inMinutes}m ago';

    final hours = elapsed.inHours;
    final minutes = elapsed.inMinutes % 60;
    if (minutes == 0) return '${hours}hr ago';
    return '${hours}hr ${minutes}min ago';
  }

  @override
  Widget build(BuildContext context) {
    final palette = AppPalette.of(context);
    final accentColor = _isNew
        ? const Color(0xFF2E7D32)
        : const Color(0xFFE96B1C);
    final bgColor = _isNew ? const Color(0xFFF1FAF3) : const Color(0xFFFFF3E9);

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: accentColor.withOpacity(0.4)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  if (_isNew)
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 6,
                        vertical: 2,
                      ),
                      decoration: BoxDecoration(
                        color: accentColor,
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: const Text(
                        'NEW',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 10,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    )
                  else
                    const Text('⏳', style: TextStyle(fontSize: 16)),
                  const SizedBox(width: 8),
                  Text(
                    'Order #${order.orderNumber}',
                    style: TextStyle(
                      fontWeight: FontWeight.w700,
                      fontSize: 15,
                      color: accentColor,
                    ),
                  ),
                ],
              ),
              Text(
                _timeLabel,
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: _isNew ? FontWeight.w400 : FontWeight.w600,
                  color: _isNew ? Colors.grey.shade600 : accentColor,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            _itemsSummary(order.items),
            style: const TextStyle(fontSize: 13, color: Colors.black87),
          ),
          const SizedBox(height: 12),
          if (_isNew)
            Row(
              children: [
                Expanded(
                  child: Container(
                    decoration: BoxDecoration(
                      color: palette.brandGreen,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: ElevatedButton.icon(
                      onPressed: onAccept,
                      icon: const Icon(
                        Icons.check,
                        size: 16,
                        color: Colors.white,
                      ),
                      label: const Text(
                        'Accept',
                        style: TextStyle(color: Colors.white),
                      ),
                      style: ElevatedButton.styleFrom(
                        foregroundColor: Colors.white,
                        elevation: 0,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: OutlinedButton.icon(
                      onPressed: onReject,
                      icon: const Icon(
                        Icons.close,
                        size: 16,
                        color: Colors.redAccent,
                      ),
                      label: const Text(
                        'Reject',
                        style: TextStyle(color: Colors.redAccent),
                      ),
                      style: OutlinedButton.styleFrom(
                        side: BorderSide(color: Colors.red.shade200),
                      ),
                    ),
                  ),
                ),
              ],
            )
          else
            Align(
              alignment: Alignment.centerRight,
              child: Container(
                decoration: BoxDecoration(
                  color: palette.brandOrange,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: ElevatedButton(
                  onPressed: onMarkReady,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: accentColor,
                    foregroundColor: Colors.white,
                    elevation: 0,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 12,
                    ),
                  ),
                  child: const Text(
                    'Mark ready',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 16, color: Colors.white),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  String _itemsSummary(List<OrderItemEntity> items) {
    final itemsText = items.map((i) => '${i.name} × ${i.quantity}').join(' · ');
    return '$itemsText · 🛒 ${order.totalAmount.toStringAsFixed(0)}';
  }
}
