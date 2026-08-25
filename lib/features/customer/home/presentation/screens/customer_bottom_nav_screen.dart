import 'package:flutter/material.dart';
import 'package:google_nav_bar/google_nav_bar.dart';
import 'package:line_icons/line_icons.dart';
import 'package:swift_bite/features/customer/home/presentation/screens/customer_home_screen.dart';
import 'package:swift_bite/features/customer/home/presentation/screens/customer_profile_screen.dart';
import 'package:swift_bite/features/customer/home/presentation/screens/explore_screen.dart';
import 'package:swift_bite/features/customer/home/presentation/screens/my_orders_screen.dart';

class CustomerBottomNavScreen extends StatefulWidget {
  const CustomerBottomNavScreen({super.key});

  @override
  State<CustomerBottomNavScreen> createState() =>
      _CustomerBottomNavScreenState();
}

class _CustomerBottomNavScreenState extends State<CustomerBottomNavScreen> {
  int selectedIndex = 0;

  final pages = [
    const CustomerHomeScreen(),
    const ExploreScreen(),
    const MyOrdersScreen(),
    const CustomerProfileScreen(),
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
              GButton(icon: LineIcons.search, text: 'Explore'),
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
