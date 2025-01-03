import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:go_router/go_router.dart';
import 'package:roomate/core/common/controller/current_user_controller.dart';
import 'package:roomate/features/explore/controller/explore_controller.dart';
import 'package:roomate/features/sign_up/controller/signup_controller.dart';
import '../../../core/routes/route_constant.dart';
import '../../../data/data sources/local/app_local_storage.dart';
import '../../../data/repositories/auth_repository.dart';

class SplashController extends GetxController {
  final deviceStorage = GetStorage();
  SignupController userController = Get.put(SignupController());
  CurrentUserController currentUserController =
      Get.put(CurrentUserController());
  @override
  void onInit() {
    super.onInit();
    print("on session");
  }

  @override
  void onReady() {
    // Delay to simulate splash screen delay
    Future.delayed(const Duration(milliseconds: 3500), () {
      // Call manageSession once the splash delay is over
      // manageSession will be called with the router passed in from the widget
    });
    super.onReady();
  }

  // Pass GoRouter to this function instead of using context directly
  Future<void> manageSession(GoRouter router) async {
    await Future.delayed(Duration(seconds: 2)); // optional delay

    final user = FirebaseAuth.instance.currentUser;

    if (user != null) {
      FirebaseAuth.instance.authStateChanges().listen((User? user) {
        if (user != null && !user.emailVerified) {
          AuthRepository.instance.sendEmailVerification();
        }
      });

      if (user.emailVerified) {
        await userController.fetchUserData();
        bool? status = userController.user.value.status;

        if (status == true) {
          if (!deviceStorage.read("isFirstTime")) {
            await AppLocalStorage.init(user.uid);
          }
          var isRegistered = await checkIsRegistered();
          isRegistered
              ? router.goNamed(RouteConstants.custom_bottom_bar)
              : router.goNamed(RouteConstants.what_are_you_looking_for_screen);
        }
      } else {
        AuthRepository.instance.sendEmailVerification();
        await FirebaseAuth.instance.signOut();
        router.pushReplacementNamed(RouteConstants.login);
      }
    } else {
      bool isFirstTime = deviceStorage.read("isFirstTime") ?? true;

      if (isFirstTime) {
        router.pushReplacementNamed(RouteConstants.onBoarding);
      } else {
        router.pushReplacementNamed(RouteConstants.login);
      }

      deviceStorage.writeIfNull("isFirstTime", true);
    }
  }

  Future<bool> checkIsRegistered() async {
    try {
      // Get the current user
      User? currentUser = FirebaseAuth.instance.currentUser;

      if (currentUser == null) {
        // If no user is signed in, return false
        return false;
      }

      // Fetch the document from the 'Users' collection
      DocumentSnapshot userDoc = await FirebaseFirestore.instance
          .collection('Users')
          .doc(currentUser.uid)
          .get();

      // Check if the 'isRegistered' field exists and is a boolean
      if (userDoc.exists && userDoc.data() != null) {
        Map<String, dynamic> data = userDoc.data() as Map<String, dynamic>;
        return data['isRegistered'] ?? false;
      }

      // If the document doesn't exist or 'isRegistered' is not present, return false
      return false;
    } catch (e) {
      // Log or handle any errors
      print("Error checking registration status: $e");
      return false;
    }
  }
}
