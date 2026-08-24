import 'dart:convert';
import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:http/http.dart' as http;
import 'package:swift_bite/core/constants/firebase_constants/collections/firebase_collections.dart';
import 'package:swift_bite/core/constants/firebase_constants/photo_upload.dart';
import 'package:swift_bite/core/error/exceptions/server_exception.dart';
import 'package:swift_bite/features/restaurant_registration/data/models/restaurant_model.dart';

abstract class RestaurantRegistrationDataSource {
  Future<String> uploadRestaurantPhoto(File photo);
  Future<void> registerRestaurant(RestaurantModel restaurant);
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
      print(restaurant.toString());
      await firestore
          .collection(FirebaseCollections.restaurantCollection)
          .doc(restaurant.id)
          .set(restaurant.toJson());
    } on FirebaseException catch (e) {
      throw ServerException(e.message ?? 'Failed to save restaurant');
    }
  }
}
