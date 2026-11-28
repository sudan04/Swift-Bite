import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:swift_bite/core/constants/firebase_constants/collections/firebase_collections.dart';
import 'package:swift_bite/core/services/SharedPrefsService.dart';

Future<bool> hasRestaurantRegistered() async {
  final user = FirebaseAuth.instance.currentUser;

  if (user == null) {
    return false;
  }

  final restaurantData = await FirebaseFirestore.instance
      .collection(FirebaseCollections.restaurantCollection)
      .doc(FirebaseCollections.restaurantDocument)
      .get();

  final registered = restaurantData.exists;

  await SharedPrefsService.setRestaurantRegistered(registered);

  return registered;
}
