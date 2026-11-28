import 'package:flutter/material.dart';
import 'package:swift_bite/core/common/entities/order_entity.dart';
import 'package:swift_bite/core/common/widgets/responsive_content.dart';
import 'package:swift_bite/core/di/di_imports.dart';
import 'package:swift_bite/core/theme/app_palette.dart';
import 'package:swift_bite/features/admin/dashboard/presentation/widgets/dashboard_stats_card.dart';
import 'package:swift_bite/features/admin/orders/presentation/widgets/incoming_order_card.dart';
import 'package:swift_bite/features/admin/dashboard/presentation/widgets/restaurant_dashboard_header.dart';
import 'package:swift_bite/features/customer/orders/domain/usecases/watch_recent_orders.dart';

class RestaurantDashboard extends StatefulWidget {
  const RestaurantDashboard({super.key});

  @override
  State<RestaurantDashboard> createState() => _RestaurantDashboardState();
}

class _RestaurantDashboardState extends State<RestaurantDashboard> {
  bool isRestaurantOpen = false;
  late final Stream<List<OrderEntity>> _orders;

  @override
  void initState() {
    super.initState();
    _orders = serviceLocator<WatchRecentOrders>()(
      since: DateTime.now().subtract(const Duration(days: 30)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final palette = AppPalette.of(context);
    return Scaffold(
      body: SafeArea(
        child: ResponsiveContent(
          maxWidth: 760,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  RestaurantDashboardHeader(
                    title: 'Pravesh Khaja Ghar',
                    isOpen: isRestaurantOpen,
                    onToggle: (value) {
                      setState(() {
                        isRestaurantOpen = value;
                      });
                    },
                  ),
                  const SizedBox(height: 15),
                  DashboardStatsCard(
                    stats: [
                      DashboardStat(
                        label: "Today's orders",
                        value: '24',
                        subtitle: '3 from yesterday',
                        subtitleIcon: Icons.arrow_upward,
                        subtitleColor: palette.brandGreenDark,
                      ),
                      DashboardStat(
                        label: "Today's revenue",
                        value: '8,400',
                        valueIcon: Icons.shopping_cart_outlined,
                        subtitle: '12% this week',
                        subtitleIcon: Icons.arrow_upward,
                        subtitleColor: palette.brandGreenDark,
                      ),
                      const DashboardStat(
                        label: 'Avg prep time',
                        value: '18 min',
                        subtitle: 'Target: 20 min',
                      ),
                      DashboardStat(
                        label: 'Rating',
                        value: '4.8',
                        trailing: const Icon(
                          Icons.star,
                          size: 18,
                          color: Colors.amber,
                        ),
                        subtitle: '240 reviews',
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Recent Orders',
                    style: TextStyle(
                      fontSize: 20,
                      color: palette.textSecondary,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  StreamBuilder<List<OrderEntity>>(
                    stream: _orders,
                    builder: (context, snapshot) {
                      if (snapshot.hasError) {
                        return Padding(
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          child: Text(
                            'Could not load recent orders: ${snapshot.error}',
                            style: TextStyle(color: palette.brandRed),
                          ),
                        );
                      }
                      if (!snapshot.hasData) {
                        return const Padding(
                          padding: EdgeInsets.all(24),
                          child: Center(child: CircularProgressIndicator()),
                        );
                      }
                      final orders = snapshot.data!.take(3).toList();
                      if (orders.isEmpty) {
                        return const Padding(
                          padding: EdgeInsets.symmetric(vertical: 16),
                          child: Text('No recent orders.'),
                        );
                      }
                      return ListView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: orders.length,
                        itemBuilder: (context, index) => Padding(
                          padding: const EdgeInsets.symmetric(vertical: 8),
                          child: IncomingOrderCard(
                            order: orders[index],
                            showAdminActions: false,
                          ),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
