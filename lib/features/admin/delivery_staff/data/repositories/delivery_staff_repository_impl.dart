import 'package:swift_bite/features/admin/delivery_staff/data/data_sources/delivery_staff_remote_data_source.dart';
import 'package:swift_bite/features/admin/delivery_staff/domain/entities/delivery_staff_entity.dart';
import 'package:swift_bite/features/admin/delivery_staff/domain/repositories/delivery_staff_repository.dart';

class DeliveryStaffRepositoryImpl implements DeliveryStaffRepository {
  final DeliveryStaffRemoteDataSource dataSource;

  DeliveryStaffRepositoryImpl({required this.dataSource});

  @override
  Stream<List<DeliveryStaffEntity>> watchDeliveryStaff() =>
      dataSource.watchDeliveryStaff();

  @override
  Future<void> createDeliveryStaff({
    required String name,
    required String email,
    required String phone,
    required String password,
  }) {
    return dataSource.createDeliveryStaff(
      name: name,
      email: email,
      phone: phone,
      password: password,
    );
  }

  @override
  Future<void> updateDeliveryStaff({
    required String id,
    required String name,
    required String email,
    required String phone,
  }) {
    return dataSource.updateDeliveryStaff(
      id: id,
      name: name,
      email: email,
      phone: phone,
    );
  }

  @override
  Future<void> deleteDeliveryStaff(String id) =>
      dataSource.deleteDeliveryStaff(id);
}
