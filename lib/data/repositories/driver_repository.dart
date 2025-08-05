
import 'dart:io';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:image_picker/image_picker.dart';

import 'package:tb_company/data/exceptions/firebase_exception.dart';
import 'package:tb_company/data/exceptions/format_exception.dart';
import 'package:tb_company/data/exceptions/platform_exception_handler.dart';
import 'package:tb_company/data/models/driver_model.dart';
import 'package:tb_company/data/models/deliveryCompanyModel.dart';
import 'package:tb_company/data/repositories/auth_repository.dart';



class DriverRepository extends GetxController {
  static DriverRepository get instance => Get.find();
  final _db = FirebaseFirestore.instance;




  // Function to store user data in Firestore.
  Future<void> saveDriverRecord(DriverModel user) async {
    try {
      await _db.collection("Drivers").doc(user.driverId).set(user.toJson());
    } on FirebaseException catch (e) {
      throw AppFirebaseException(e.code).message;
    } on FormatException catch (_) {
      throw const FormatExceptionHandler();
    } on PlatformException catch (e) {
      throw PlatformExceptionHandler(e.code).message;
    } catch (e) {
      throw 'Something wen wrong. Please try again';
    }
  }

  // Function to fetch store data based on id,
  Future<DriverModel> fetchDriverDetailsId(String id) async {
    try {
      final querySnapshot = await _db
          .collection("Drivers")
          .where('driverId', isEqualTo: id)
          .get();

      if (querySnapshot.docs.isNotEmpty) {
        final documentSnapshot = querySnapshot.docs.first;
        return DriverModel.fromSnapshot(documentSnapshot);
      } else {
        return DriverModel.empty();
      }
    } on FirebaseException catch (e) {
      throw AppFirebaseException(e.code).message;
    } on FormatException catch (_) {
      throw const FormatExceptionHandler();
    } on PlatformException catch (e) {
      throw PlatformExceptionHandler(e.code).message;
    } catch (e, stackTrace) {
      throw 'Something went wrong. Please try again. $stackTrace';
    }
  }

  Future<List<DriverModel>> fetchDrivers() async {
    try {
       final companyId = AuthRepository.instance.authUser!.uid;

      final result = await _db
          .collection("Drivers")
          .where("companyId", isEqualTo: companyId)
          .get();

      return result.docs.map((e) => DriverModel.fromSnapshot(e)).toList();
    } on FirebaseException catch (e) {
      throw AppFirebaseException(e.code).message;
    } on FormatException catch (_) {
      throw const FormatExceptionHandler();
    } on PlatformException catch (e) {
      throw PlatformExceptionHandler(e.code).message;
    } catch (e,stackTrace) {
      // Handle error gracefully
      // You can log the error or show a message to the user
      // For example, you can use a logging package or print the error
      // print('Error: $e');
      print('Stack trace: $stackTrace');
      // rethrow;
      print (e);
      throw 'Something went wrong. Please try again';
    }
  }
  Future<bool> isDriverExitsEmail(String email) async {
    try {
      final querySnapshot = await _db
          .collection("Drivers")
          .where("email", isEqualTo: email)
          .get();
      return querySnapshot.docs.isNotEmpty;
    } on FirebaseException catch (e) {
      throw AppFirebaseException(e.code).message;
    } on FormatException catch (_) {
      throw const FormatExceptionHandler();
    } on PlatformException catch (e) {
      throw PlatformExceptionHandler(e.code).message;
    } catch (e) {
      throw 'Something went wrong. Please try again';
    }
  }

  Future<String> uploadImage(String path, XFile image) async {
    try {
      final ref = FirebaseStorage.instance.ref(path).child(image.name);
      await ref.putFile(File(image.path));
      final url = await ref.getDownloadURL();
      return url;
    } on FirebaseException catch (e) {
      throw AppFirebaseException(e.code).message;
    } on FormatException catch (_) {
      throw const FormatExceptionHandler();
    } on PlatformException catch (e) {
      throw PlatformExceptionHandler(e.code).message;
    } catch (e) {
      throw 'Something wen wrong. Please try again';
    }
  }
  Future<void> deleteImage(String imageUrl) async {
    if (imageUrl.isEmpty) {
      print("No image URL to delete, skipping.");
      return; // No image, nothing to delete
    }

    try {
      final uri = Uri.parse(imageUrl);

      final oIndex = uri.pathSegments.indexOf('o');
      if (oIndex == -1 || oIndex + 1 >= uri.pathSegments.length) {
        print('Invalid Firebase Storage URL: $imageUrl');
        return;
      }

      final encodedPath = uri.pathSegments[oIndex + 1];
      final storagePath = Uri.decodeFull(encodedPath);

      final ref = FirebaseStorage.instance.ref().child(storagePath);

      await ref.delete();

      print("Deleted image at $storagePath");
    } on FirebaseException catch (e) {
      if (e.code == 'object-not-found') {
        // File doesn't exist - treat as success and continue
        print("File to delete not found, ignoring error: ${e.message}");
        return;
      } else {
        print("FirebaseException deleting image: ${e.message}");
        rethrow;
      }
    } catch (e) {
      print("Failed to delete image: $e");
      rethrow;
    }
  }
  Future<void> updateSingleField(productId, Map<String, dynamic> json) async {
    try {
      await _db.collection("Drivers").doc(productId).update(json);
    } on FirebaseException catch (e) {
      throw AppFirebaseException(e.code).message;
    } on FormatException catch (_) {
      throw const FormatExceptionHandler();
    } on PlatformException catch (e) {
      throw PlatformExceptionHandler(e.code).message;
    } catch (e) {
      throw 'Something wen wrong. Please try again';
    }
  }
  Future<void> updateDriverDetails(DriverModel driver) async {
    try {

      print(driver.toJson());
      await _db
          .collection("Drivers")
          .doc(driver.driverId)
          .update(driver.toJson());
    } on FirebaseException catch (e) {
      throw AppFirebaseException(e.code).message;
    } on FormatException catch (_) {
      throw const FormatExceptionHandler();
    } on PlatformException catch (e) {
      throw PlatformExceptionHandler(e.code).message;
    } catch (e) {
      throw 'Something wen wrong. Please try again';
    }
  }


}
