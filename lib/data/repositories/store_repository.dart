import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/services.dart';

import '../exceptions/firebase_exception.dart';
import '../exceptions/format_exception.dart';
import '../exceptions/platform_exception_handler.dart';
import '../models/store_model.dart';

class StoreRepository {

  final FirebaseFirestore _db = FirebaseFirestore.instance;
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
  Future<StoreModel> fetchStoreDetailsById(String storeId) async {
    try {
      final documentSnapshot = await _db
          .collection("Stores")
          .doc(storeId)
          .get();

      if (documentSnapshot.exists) {
        return StoreModel.fromFirestore(documentSnapshot);
      } else {
        return StoreModel.empty();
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

}