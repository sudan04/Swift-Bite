import 'package:flutter/material.dart';
import 'package:swift_bite/core/di/di_imports.dart';
import 'package:google_nav_bar/google_nav_bar.dart';
import 'package:line_icons/line_icons.dart';
import 'package:swift_bite/core/theme/app_palette.dart';
import 'package:swift_bite/features/customer/home/presentation/screens/customer_home_screen.dart';
import 'package:swift_bite/features/customer/profile/presentation/screens/customer_profile_screen.dart';
import 'package:swift_bite/features/customer/cart/presentation/screens/cart_screen.dart';
import 'package:swift_bite/features/customer/orders/presentation/screens/my_orders_screen.dart';
import 'package:swift_bite/features/customer/cart/presentation/controllers/cart_controller.dart';

class CustomerBottomNavScreen extends StatefulWidget {
  const CustomerBottomNavScreen({super.key});

  @override
  State<CustomerBottomNavScreen> createState() =>
      _CustomerBottomNavScreenState();
}

class _CustomerBottomNavScreenState extends State<CustomerBottomNavScreen> {
  int selectedIndex = 0;
  final CartController cart = serviceLocator<CartController>();

  @override
  void dispose() {
    cart.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final palette = AppPalette.of(context);
    final pages = [
      CustomerHomeScreen(cart: cart),
      CartScreen(cart: cart),
      const MyOrdersScreen(),
      const CustomerProfileScreen(),
    ];

    return Scaffold(
      body: pages[selectedIndex],
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: 8,
          ).copyWith(bottom: 8),
          child: GNav(
            onTabChange: (value) => setState(() {
              selectedIndex = value;
            }),
            selectedIndex: selectedIndex,
            rippleColor: palette.borderStrong,
            hoverColor: palette.surface1,
            haptic: true,
            tabBorderRadius: 15,
            tabActiveBorder: Border.all(color: palette.brandOrange, width: 1),
            tabBorder: Border.all(color: palette.border, width: 1),
            tabShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.12),
                blurRadius: 8,
              ),
            ],
            curve: Curves.easeOutExpo,
            duration: const Duration(milliseconds: 300),
            gap: 8,
            color: palette.textSecondary,
            activeColor: palette.brandOrangeDark,
            iconSize: 30,
            tabBackgroundColor: palette.brandOrangeLight,
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
            tabs: [
              GButton(icon: LineIcons.home, text: 'Home'),
              GButton(icon: LineIcons.shoppingCart, text: 'Cart'),
              GButton(icon: LineIcons.clipboardList, text: 'Orders'),
              GButton(icon: LineIcons.user, text: 'Profile'),
            ],
            textStyle: const TextStyle(fontSize: 18),
          ),
        ),
      ),
    );
  }
}
