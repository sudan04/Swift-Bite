import 'package:swift_bite/features/admin/delivery_staff/domain/entities/delivery_staff_entity.dart';

abstract interface class DeliveryStaffRepository {
  Stream<List<DeliveryStaffEntity>> watchDeliveryStaff();

  Future<void> createDeliveryStaff({
    required String name,
    required String email,
    required String phone,
    required String password,
  });

  Future<void> updateDeliveryStaff({
    required String id,
    required String name,
    required String email,
    required String phone,
  });

  Future<void> deleteDeliveryStaff(String id);
}
