import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:swift_bite/core/theme/app_palette.dart';

class OnboardingFirstScreen extends StatelessWidget {
  const OnboardingFirstScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final p = AppPalette.of(context);
    return Container(
      margin: EdgeInsets.symmetric(vertical: 20, horizontal: 10),
      child: SingleChildScrollView(
        child: Column(
          children: [
            Lottie.asset(
              "assets/lotties/food_courier.json",
              height: (MediaQuery.sizeOf(context).height * 0.3).clamp(170, 250),
            ),

            SizedBox(height: 15),

            Container(
              width: (MediaQuery.widthOf(context) * 0.5).clamp(200, 320),
              height: 30,
              decoration: BoxDecoration(
                color: p.brandOrange,
                borderRadius: BorderRadius.circular(17),
              ),
              child: Center(
                child: Text(
                  "Delivered in 30 min",
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: Color(0xFF1E293B),
                    fontSize: 16,
                  ),
                ),
              ),
            ),

            SizedBox(height: 30),

            Text(
              "Fast delivery to your door",
              style: TextStyle(
                color: p.textPrimary,
                fontSize: 30,
                fontWeight: FontWeight.bold,
              ),
            ),

            SizedBox(height: 20),

            Text(
              "Order from your favourite local restaurants and get food delivered in minutes, right here in Kathmandu.",
              style: TextStyle(color: p.textSecondary, fontSize: 20),
              softWrap: true,
            ),
          ],
        ),
      ),
    );
  }
}
