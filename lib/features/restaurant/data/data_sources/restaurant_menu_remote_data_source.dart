// data/datasources/restaurant_menu_remote_data_source.dart
import 'dart:convert';
import 'dart:io';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:http/http.dart' as http;
import 'package:swift_bite/core/constants/firebase_constants/photo_upload.dart';
import 'package:swift_bite/core/error/exceptions/server_exception.dart';

import '../models/menu_item_model.dart';

abstract class RestaurantMenuRemoteDataSource {
  Future<String> addMenuItem({
    required String restaurantId,
    required MenuItemModel item,
  });

  Future<List<MenuItemModel>> getAllMenuItems(String restaurantId);

  Stream<List<MenuItemModel>> watchMenuItems(String restaurantId);

  Future<void> updateMenuItem({
    required String restaurantId,
    required MenuItemModel item,
  });

  Future<void> updateMenuItemAvailability({
    required String restaurantId,
    required String itemId,
    required bool isAvailable,
  });

  Future<void> deleteMenuItemById({
    required String restaurantId,
    required String itemId,
  });

  Future<String> uploadMenuItemPhoto(File photo);
}

class RestaurantMenuRemoteDataSourceImpl
    implements RestaurantMenuRemoteDataSource {
  final FirebaseFirestore firestore;
  final http.Client client;

  static const _cloudName = PhotoUpload.cloudName;
  static const _uploadPreset = PhotoUpload.uploadPreset;

  RestaurantMenuRemoteDataSourceImpl({
    required this.firestore,
    required this.client,
  });

  CollectionReference<Map<String, dynamic>> _menuCollection(
    String restaurantId,
  ) => firestore
      .collection('restaurants')
      .doc(restaurantId)
      .collection('menuItems');

  @override
  Future<String> addMenuItem({
    required String restaurantId,
    required MenuItemModel item,
  }) async {
    try {
      final docRef = await _menuCollection(restaurantId).add(item.toJson());
      return docRef.id;
    } on FirebaseException catch (e) {
      throw ServerException(e.message ?? 'Failed to add menu item');
    }
  }

  @override
  Future<List<MenuItemModel>> getAllMenuItems(String restaurantId) async {
    try {
      final snapshot = await _menuCollection(restaurantId).get();
      return snapshot.docs
          .map((doc) => MenuItemModel.fromJson(doc.id, doc.data()))
          .toList();
    } on FirebaseException catch (e) {
      throw ServerException(e.message ?? 'Failed to fetch menu items');
    }
  }

  @override
  Stream<List<MenuItemModel>> watchMenuItems(String restaurantId) {
    print('🔥 Watching menu for restaurant: $restaurantId');
    return _menuCollection(restaurantId).snapshots().map((snapshot) {
      print('📦 Firestore snapshot received: ${snapshot.docs.length} docs');
      return snapshot.docs.map((doc) {
        print('📄 Document ID: ${doc.id}');
        return MenuItemModel.fromJson(doc.id, doc.data());
      }).toList();
    });
  }

  @override
  Future<void> updateMenuItem({
    required String restaurantId,
    required MenuItemModel item,
  }) async {
    if (item.id == null) {
      throw ServerException('Cannot update a menu item with no id');
    }
    try {
      await _menuCollection(restaurantId).doc(item.id).update(item.toJson());
    } on FirebaseException catch (e) {
      throw ServerException(e.message ?? 'Failed to update menu item');
    }
  }

  @override
  Future<void> updateMenuItemAvailability({
    required String restaurantId,
    required String itemId,
    required bool isAvailable,
  }) async {
    try {
      await _menuCollection(
        restaurantId,
      ).doc(itemId).update({'isAvailable': isAvailable});
    } on FirebaseException catch (e) {
      throw ServerException(e.message ?? 'Failed to update availability');
    }
  }

  @override
  Future<void> deleteMenuItemById({
    required String restaurantId,
    required String itemId,
  }) async {
    try {
      await _menuCollection(restaurantId).doc(itemId).delete();
    } on FirebaseException catch (e) {
      throw ServerException(e.message ?? 'Failed to delete menu item');
    }
  }

  @override
  Future<String> uploadMenuItemPhoto(File photo) async {
    final uri = Uri.parse(
      'https://api.cloudinary.com/v1_1/$_cloudName/image/upload',
    );
    final request = http.MultipartRequest('POST', uri)
      ..fields['upload_preset'] = _uploadPreset
      ..files.add(await http.MultipartFile.fromPath('file', photo.path));

    final streamed = await client.send(request);
    final response = await http.Response.fromStream(streamed);

    if (response.statusCode != 200) {
      throw ServerException('Photo upload failed (${response.statusCode})');
    }

    final body = jsonDecode(response.body) as Map<String, dynamic>;
    return body['secure_url'] as String;
  }
}
