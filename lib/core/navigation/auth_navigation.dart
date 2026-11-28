import 'package:flutter/material.dart';
import 'package:swift_bite/core/common/models/user_roles.dart';
import 'package:swift_bite/core/services/SharedPrefsService.dart';
import 'package:swift_bite/features/customer/presentation/navigation/customer_bottom_nav_screen.dart';
import 'package:swift_bite/features/delivery/presentation/screens/delivery_home_screen.dart';
import 'package:swift_bite/features/admin/presentation/navigation/restaurant_bottom_nav_screen.dart';
import 'package:swift_bite/features/admin/restaurant_setup/presentation/screens/restaurant_registratrion_screen.dart';

class AuthNavigation {
  const AuthNavigation._();

  static Widget? destinationForRole(String role) {
    switch (role) {
      case UserRoles.admin:
        return SharedPrefsService.hasRestaurantRegistered
            ? const RestaurantBottomNavScreen()
            : const RestaurantRegistrationScreen();
      case UserRoles.customer:
        return const CustomerBottomNavScreen();
      case UserRoles.delivery:
        return const DeliveryHomeScreen();
      default:
        return null;
    }
  }

  static bool replaceWithRoleHome(BuildContext context, String role) {
    final destination = destinationForRole(role);
    if (destination == null || !context.mounted) return false;

    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (_) => destination),
      (_) => false,
    );
    return true;
  }
}
