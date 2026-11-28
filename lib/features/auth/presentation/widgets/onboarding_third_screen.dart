import 'package:flutter/material.dart';
import 'package:swift_bite/core/theme/app_palette.dart';

class OnboardingThirdScreen extends StatelessWidget {
  const OnboardingThirdScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final palette = AppPalette.of(context);
    return Container(
      margin: EdgeInsets.symmetric(vertical: 20, horizontal: 10),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
              padding: EdgeInsets.all(8),
              color: palette.surface2,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    "Pay your way",
                    style: TextStyle(
                      color: palette.textSecondary,
                      fontSize: 18,
                    ),
                  ),
                  SizedBox(height: 15),
                  PaymentMethodTile(
                    title: "Khalti",
                    iconText: "💜",
                    titleColor: palette.brandPurple,
                  ),

                  PaymentMethodTile(
                    title: "eSewa",
                    iconText: "🟢",
                    titleColor: palette.brandGreen,
                  ),
                  PaymentMethodTile(
                    title: "Cash on delivery",
                    iconText: "💵",
                    titleColor: palette.brandBlue,
                  ),
                ],
              ),
            ),

            SizedBox(height: 30),

            Text(
              "Easy payments, happy eating",
              style: TextStyle(
                color: palette.textPrimary,
                fontSize: 30,
                fontWeight: FontWeight.bold,
              ),
            ),

            SizedBox(height: 20),

            Text(
              "Pay with Khalti, eSewa, or cash on delivery. Secure, fast, and built for Nepal. Track your rider live on the map.",
              style: TextStyle(color: palette.textSecondary, fontSize: 20),
              softWrap: true,
            ),
          ],
        ),
      ),
    );
  }
}

class PaymentMethodTile extends StatelessWidget {
  const PaymentMethodTile({
    super.key,
    required this.titleColor,
    required this.title,
    required this.iconText,
  });
  final Color titleColor;
  final String title;
  final String iconText;

  @override
  Widget build(BuildContext context) {
    final palette = AppPalette.of(context);
    return Container(
      margin: EdgeInsets.symmetric(vertical: 6, horizontal: 6),
      decoration: BoxDecoration(
        color: palette.surface1,
        borderRadius: BorderRadius.circular(12),
      ),
      child: ListTile(
        contentPadding: EdgeInsets.symmetric(vertical: 6, horizontal: 8),
        leading: Text(iconText, style: TextStyle(fontSize: 22)),
        title: Text(
          title,
          style: TextStyle(
            fontSize: 22,
            color: titleColor,
            fontWeight: FontWeight.bold,
          ),
        ),
        trailing: Icon(Icons.done, color: palette.brandGreen),
      ),
    );
  }
}
