import 'package:flutter/material.dart';
import 'package:swift_bite/core/common/entities/order_entity.dart';
import 'package:swift_bite/core/common/models/order_status.dart';
import 'package:swift_bite/core/theme/app_palette.dart';

class IncomingOrderCard extends StatelessWidget {
  final OrderEntity order;
  final ValueChanged<String>? onStatusChange;
  final bool showAdminActions;
  final bool isUpdating;

  const IncomingOrderCard({
    super.key,
    required this.order,
    this.onStatusChange,
    this.showAdminActions = true,
    this.isUpdating = false,
  });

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
    final isNew = order.status == OrderStatus.placed;
    final accentColor = isNew
        ? palette.brandGreenDark
        : palette.brandOrangeDark;
    final onAccentColor = Theme.of(context).brightness == Brightness.dark
        ? const Color(0xFF1E293B)
        : Colors.white;

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: palette.surface2,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: accentColor.withValues(alpha: 0.4)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Row(
                  children: [
                    if (isNew)
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 6,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: accentColor,
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Text(
                          'NEW',
                          style: TextStyle(
                            color: onAccentColor,
                            fontSize: 10,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      )
                    else
                      const Icon(Icons.receipt_long, size: 16),
                    const SizedBox(width: 8),
                    Flexible(
                      child: Text(
                        'Order #${_shortOrderId(order.id)}',
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontWeight: FontWeight.w700,
                          fontSize: 15,
                          color: accentColor,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Text(
                _timeLabel,
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: isNew ? FontWeight.w400 : FontWeight.w600,
                  color: isNew ? palette.textSecondary : accentColor,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            '${OrderStatus.labelFor(order.status)} · ${_itemsSummary()}',
            style: TextStyle(fontSize: 13, color: palette.textPrimary),
          ),
          const SizedBox(height: 5),
          Text(
            order.deliveryAddress,
            style: TextStyle(fontSize: 12, color: palette.textSecondary),
          ),
          if (showAdminActions &&
              OrderStatus.nextAdminStatus(order.status) != null) ...[
            const SizedBox(height: 12),
            if (isNew)
              Row(
                children: [
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: isUpdating || onStatusChange == null
                          ? null
                          : () => onStatusChange!(
                              OrderStatus.nextAdminStatus(order.status)!,
                            ),
                      icon: const Icon(Icons.check, size: 16),
                      label: const Text('Accept'),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: isUpdating || onStatusChange == null
                          ? null
                          : () => onStatusChange!(OrderStatus.cancelled),
                      icon: Icon(
                        Icons.close,
                        size: 16,
                        color: palette.brandRed,
                      ),
                      label: Text(
                        'Reject',
                        style: TextStyle(color: palette.brandRed),
                      ),
                      style: OutlinedButton.styleFrom(
                        side: BorderSide(
                          color: palette.brandRed.withValues(alpha: 0.5),
                        ),
                      ),
                    ),
                  ),
                ],
              )
            else
              Align(
                alignment: Alignment.centerRight,
                child: ElevatedButton(
                  onPressed: isUpdating || onStatusChange == null
                      ? null
                      : () => onStatusChange!(
                          OrderStatus.nextAdminStatus(order.status)!,
                        ),
                  child: Text(OrderStatus.adminActionLabel(order.status)),
                ),
              ),
          ],
        ],
      ),
    );
  }

  String _shortOrderId(String id) =>
      id.substring(0, id.length < 6 ? id.length : 6).toUpperCase();

  String _itemsSummary() {
    final itemsText = order.items
        .map((item) => '${item.name} × ${item.quantity}')
        .join(' · ');
    return '$itemsText · Rs. ${order.totalAmount.toStringAsFixed(0)}';
  }
}
