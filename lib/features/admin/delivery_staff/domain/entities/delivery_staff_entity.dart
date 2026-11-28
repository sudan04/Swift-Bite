import 'package:cloud_firestore/cloud_firestore.dart';

class DeliveryStaffEntity {
  final String id;
  final String name;
  final String email;
  final String phone;
  final Timestamp? createdAt;

  const DeliveryStaffEntity({
    required this.id,
    required this.name,
    required this.email,
    required this.phone,
    this.createdAt,
  });
}
