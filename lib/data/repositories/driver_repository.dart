import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:tb_company/data/exceptions/firebase_exception.dart';
import 'package:tb_company/data/exceptions/format_exception.dart';
import 'package:tb_company/data/exceptions/platform_exception_handler.dart';
import 'package:tb_company/data/models/driver_model.dart';
import 'package:tb_company/data/models/user_model.dart';

import 'auth_repository.dart';

class DriverRepository extends GetxController {
  static DriverRepository get instance => Get.find();
  final _db = FirebaseFirestore.instance;
  final companyId = AuthRepository.instance.authUser!.uid;



  // Function to store user data in Firestore.
  Future<void> saveDriverRecord(DriverModel user) async {
    try {
      await _db.collection("Drivers").doc(user.id).set(user.toJson());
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
      final documentSnapshot = await _db
          .collection("Drivers")
          .doc(id)
          .get();
      if (documentSnapshot.exists) {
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
    } catch (e,stackTrace) {
      throw 'Something wen wrong. Please try again and $stackTrace';
    }
  }
  Future<List<DriverModel>> fetchDrivers() async {
    try {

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

}
