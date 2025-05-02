import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:go_router/go_router.dart';
import 'package:roomate/core/snackBar/mySncakBar.dart';
import 'package:roomate/data/services/notifications/notification_service.dart';
import 'package:roomate/features/sign_up/controller/signup_controller.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../core/routes/route_constant.dart';
import '../../../data/repositories/auth_repository.dart';

class SplashController extends GetxController {
  final deviceStorage = GetStorage();
  final SignupController userController = Get.put(SignupController());

  @override
  Future<void> onInit() async {
    super.onInit();
    String? token = await NotificationService().getToken();
    print("_______________________________________$token");
    printDocIdsWithNotifications();
  }



  Future<void> printDocIdsWithNotifications() async {
    try {
      // Get a reference to the Firestore instance
      FirebaseFirestore firestore = FirebaseFirestore.instance;

      // Get a reference to the "Users" collection
      CollectionReference usersCollection = firestore.collection('Users');

      // Query to find documents where the 'notifications' field exists
      QuerySnapshot querySnapshot = await usersCollection.where('notifications', isNotEqualTo: null).get();

      // Print all document IDs
      for (var doc in querySnapshot.docs) {
        // print('-----------=DocId: ${doc.id}');
      }
    } catch (e) {
      print('------Error: $e');
    }
  }

  /// "rndcktfydr@privaterelay.appleid.com"

  // @override
  // void onReady() {
  //   // Delay to simulate splash screen delay
  //   Future.delayed(const Duration(milliseconds: 8000), () {
  //     // Call manageSession once the splash delay is over
  //     // manageSession will be called with the router passed in from the widget
  //   });
  //   super.onReady();
  // }

  // Pass GoRouter to this function instead of using context directly
  Future<void> manageSession(GoRouter router) async {
    await Future.delayed(Duration(seconds: 5)); // optional delay

    final user = FirebaseAuth.instance.currentUser;

    if (user == null) {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      bool onboardingComplete = prefs.getBool('onboarding_complete') ?? false;

      if (onboardingComplete) {
        router.pushReplacementNamed(RouteConstants.signup);
      } else {
        router.pushReplacementNamed(RouteConstants.onBoarding);
      }
      return;
    }

    // FirebaseAuth.instance.authStateChanges().listen((User? user) async {
    //   if (user != null) {
    //     await AuthRepository.instance.sendEmailVerification();
    //     await FirebaseAuth.instance.signOut();
    //     router.pushReplacementNamed(RouteConstants.login);
    //     return;
    //   }
    //
    //   if (user!.emailVerified) {
    //     await userController.fetchUserData();
    //     bool? status = userController.user.value.status;
    //
    //     if (status == true) {
    //       bool isRegistered = await checkIsRegistered(user.uid);
    //       isRegistered
    //           ? router.goNamed(RouteConstants.custom_bottom_bar)
    //           : router.goNamed(RouteConstants.tell_us_about_ur_screen);
    //     } else {
    //       router.pushReplacementNamed(RouteConstants.login);
    //     }
    //   }

    FirebaseAuth.instance.authStateChanges().listen((User? user) async {
      // Fetch user data
      await userController.fetchUserData();
      bool? status = userController.user.value.status;

      final user1 = FirebaseAuth.instance.currentUser;
      if (status == true) {
        // Check if the user is registered
        bool isRegistered = false;
        if (user1 != null) {
          isRegistered  = await checkIsRegistered(user1.uid);

        } else {
          print("Add Snackbar");
          // MySnackBar.showToast(message: 'User is not logged in.',);
        }

        if (isRegistered) {
          // Navigate to the home screen
          router.goNamed(RouteConstants.custom_bottom_bar);
        } else {
          // Navigate to the registration screen
          // router.pushReplacementNamed(RouteConstants.signup);
          router.goNamed(RouteConstants.signin_screen);
        }
      } else {
        // If the user's status is false, redirect to login
        router.pushReplacementNamed(RouteConstants.signup);
      }
    });

    // if (user != null) {
    //   FirebaseAuth.instance.authStateChanges().listen((User? user) {
    //     if (user != null && !user.emailVerified) {
    //       AuthRepository.instance.sendEmailVerification();
    //     }
    //   });
    //
    //   if (user.emailVerified) {
    //     await userController.fetchUserData();
    //     bool? status = userController.user.value.status;
    //
    //     if (status == true) {
    //       if (!deviceStorage.read("isFirstTime")) {
    //         await AppLocalStorage.init(user.uid);
    //       }
    //       var isRegistered = await checkIsRegistered();
    //       isRegistered
    //           ? router.goNamed(RouteConstants.custom_bottom_bar)
    //           : router.goNamed(RouteConstants.tell_us_about_ur_screen);
    //     }
    //   } else {
    //     AuthRepository.instance.sendEmailVerification();
    //     await FirebaseAuth.instance.signOut();
    //     router.pushReplacementNamed(RouteConstants.login);
    //   }
    // } else {
    //   bool isFirstTime = deviceStorage.read("isFirstTime") ?? true;
    //
    //   print(isFirstTime);
    //
    //   if (isFirstTime) {
    //     router.pushReplacementNamed(RouteConstants.custom_bottom_bar);
    //   } else {
    //     router.pushReplacementNamed(RouteConstants.login);
    //   }
    //
    //   deviceStorage.writeIfNull("isFirstTime", true);
    // }
  }

  Future<bool> checkIsRegistered(String uid) async {
    try {
      DocumentSnapshot userDoc =
      await FirebaseFirestore.instance.collection('Users').doc(uid).get();

      print('User ID ----------- $uid');

      if (userDoc.exists && userDoc.data() != null) {
        Map<String, dynamic> data = userDoc.data() as Map<String, dynamic>;
        return data['isRegistered'] ?? false;
      }
      return false;
    } catch (e) {
      print("Error checking registration status: $e");
      return false;
    }
  }
}

//   Future<bool> checkIsRegistered(String uid) async {
//     try {
//       // Get the current user
//       User? currentUser = FirebaseAuth.instance.currentUser;
//
//       if (currentUser == null) {
//         // If no user is signed in, return false
//         return false;
//       }
//
//       // Fetch the document from the 'Users' collection
//       DocumentSnapshot userDoc = await FirebaseFirestore.instance
//           .collection('Users')
//           .doc(currentUser.uid)
//           .get();
//
//       // Check if the 'isRegistered' field exists and is a boolean
//       if (userDoc.exists && userDoc.data() != null) {
//         Map<String, dynamic> data = userDoc.data() as Map<String, dynamic>;
//         return data['isRegistered'] ?? false;
//       }
//
//       // If the document doesn't exist or 'isRegistered' is not present, return false
//       return false;
//     } catch (e) {
//       // Log or handle any errors
//       print("Error checking registration status: $e");
//       return false;
//     }
//   }
// }
