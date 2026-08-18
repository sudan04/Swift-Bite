import 'package:flutter/material.dart';

class OnboardingThirdScreen extends StatelessWidget {
  const OnboardingThirdScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(vertical: 20, horizontal: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            padding: EdgeInsets.all(8),
            color: Color(0xffFFFFFF),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  "Pay your way",
                  style: TextStyle(color: Color(0xff64748B), fontSize: 18),
                ),
                SizedBox(height: 15),
                PaymentMethodTile(
                  title: "Khalti",
                  iconText: "💜",
                  titleColor: Colors.blue,
                ),

                PaymentMethodTile(
                  title: "eSewa",
                  iconText: "🟢",
                  titleColor: Color(0xff83BE99),
                ),
                PaymentMethodTile(
                  title: "Cash on delivery",
                  iconText: "💵",
                  titleColor: Colors.blue,
                ),
              ],
            ),
          ),

          SizedBox(height: 30),

          Text(
            "Easy payments, happy eating",
            style: TextStyle(
              color: Color(0xff1E293B),
              fontSize: 30,
              fontWeight: FontWeight.bold,
            ),
          ),

          SizedBox(height: 20),

          Text(
            "Pay with Khalti, eSewa, or cash on delivery. Secure, fast, and built for Nepal. Track your rider live on the map.",
            style: TextStyle(color: Color(0xff707F95), fontSize: 20),
            maxLines: 4,
            softWrap: true,
            overflow: TextOverflow.ellipsis,  
          ),
        ],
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
    return Container(
      margin: EdgeInsets.symmetric(vertical: 6, horizontal: 6),
      decoration: BoxDecoration(
        color: Color(0xffF5F3FF),
        borderRadius: BorderRadius.circular(12),
      ),
      child: ListTile(
        contentPadding: EdgeInsets.symmetric(vertical: 6, horizontal: 8),
        leading: Text(iconText, style: TextStyle(fontSize: 22)),
        title: Text(
          title,
          style: TextStyle(
            fontSize: 22,
            color: Colors.blue,
            fontWeight: FontWeight.bold,
          ),
        ),
        trailing: Icon(Icons.done, color: Color(0xffA7D7C0)),
      ),
    );
  }
}
