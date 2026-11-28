import 'dart:async';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:swift_bite/core/constants/app_strings.dart';
import 'package:swift_bite/core/common/widgets/responsive_content.dart';
import 'package:swift_bite/core/navigation/auth_navigation.dart';
import 'package:swift_bite/core/services/SharedPrefsService.dart';
import 'package:swift_bite/core/theme/app_palette.dart';
import 'package:swift_bite/features/auth/presentation/screens/login_screen.dart';
import 'package:swift_bite/features/auth/presentation/screens/onboarding_screens.dart';
import 'package:swift_bite/features/auth/presentation/widgets/progress_line.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _decideNextScreen();
  }

  Future<void> _decideNextScreen() async {
    await Future.delayed(const Duration(milliseconds: 1000));

    if (!mounted) return;

    if (!SharedPrefsService.isOnboardingCompleted) {
      _navigate(const OnboardingScreens());
      return;
    }

    if (!SharedPrefsService.isLoggedIn ||
        FirebaseAuth.instance.currentUser == null) {
      await SharedPrefsService.logout();
      _navigate(const LoginScreen());
      return;
    }

    final didNavigate = AuthNavigation.replaceWithRoleHome(
      context,
      SharedPrefsService.userRole ?? '',
    );
    if (!didNavigate) {
      await SharedPrefsService.logout();
      _navigate(const LoginScreen());
      return;
    }
  }

  void _navigate(Widget screen) {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => screen),
    );
  }

  @override
  Widget build(BuildContext context) {
    final p = AppPalette.of(context);

    return Scaffold(
      backgroundColor: p.brandOrange,
      body: Center(
        child: ResponsiveContent(
          maxWidth: 500,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                height: 150,
                width: 150,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(35),
                ),
                child: Image.asset("assets/images/core/swift_bite_logo.png"),
              ),
              const SizedBox(height: 20),
              Text(
                AppStrings.appName,
                style: const TextStyle(
                  color: Color(0xFF1E293B),
                  fontSize: 36,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 15),
              const Text(
                "Food delivered fast",
                style: TextStyle(color: Color(0xFF1E293B), fontSize: 20),
              ),
              const SizedBox(height: 80),
              const ProgressLine(),
            ],
          ),
        ),
      ),
    );
  }
}
