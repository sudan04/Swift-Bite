import 'package:flutter/material.dart';
import 'package:swift_bite/core/common/entities/order_entity.dart';
import 'package:swift_bite/core/common/widgets/responsive_content.dart';
import 'package:swift_bite/core/di/di_imports.dart';
import 'package:swift_bite/features/admin/orders/presentation/widgets/incoming_order_card.dart';
import 'package:swift_bite/features/customer/orders/domain/usecases/update_order_status.dart';
import 'package:swift_bite/features/customer/orders/domain/usecases/watch_recent_orders.dart';

class OrdersScreen extends StatefulWidget {
  const OrdersScreen({super.key});

  @override
  State<OrdersScreen> createState() => _OrdersState();
}

class _OrdersState extends State<OrdersScreen> {
  late final Stream<List<OrderEntity>> _orders;
  final Set<String> _updatingOrderIds = {};

  @override
  void initState() {
    super.initState();
    _orders = serviceLocator<WatchRecentOrders>()(
      since: DateTime.now().subtract(const Duration(days: 30)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: ResponsiveContent(
          maxWidth: 760,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Orders',
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 12),
                Expanded(
                  child: StreamBuilder<List<OrderEntity>>(
                    stream: _orders,
                    builder: (context, snapshot) {
                      if (snapshot.hasError) {
                        return Center(
                          child: Text(
                            'Could not load orders: ${snapshot.error}',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: Theme.of(context).colorScheme.error,
                            ),
                          ),
                        );
                      }
                      if (!snapshot.hasData) {
                        return const Center(child: CircularProgressIndicator());
                      }
                      final orders = snapshot.data!;
                      if (orders.isEmpty) {
                        return const Center(child: Text('No recent orders.'));
                      }
                      return ListView.separated(
                        padding: const EdgeInsets.only(bottom: 12),
                        itemCount: orders.length,
                        separatorBuilder: (context, index) =>
                            const SizedBox(height: 12),
                        itemBuilder: (context, index) {
                          final order = orders[index];
                          return IncomingOrderCard(
                            order: order,
                            isUpdating: _updatingOrderIds.contains(order.id),
                            onStatusChange: (status) =>
                                _updateStatus(order, status),
                          );
                        },
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _updateStatus(OrderEntity order, String status) async {
    setState(() => _updatingOrderIds.add(order.id));
    final result = await serviceLocator<UpdateOrderStatus>()(
      orderId: order.id,
      status: status,
    );
    if (!mounted) return;
    setState(() => _updatingOrderIds.remove(order.id));
    result.fold(
      (failure) => ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Could not update order: ${failure.message}')),
      ),
      (_) {},
    );
  }
}
