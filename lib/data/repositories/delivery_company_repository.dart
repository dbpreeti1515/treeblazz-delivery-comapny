import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:tb_company/data/exceptions/firebase_exception.dart';
import 'package:tb_company/data/exceptions/format_exception.dart';
import 'package:tb_company/data/exceptions/platform_exception_handler.dart';
import 'package:tb_company/data/models/deliveryCompanyModel.dart';

import 'auth_repository.dart';

class DeliveryCompanyRepository extends GetxController {
  static DeliveryCompanyRepository get instance => Get.find();

  final FirebaseFirestore _db = FirebaseFirestore.instance;

  // Function to store user data in Firestore.
  Future<void> saveDeliverCompanyRecord(DeliveryCompanyModel user) async {
    try {
      await _db.collection("DeliveryCompany").doc(user.id).set(user.toJson());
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
  Future<DeliveryCompanyModel> fetchDeliveryCompanyDetails(String id) async {
    try {
      final documentSnapshot = await _db
          .collection("DeliveryCompany")
          .doc(id)
          .get();
      if (documentSnapshot.exists) {
        return DeliveryCompanyModel.fromFirestore(documentSnapshot);
      } else {
        return DeliveryCompanyModel.empty();
      }
    } on FirebaseException catch (e) {
      throw AppFirebaseException(e.code).message;
    } on FormatException catch (_) {
      throw const FormatExceptionHandler();
    } on PlatformException catch (e) {
      throw PlatformExceptionHandler(e.code).message;
    } catch (e,stackTrace) {
      throw 'Something wen wrong. Please try again and $stackTrace';
    }
  }
Future<DeliveryCompanyModel> fetchDeliveryCompanyDetailsByEmail(String email) async {
  try {
    final querySnapshot = await _db
        .collection("DeliveryCompany")
        .where("email", isEqualTo: email)
        .get();
    if (querySnapshot.docs.isNotEmpty) {
      return DeliveryCompanyModel.fromFirestore(querySnapshot.docs.first);
    } else {
      return DeliveryCompanyModel.empty();
    }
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
  Future<bool> isUserEmail(String email) async {
    try {
      final querySnapshot = await _db
          .collection("Users")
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
  Future<bool> isStoreEmail(String email) async {
    try {
      final querySnapshot = await _db
          .collection("Stores")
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

  Future<void> updateSingleField(Map<String, dynamic> json) async {
    try {
      await _db
          .collection("DeliveryCompany")
          .doc(AuthRepository.instance.authUser?.uid)
          .update(json);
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

  // Upload any Image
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
}
