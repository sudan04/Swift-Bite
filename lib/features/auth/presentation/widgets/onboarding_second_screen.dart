import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:swift_bite/core/theme/app_palette.dart';

class OnboardingSecondScreen extends StatelessWidget {
  const OnboardingSecondScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final p = AppPalette.of(context);
    return Container(
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(20)),
      margin: EdgeInsets.symmetric(vertical: 20, horizontal: 10),
      child: Column(
        children: [
          Lottie.asset("assets/lotties/delivery_map.json", height: 250),
          SizedBox(height: 10),

          Container(
            width: MediaQuery.widthOf(context) * 0.5,
            height: 30,
            decoration: BoxDecoration(
              color: p.brandOrange,
              borderRadius: BorderRadius.circular(17),
            ),
            child: Center(
              child: Text(
                "Find nearby restaurants",
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.white, fontSize: 18),
              ),
            ),
          ),

          SizedBox(height: 30),

          Text(
            "Find the best food near you",
            style: TextStyle(
              color: Color(0xff1E293B),
              fontSize: 30,
              fontWeight: FontWeight.bold,
            ),
          ),

          SizedBox(height: 20),

          SingleChildScrollView(
            child: Text(
              "Browse hundreds of local restaurants around Kathmandu. Filter by cuisine, rating, or delivery time and order in seconds.",
              style: TextStyle(color: Color(0xff707F95), fontSize: 20),
              maxLines: 4,
              softWrap: true,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }
}
