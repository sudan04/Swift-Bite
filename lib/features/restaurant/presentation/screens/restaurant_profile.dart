import 'package:flutter/material.dart';

class RestaurantProfile extends StatelessWidget {
  const RestaurantProfile({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Text("Restaurant Profile", style: TextStyle(fontSize: 24)),
      ),
    );
  }
}
