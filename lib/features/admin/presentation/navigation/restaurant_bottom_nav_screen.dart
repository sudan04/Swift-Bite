import 'package:flutter/material.dart';
import 'package:google_nav_bar/google_nav_bar.dart';
import 'package:line_icons/line_icons.dart';
import 'package:swift_bite/core/theme/app_palette.dart';
import 'package:swift_bite/features/admin/menu/presentation/screens/menu_items_screen.dart';
import 'package:swift_bite/features/admin/orders/presentation/screens/orders_screen.dart';
import 'package:swift_bite/features/admin/dashboard/presentation/screens/restaurant_dashboard.dart';
import 'package:swift_bite/features/admin/restaurant_setup/presentation/screens/restaurant_profile_screen.dart';
import 'package:swift_bite/features/admin/delivery_staff/presentation/screens/delivery_staff_screen.dart';

class RestaurantBottomNavScreen extends StatefulWidget {
  const RestaurantBottomNavScreen({super.key});

  @override
  State<RestaurantBottomNavScreen> createState() =>
      _RestaurantBottomNavScreenState();
}

class _RestaurantBottomNavScreenState extends State<RestaurantBottomNavScreen> {
  int selectedIndex = 0;

  final pages = [
    const RestaurantDashboard(),
    const MenuItemsScreen(),
    const OrdersScreen(),
    const DeliveryStaffScreen(),
    const RestaurantProfileScreen(),
  ];
  @override
  Widget build(BuildContext context) {
    final palette = AppPalette.of(context);
    return Scaffold(
      body: pages[selectedIndex],
      bottomNavigationBar: SafeArea(
        child: SingleChildScrollView(
          scrollDirection: Axis.horizontal,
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
              gap: 6,
              color: palette.textSecondary,
              activeColor: palette.brandOrangeDark,
              iconSize: 24,
              tabBackgroundColor: palette.brandOrangeLight,
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
              tabs: [
                GButton(icon: LineIcons.home, text: 'Home'),
                GButton(icon: LineIcons.utensils, text: 'Menu'),
                GButton(icon: LineIcons.clipboardList, text: 'Orders'),
                GButton(icon: LineIcons.users, text: 'Staff'),
                GButton(icon: LineIcons.user, text: 'Profile'),
              ],
              textStyle: const TextStyle(fontSize: 12),
              tabMargin: const EdgeInsets.symmetric(horizontal: 2),
            ),
          ),
        ),
      ),
    );
  }
}
