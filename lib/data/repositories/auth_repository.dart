import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:flutter_facebook_auth/flutter_facebook_auth.dart';
import 'package:tb_company/data/exceptions/firebase_auth_exception.dart';
import 'package:tb_company/data/exceptions/firebase_exception.dart';
import 'package:tb_company/data/exceptions/format_exception.dart';
import 'package:tb_company/data/exceptions/platform_exception_handler.dart';
import 'package:tb_company/features/dynamic/auth/view/screen/signin_screen.dart';
import 'package:tb_company/features/dynamic/auth/view/screen/verify_email_screen.dart';
import 'package:tb_company/features/static/navigation%20menu/view/app_navigation_menu.dart';
import 'package:tb_company/features/static/onboarding/view/screen/on_boarding_screen.dart';
import 'package:tb_company/features/static/splash/screens/splash_intro_screen.dart';

import '../../controllers/user_controller.dart';
import '../datasources/local/storage_utility.dart';

class AuthRepository extends GetxController {
  static AuthRepository get instance => Get.find();

  // variables
  final deviceStorage = GetStorage();
  final _auth = FirebaseAuth.instance;
  User? get authUser => _auth.currentUser;
  final userController = Get.put(UserController());

  // Called from main.dart  on app launch
  @override
  void onReady() {
    // Redirect to the appropriate screen
    SplashScreen.startTimer();
    super.onReady();
  }

  // Function to share the Relevant Screen
  screenRedirect() async {
    final user = _auth.currentUser;

    if (user != null) {
      // If the user is logged in
      if (user.emailVerified) {
        userController.fetchDeliveryCompanyData();
        // Initialize User Specific Data
        await AppLocalStorage.init(user.uid);
        // If the user's email is verified, navigate to the Navigation Menu
        Get.offAll(() => const NavigationMenu());
      } else {
        // If the user's email is not verified, navigate to the VerifyEmailScreen
        Get.offAll(() => VerifyEmailScreen(email: _auth.currentUser?.email));
      }
    } else {
      // Local Storage
      deviceStorage.writeIfNull("isFirstTime", true);
      // Check if it's the first time launching the app
      deviceStorage.read("isFirstTime") != true
          ? Get.offAll(() => const SignInScreen())
          : Get.offAll(const OnboardingScreen());
    }
  }

  /*----------------------- Email & Password sign-in -------------------------------*/

  // [Email Authentication] - signIn
  Future<UserCredential> signinWithEmailAndPassword(
      String email, String password) async {
    try {
      return await _auth.signInWithEmailAndPassword(
          email: email, password: password);
    } on FirebaseAuthException catch (e) {
      throw AppFirebaseAuthException(e.code).message;
    } on FirebaseException catch (e) {
      throw AppFirebaseException(e.code).message;
    } on FormatException catch (_) {
      throw const FormatExceptionHandler();
    } on PlatformException catch (e) {
      throw PlatformExceptionHandler(e.code).message;
    } catch (e, stackTrace) {
      throw 'An unknown error occurred: $e and $stackTrace';
    }
  }

  // [Email Authentication] - REGISTER
  Future<UserCredential> registerWithEmailAndPassword(
      String email, String password) async {
    try {
      return await _auth.createUserWithEmailAndPassword(
          email: email, password: password);
    } on FirebaseAuthException catch (e) {
      throw AppFirebaseAuthException(e.code).message;
    } on FirebaseException catch (e) {
      throw AppFirebaseException(e.code).message;
    } on FormatException catch (_) {
      throw const FormatExceptionHandler();
    } on PlatformException catch (e) {
      throw PlatformExceptionHandler(e.code).message;
    } catch (e) {
      throw 'An unknown error occurred: $e';
    }
  }

  // [ReAuthentication] - ReAuthenticate User
  Future<void> sendEmailVerification() async {
    try {
      await _auth.currentUser?.sendEmailVerification();
    } on FirebaseAuthException catch (e) {
      throw AppFirebaseAuthException(e.code).message;
    } on FirebaseException catch (e) {
      throw AppFirebaseException(e.code).message;
    } on FormatException catch (_) {
      throw const FormatExceptionHandler();
    } on PlatformException catch (e) {
      throw PlatformExceptionHandler(e.code).message;
    } catch (e) {
      throw 'An unknown error occurred: $e';
    }
  }

  // [Email Verification] - MAIL VERIFICATION

  // [Email Authentication] - FORGET PASSWORD

  /*----------------------- Socail sign-in ------------------------------------------------*/

