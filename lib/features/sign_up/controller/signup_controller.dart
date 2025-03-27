import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../commonModals/user_model/userModel.dart';
import '../../../core/constant/app_colors.dart';
import '../../../core/constant/app_text.dart';
import '../../../core/network/network_manager.dart';
import '../../../core/routes/route_constant.dart';
import '../../../data/repositories/auth_repository.dart';
import '../../../data/repositories/user_repository.dart';

class SignupController extends GetxController {
  static SignupController get instance => Get.find();
  var email = ''.obs;
  var userName = ''.obs;
  var password = ''.obs;
  RxBool isPasswordVisible = false.obs;
  RxBool isPasswordIconVisible = false.obs;
  var isChecked = false.obs;
  RxBool isLoading = false.obs;
  RxBool isAppleLoading = false.obs;
  RxString mobNumber = ''.obs;
  Rx<UserModal> user = UserModal.empty().obs;
  final form_Key = GlobalKey<FormState>();
  final userRepository = Get.put(UserRepository2());
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController userNameController = TextEditingController();

  final FirebaseFirestore _db = FirebaseFirestore.instance;

  User? get authUser => _auth.currentUser;

  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();
  }

  void togglePasswordFieldVisibility() {
    isPasswordVisible.value = !isPasswordVisible.value;
  }

  void toggleCheckBox(bool value) {
    isChecked.value = value;
  }

  Future<void> fetchUserData() async {
    try {
      isLoading.value = false;

      final isConnected = await NetworkManager.instance.isConnected();
      if (!isConnected) {
        // CM.showSnackBar(
        //   context: context,
        //     message: AppText.noInternetMessage);
        user.value = await userRepository.fetchUserDetails();
        print("User Data : User Controller");
        // print(
        //     'User Data : User Controller ${user.value.user!.email}, ${user.value.status}');

        this.user.refresh();

        return;
      }
    } catch (e) {
      // user(UserModel.empty());

      // CM.showSnackBar(message: e.toString(), context: context);
    } finally {
      //userLoading.value = false;
    }
  }

  final FirebaseAuth _auth = FirebaseAuth.instance;

  void register(
      BuildContext context, String name, String email, String password) async {
    try {
      await _auth.createUserWithEmailAndPassword(
          email: email, password: password);
      // _navigateToHome(context);
    } catch (e) {
      _showSnackbar(context, "Error: ${e.toString()}");
    }
  }

  // void clickOnGoogleSignIn(GoRouter router, {required BuildContext context}) async {
  //   try {
  //     isLoading.value = true;
  //     // final isConnected = await NetworkManager.instance.isConnected();
  //     // if (!isConnected) {
  //     //   // CM.showSnackBar(
  //     //   //   message: AppText.noInternetMessage, context: context,
  //     //   // );
  //     //   // Remove Loader
  //     //
  //     //   isLoading.value = false;
  //     //   return;
  //     // }
  //
  //     var sign= await AuthRepository.instance.signInWIthGoogle(router, context);
  //     print('${sign?.user} and ${sign?.credential}');
  //
  //
  //     isLoading.value = false;
  //
  //
  //     // CM.showSnackBar(
  //     //     message:
  //     //         'Your account has been blocked. For support, kindly reach out to the Mostly Event Team.',
  //     //     duration: Duration(seconds: 4));
  //
  //   } catch (e) {
  //     isLoading.value = false;
  //     // CM.showSnackBar(context:context,message: e.toString());
  //     print(e.toString());
  //   }
  // }

  // void signInWithFacebook(BuildContext context) async {
  //   final LoginResult result = await FacebookAuth.instance.login();
  //   if (result.status == LoginStatus.success) {
  //     final accessToken = result.accessToken;
  //     if (accessToken != null) {
  //       final OAuthCredential credential = FacebookAuthProvider.credential(accessToken.tokenString);
  //       await _auth.signInWithCredential(credential);
  //       _navigateToHome(context);
  //     }
  //   } else {
  //     _showSnackbar(context, result.message ?? "Login Failed");
  //   }
  // }

  void logout(BuildContext context) async {
    await _auth.signOut();

    context.pushReplacementNamed(RouteConstants.login);
  }

  void _showSnackbar(BuildContext context, String message) {
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(message)));
  }

  Future<void> sendEmailVerification(User user) async {
    await user.sendEmailVerification();
    print("Verification email sent.");
  }

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    form_Key.currentState!.dispose();
  }

  static void showSnackBar(BuildContext context, String message,
      {bool isError = false}) {
    final snackBar = SnackBar(
      content: Text(
        message,
        style: TextStyle(color: isError ? Colors.white : Colors.black),
      ),
      backgroundColor: isError ? Colors.red : AppColor.lightGrey,
      duration: const Duration(seconds: 3),
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
    );

    ScaffoldMessenger.of(context).showSnackBar(snackBar);
  }
}
