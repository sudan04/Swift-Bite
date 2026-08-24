import 'package:flutter/material.dart';
import 'package:google_nav_bar/google_nav_bar.dart';
import 'package:line_icons/line_icons.dart';
import 'package:swift_bite/features/restaurant/presentation/screens/menu_items_screen.dart';
import 'package:swift_bite/features/restaurant/presentation/screens/orders_screen.dart';
import 'package:swift_bite/features/restaurant/presentation/screens/restaurant_dashboard.dart';
import 'package:swift_bite/features/restaurant/presentation/screens/restaurant_profile_screen.dart';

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
    const RestaurantProfileScreen(),
  ];
  @override
  Widget build(BuildContext context) {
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
            rippleColor: Colors.grey[800]!,
            hoverColor: Colors.grey[700]!,
            haptic: true,
            tabBorderRadius: 15,
            tabActiveBorder: Border.all(color: Colors.black, width: 1),
            tabBorder: Border.all(color: Colors.grey, width: 1),
            tabShadow: [
              BoxShadow(color: Colors.grey.withOpacity(0.5), blurRadius: 8),
            ],
            curve: Curves.easeOutExpo,
            duration: Duration(milliseconds: 300),
            gap: 8,
            color: Colors.grey[800],
            activeColor: const Color.fromARGB(255, 41, 9, 46),
            iconSize: 30,
            tabBackgroundColor: Colors.purple.withOpacity(0.1),
            padding: EdgeInsets.symmetric(horizontal: 20, vertical: 12),
            tabs: [
              GButton(icon: LineIcons.home, text: 'Home'),
              GButton(icon: LineIcons.utensils, text: 'Menu'),
              GButton(icon: LineIcons.clipboardList, text: 'Orders'),
              GButton(icon: LineIcons.user, text: 'Profile'),
            ],
            textStyle: TextStyle(fontSize: 18),
          ),
        ),
      ),
    );
  }
}
