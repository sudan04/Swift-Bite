import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:swift_bite/core/common/entities/order_entity.dart';
import 'package:swift_bite/core/common/models/order_status.dart';
import 'package:swift_bite/core/di/di_imports.dart';
import 'package:swift_bite/features/customer/orders/domain/entities/order_history_filter.dart';
import 'package:swift_bite/features/customer/orders/domain/usecases/watch_customer_orders.dart';

enum _OrderListView { current, past }

enum _PastOrderRange {
  sevenDays(7, 'Last 7 days'),
  month(30, 'Last 30 days');

  const _PastOrderRange(this.days, this.label);

  final int days;
  final String label;
}

class MyOrdersScreen extends StatefulWidget {
  const MyOrdersScreen({super.key});

  @override
  State<MyOrdersScreen> createState() => _MyOrdersScreenState();
}

class _MyOrdersScreenState extends State<MyOrdersScreen> {
  late final Stream<List<OrderEntity>> _orders;
  _OrderListView _selectedView = _OrderListView.current;
  _PastOrderRange _pastOrderRange = _PastOrderRange.sevenDays;

  @override
  void initState() {
    super.initState();
    final customerId = serviceLocator<FirebaseAuth>().currentUser?.uid;
    _orders = customerId == null
        ? Stream.error(StateError('Sign in to view your orders.'))
        : serviceLocator<WatchCustomerOrders>()(
            customerId: customerId,
            since: DateTime.now().subtract(const Duration(days: 30)),
          );
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'My Orders',
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 16),
              SegmentedButton<_OrderListView>(
                segments: const [
                  ButtonSegment(
                    value: _OrderListView.current,
                    label: Text('Current'),
                    icon: Icon(Icons.receipt_long_outlined),
                  ),
                  ButtonSegment(
                    value: _OrderListView.past,
                    label: Text('Past orders'),
                    icon: Icon(Icons.history),
                  ),
                ],
                selected: {_selectedView},
                onSelectionChanged: (selection) {
                  setState(() => _selectedView = selection.first);
                },
              ),
              if (_selectedView == _OrderListView.past) ...[
                const SizedBox(height: 12),
                Wrap(
                  spacing: 8,
                  children: _PastOrderRange.values
                      .map(
                        (range) => ChoiceChip(
                          label: Text(range.label),
                          selected: _pastOrderRange == range,
                          onSelected: (_) =>
                              setState(() => _pastOrderRange = range),
                        ),
                      )
                      .toList(),
                ),
              ],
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
                          style: TextStyle(color: colors.error),
                        ),
                      );
                    }
                    if (!snapshot.hasData) {
                      return const Center(child: CircularProgressIndicator());
                    }

                    final now = DateTime.now();
                    final orders = _selectedView == _OrderListView.current
                        ? OrderHistoryFilter.current(snapshot.data!, now: now)
                        : OrderHistoryFilter.past(
                            snapshot.data!,
                            now: now,
                            range: Duration(days: _pastOrderRange.days),
                          );

                    if (orders.isEmpty) {
                      return Center(
                        child: Text(
                          _selectedView == _OrderListView.current
                              ? 'No current orders.'
                              : 'No past orders in this date range.',
                          style: TextStyle(color: colors.onSurfaceVariant),
                        ),
                      );
                    }

                    return ListView.separated(
                      padding: const EdgeInsets.only(bottom: 12),
                      itemCount: orders.length,
                      separatorBuilder: (_, _) => const SizedBox(height: 12),
                      itemBuilder: (context, index) =>
                          _OrderCard(order: orders[index]),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _OrderCard extends StatelessWidget {
  final OrderEntity order;

  const _OrderCard({required this.order});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final isCancelled = order.status == OrderStatus.cancelled;
    final statusColor = isCancelled ? colors.error : colors.primary;

    return Card(
      clipBehavior: Clip.antiAlias,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    'Order #${_shortOrderId(order.id)}',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 5,
                  ),
                  decoration: BoxDecoration(
                    color: statusColor.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    OrderStatus.labelFor(order.status),
                    style: TextStyle(
                      color: statusColor,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 4),
            Text(
              _formatDate(order.createdAt),
              style: Theme.of(
                context,
              ).textTheme.bodySmall?.copyWith(color: colors.onSurfaceVariant),
            ),
            if (!isCancelled) ...[
              const SizedBox(height: 14),
              LinearProgressIndicator(
                value: OrderStatus.progressFor(order.status),
                minHeight: 5,
                borderRadius: BorderRadius.circular(5),
              ),
              const SizedBox(height: 6),
              Text(
                'Order ${OrderStatus.labelFor(order.status).toLowerCase()}',
                style: Theme.of(
                  context,
                ).textTheme.bodySmall?.copyWith(color: colors.onSurfaceVariant),
              ),
            ],
            const Divider(height: 24),
            ...order.items.map(
              (item) => Padding(
                padding: const EdgeInsets.only(bottom: 6),
                child: Row(
                  children: [
                    Expanded(child: Text('${item.name} × ${item.quantity}')),
                    Text('Rs. ${item.price.toStringAsFixed(0)}'),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 4),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Total',
                  style: TextStyle(fontWeight: FontWeight.w600),
                ),
                Text(
                  'Rs. ${order.totalAmount.toStringAsFixed(0)}',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: colors.primary,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(
                  Icons.location_on_outlined,
                  size: 18,
                  color: colors.onSurfaceVariant,
                ),
                const SizedBox(width: 4),
                Expanded(
                  child: Text(
                    order.deliveryAddress,
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  String _shortOrderId(String id) =>
      id.substring(0, id.length < 6 ? id.length : 6).toUpperCase();

  String _formatDate(DateTime dateTime) {
    final date = dateTime.toLocal();
    final hour = date.hour % 12 == 0 ? 12 : date.hour % 12;
    final minute = date.minute.toString().padLeft(2, '0');
    final period = date.hour < 12 ? 'AM' : 'PM';
    return '${date.day.toString().padLeft(2, '0')}/'
        '${date.month.toString().padLeft(2, '0')}/${date.year} · '
        '$hour:$minute $period';
  }
}
