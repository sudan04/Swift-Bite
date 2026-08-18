import 'package:flutter/material.dart';
import 'package:google_nav_bar/google_nav_bar.dart';
import 'package:line_icons/line_icons.dart';
import 'package:swift_bite/features/restaurant/presentation/screens/menu_items.dart';
import 'package:swift_bite/features/restaurant/presentation/screens/orders.dart';
import 'package:swift_bite/features/restaurant/presentation/screens/restaurant_dashboard.dart';
import 'package:swift_bite/features/restaurant/presentation/screens/restaurant_profile.dart';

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
    const RestaurantProfile(),
    const Orders(),
    const MenuItems(),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: pages[selectedIndex],
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8),

          child: GNav(
            onTabChange: (value) => setState(() {
              selectedIndex = value;
            }),
            selectedIndex: selectedIndex,
            rippleColor: Colors.grey[800]!,
            hoverColor: Colors.grey[700]!,
            haptic: true,
            tabBorderRadius: 15,
            tabActiveBorder: Border.all(
              color: Colors.black,
              width: 1,
            ), // tab button border
            tabBorder: Border.all(
              color: Colors.grey,
              width: 1,
            ), // tab button border
            tabShadow: [
              BoxShadow(color: Colors.grey.withOpacity(0.5), blurRadius: 8),
            ], // tab button shadow
            curve: Curves.easeOutExpo, // tab animation curves
            duration: Duration(milliseconds: 300), // tab animation duration
            gap: 8, // the tab button gap between icon and text
            color: Colors.grey[800], // unselected icon color
            activeColor: const Color.fromARGB(255, 41, 9, 46), // selected icon and text color
            iconSize: 30, // tab button icon size
            tabBackgroundColor: Colors.purple.withOpacity(
              0.1,
            ), // selected tab background color
            padding: EdgeInsets.symmetric(
              horizontal: 20,
              vertical: 12,
            ), // navigation bar padding
            tabs: [
              GButton(icon: LineIcons.home, text: 'Home'),
              GButton(icon: LineIcons.shoppingBag, text: 'Orders'),
              GButton(icon: LineIcons.utensils, text: 'Menu'),
              GButton(icon: LineIcons.user, text: 'Profile'),
            ],
            textStyle: TextStyle(fontSize: 18),
          ),
        ),
      ),
    );
  }
} 
