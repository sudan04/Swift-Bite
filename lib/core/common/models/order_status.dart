class OrderStatus {
  static const String placed = 'placed';
  static const String preparing = 'preparing';
  static const String ready = 'ready';
  static const String outForDelivery = 'out_for_delivery';
  static const String delivered = 'delivered';
  static const String cancelled = 'cancelled';

  static const List<String> progressStatuses = [
    placed,
    preparing,
    ready,
    outForDelivery,
    delivered,
  ];

  static bool isActive(String status) =>
      status != delivered && status != cancelled;

  static String? nextAdminStatus(String status) => switch (status) {
    placed => preparing,
    preparing => ready,
    ready => outForDelivery,
    outForDelivery => delivered,
    _ => null,
  };

  static String adminActionLabel(String status) => switch (status) {
    placed => 'Accept order',
    preparing => 'Mark ready',
    ready => 'Start delivery',
    outForDelivery => 'Mark delivered',
    _ => '',
  };

  static String labelFor(String status) => switch (status) {
    placed => 'Placed',
    preparing => 'Preparing',
    ready => 'Ready',
    outForDelivery => 'Out for delivery',
    delivered => 'Delivered',
    cancelled => 'Cancelled',
    _ => 'Unknown',
  };

  static double progressFor(String status) {
    final index = progressStatuses.indexOf(status);
    if (index < 0) return 0;
    return index / (progressStatuses.length - 1);
  }

  const OrderStatus._();
}