  // [Google Authentication] - GOOGLE
  Future<UserCredential?> signInWIthGoogle() async {
    try {
      final googleSignIn = GoogleSignIn(
        scopes: [
          'email',
          'https://www.googleapis.com/auth/userinfo.profile',
          'https://www.googleapis.com/auth/userinfo.email',
        ],
        clientId: '170460970342-8pjqcm104qiotmua5o3qalt3t3o9q1dt.apps.googleusercontent.com',
      );

      await googleSignIn.signOut(); // Important: reset session
      final GoogleSignInAccount? googleUser = await googleSignIn.signIn();

      if (googleUser == null) {
        throw Exception("Google sign-in aborted by user");
      }

      final GoogleSignInAuthentication googleAuth = await googleUser.authentication;

      if (googleAuth.idToken == null || googleAuth.accessToken == null) {
        throw Exception("Missing Google ID or Access Token");
      }

      final credential = GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );

      return await FirebaseAuth.instance.signInWithCredential(credential);
    } on FirebaseAuthException catch (e, stackTrace) {
      if (kDebugMode) {
        print("FirebaseAuthException: $e and $stackTrace");
      }
      throw AppFirebaseAuthException(e.code).message;
    } on FirebaseException catch (e, stackTrace) {
      if (kDebugMode) {
        print("FirebaseException: $e and $stackTrace");
      }
      throw AppFirebaseException(e.code).message;
    } on FormatException catch (_, stackTrace) {
      if (kDebugMode) {
        print("FormatException: $stackTrace");
      }
      throw const FormatExceptionHandler();
    } on PlatformException catch (e, stackTrace) {
      if (kDebugMode) {
        print("PlatformException: $e and $stackTrace");
      }
      throw PlatformExceptionHandler(e.code).message;
    } catch (e) {
      throw 'An unknown error occurred: $e';
    }
  }


  // [Facebook Authentication] - FACEBOOK
  Future<UserCredential?> signInWithFacebook() async {
    try {
      final LoginResult result = await FacebookAuth.instance.login(
        permissions: ['email', 'public_profile'],
      );

      if (result.status == LoginStatus.success) {
        final OAuthCredential credential = FacebookAuthProvider.credential(result.accessToken!.tokenString);
        return await FirebaseAuth.instance.signInWithCredential(credential);
      } else if (result.status == LoginStatus.cancelled) {
        throw Exception('Facebook sign-in cancelled');
      } else {
        throw Exception('Facebook sign-in failed: ${result.message}');
      }
    } on FirebaseAuthException catch (e, stackTrace) {
      if (kDebugMode) {
        debugPrint("FirebaseAuthException: $e and $stackTrace");
      }
      throw AppFirebaseAuthException(e.code).message;
    } on FirebaseException catch (e, stackTrace) {
      if (kDebugMode) {
        debugPrint("FirebaseException: $e and $stackTrace");
      }
      throw AppFirebaseException(e.code).message;
    } on FormatException catch (_, stackTrace) {
      if (kDebugMode) {
        debugPrint("FormatException: $stackTrace");
      }
      throw const FormatExceptionHandler();
    } on PlatformException catch (e, stackTrace) {
      if (kDebugMode) {
        debugPrint("PlatformException: $e and $stackTrace");
      }
      throw PlatformExceptionHandler(e.code).message;
    } catch (e) {
      throw 'An unknown error occurred: $e';
    }
  }

  /*------------------------ END sign-in ---------------------------------------------------*/

  // [LogoutUser] - valid for any authentication.
  Future<void> logout() async {
    try {
      // await GoogleSignIn().signOut();
      await FirebaseAuth.instance.signOut();
      Get.offAll(() => const SignInScreen());
    } on FirebaseAuthException catch (e) {
      throw AppFirebaseAuthException(e.code).message;
    } on FirebaseException catch (e) {
      throw AppFirebaseException(e.code).message;
    } on FormatException catch (_) {
      throw const FormatExceptionHandler();
    } on PlatformException catch (e) {
      throw PlatformExceptionHandler(e.code).message;
    } catch (e) {
      throw 'An unknown error occurred: $e';
    }
  }

// [Email Authentication] - FORGET PASSWORD
  Future<void> sendPasswordResetEmail(String email) async {
    try {
      await _auth.sendPasswordResetEmail(
        email: email,
      );
    } on FirebaseAuthException catch (e) {
      throw AppFirebaseAuthException(e.code).message;
    } on FirebaseException catch (e, stackTrace) {
      debugPrint("FirebaseException: $e and $stackTrace");
      throw AppFirebaseException(e.code).message;
    } on FormatException catch (_) {
      throw const FormatExceptionHandler();
    } on PlatformException catch (e) {
      throw PlatformExceptionHandler(e.code).message;
    } catch (e) {
      throw 'An unknown error occurred: $e';
    }
  }
  // [Change Password] - Change user password
  Future<void> changePassword(String oldPassword, newPassword) async {
    try {
      if (_auth.currentUser == null || _auth.currentUser!.email == null) {
        throw 'User not authenticated or email not available';
      }
      // Create a credential
      AuthCredential credential = EmailAuthProvider.credential(
        email: _auth.currentUser!.email!,
        password: oldPassword,
      );
      // Verifing User and If Verified Updating Password
      await _auth.currentUser?.reauthenticateWithCredential(credential).then(
            (value) =>
            _auth.currentUser?.updatePassword(newPassword).then((value) {
              // Redirecting
              Get.back();
            }),
      );
    } on FirebaseAuthException catch (e) {
      throw AppFirebaseAuthException(e.code).message;
    } on FirebaseException catch (e) {
      throw AppFirebaseException(e.code).message;
    } on FormatException catch (_) {
      throw const FormatExceptionHandler();
    } on PlatformException catch (e) {
      throw PlatformExceptionHandler(e.code).message;
    } catch (e) {
      throw 'An unknown error occurred: $e';
    }
  }
}
