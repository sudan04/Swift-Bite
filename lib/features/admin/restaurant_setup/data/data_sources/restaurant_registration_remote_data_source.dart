import 'dart:convert';
import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:http/http.dart' as http;
import 'package:swift_bite/core/constants/firebase_constants/collections/firebase_collections.dart';
import 'package:swift_bite/core/constants/firebase_constants/photo_upload.dart';
import 'package:swift_bite/core/error/exceptions/server_exception.dart';
import 'package:swift_bite/features/admin/restaurant_setup/data/models/restaurant_model.dart';

abstract class RestaurantRegistrationDataSource {
  Future<String> uploadRestaurantPhoto(File photo);
  Future<void> registerRestaurant(RestaurantModel restaurant);
  Future<RestaurantModel?> getRestaurant();
}

class RestaurantRegistrationDataSourceImpl
    implements RestaurantRegistrationDataSource {
  final FirebaseFirestore firestore;
  final http.Client httpClient;

  RestaurantRegistrationDataSourceImpl({
    required this.firestore,
    required this.httpClient,
  });

  @override
  Future<String> uploadRestaurantPhoto(File photo) async {
    final uri = Uri.parse(
      'https://api.cloudinary.com/v1_1/${PhotoUpload.cloudName}/image/upload',
    );
    final request = http.MultipartRequest('POST', uri)
      ..fields['upload_preset'] = PhotoUpload.uploadPreset
      ..files.add(await http.MultipartFile.fromPath('file', photo.path));

    final streamed = await httpClient.send(request);
    final response = await http.Response.fromStream(streamed);

    if (response.statusCode != 200) {
      throw ServerException('Photo upload failed (${response.statusCode})');
    }

    final body = jsonDecode(response.body) as Map<String, dynamic>;
    return body['secure_url'] as String;
  }

  @override
  Future<void> registerRestaurant(RestaurantModel restaurant) async {
    try {
      await firestore
          .collection(FirebaseCollections.restaurantCollection)
          .doc(FirebaseCollections.restaurantDocument)
          .set(restaurant.toJson(), SetOptions(merge: true));
    } on FirebaseException catch (e) {
      throw ServerException(e.message ?? 'Failed to save restaurant');
    }
  }

  @override
  Future<RestaurantModel?> getRestaurant() async {
    try {
      final snapshot = await firestore
          .collection(FirebaseCollections.restaurantCollection)
          .doc(FirebaseCollections.restaurantDocument)
          .get();

      if (!snapshot.exists || snapshot.data() == null) {
        return null;
      }

      return RestaurantModel.fromJson(
        FirebaseCollections.restaurantDocument,
        snapshot.data()!,
      );
    } on FirebaseException catch (e) {
      throw ServerException(e.message ?? 'Failed to load restaurant');
    }
  }
}
