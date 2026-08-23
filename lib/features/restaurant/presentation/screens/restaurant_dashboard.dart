import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:swift_bite/core/common/entities/order_entity.dart';
import 'package:swift_bite/core/common/entities/order_item_entity.dart';
import 'package:swift_bite/core/common/models/order_status.dart';
import 'package:swift_bite/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:swift_bite/features/restaurant/presentation/widgets/dashboard_stats_card.dart';
import 'package:swift_bite/features/restaurant/presentation/widgets/incoming_order_card.dart';
import 'package:swift_bite/features/restaurant/presentation/widgets/restaurant_dashboard_header.dart';

class RestaurantDashboard extends StatefulWidget {
  const RestaurantDashboard({super.key});

  @override
  State<RestaurantDashboard> createState() => _RestaurantDashboardState();
}

class _RestaurantDashboardState extends State<RestaurantDashboard> {
  @override
  void initState() {
    super.initState();
    context.read<AuthBloc>().add(AuthIsUserLoggedIn());
  }

  bool isRestaurantOpen = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                RestaurantDashboardHeader(
                  title: "Pravesh Khaja Ghar",
                  isOpen: isRestaurantOpen,
                  onToggle: (value) {
                    setState(() {
                      isRestaurantOpen = value;
                    });
                  },
                ),

                SizedBox(height: 15),

                DashboardStatsCard(
                  stats: [
                    DashboardStat(
                      label: "Today's orders",
                      value: '24',
                      subtitle: '3 from yesterday',
                      subtitleIcon: Icons.arrow_upward,
                      subtitleColor: Colors.green.shade600,
                    ),
                    DashboardStat(
                      label: "Today's revenue",
                      value: '8,400',
                      valueIcon: Icons.shopping_cart_outlined,
                      subtitle: '12% this week',
                      subtitleIcon: Icons.arrow_upward,
                      subtitleColor: Colors.green.shade600,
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

                SizedBox(height: 16),

                Text(
                  "Incoming Orders",
                  style: TextStyle(
                    fontSize: 20,
                    color: Color(0xff64748B),
                    fontWeight: FontWeight.bold,
                  ),
                ),

                // incoming orders
                ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: dummyIncomingOrders.length,
                  itemBuilder: (BuildContext context, int index) {
                    return Padding(
                      padding: const EdgeInsets.symmetric(vertical: 8),
                      child: IncomingOrderCard(
                        order: dummyIncomingOrders[index],
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

final dummyIncomingOrders = <OrderEntity>[
  OrderEntity(
    id: 'order_001',
    orderNumber: 1042,
    customerId: 'cust_101',
    restaurantId: 'rest_abc',
    items: const [
      OrderItemEntity(
        productId: 'p1',
        name: 'Dal Bhat',
        price: 200,
        quantity: 2,
      ),
      OrderItemEntity(productId: 'p2', name: 'Momo', price: 220, quantity: 1),
    ],
    totalAmount: 620,
    status: OrderStatus.pending,
    paymentMethod: 'Khalti',
    deliveryAddress: 'Baneshwor, Kathmandu',
    createdAt: DateTime.now().subtract(const Duration(seconds: 20)),
  ),
  OrderEntity(
    id: 'order_002',
    orderNumber: 1041,
    customerId: 'cust_102',
    restaurantId: 'rest_abc',
    items: const [
      OrderItemEntity(productId: 'p3', name: 'Thukpa', price: 250, quantity: 1),
      OrderItemEntity(
        productId: 'p4',
        name: 'Sel Roti',
        price: 60,
        quantity: 2,
      ),
    ],
    totalAmount: 370,
    status: OrderStatus.accepted,
    paymentMethod: 'eSewa',
    deliveryAddress: 'Koteshwor, Kathmandu',
    createdAt: DateTime.now().subtract(const Duration(minutes: 12)),
  ),
  OrderEntity(
    id: 'order_003',
    orderNumber: 1039,
    customerId: 'cust_103',
    restaurantId: 'rest_abc',
    items: const [
      OrderItemEntity(
        productId: 'p5',
        name: 'Chowmein',
        price: 180,
        quantity: 1,
      ),
      OrderItemEntity(
        productId: 'p6',
        name: 'Buff Momo',
        price: 240,
        quantity: 2,
      ),
      OrderItemEntity(productId: 'p7', name: 'Coke', price: 50, quantity: 1),
    ],
    totalAmount: 710,
    status: OrderStatus.accepted,
    paymentMethod: 'Cash on delivery',
    deliveryAddress: 'New Baneshwor, Kathmandu',
    createdAt: DateTime.now().subtract(const Duration(hours: 1, minutes: 5)),
  ),
];
