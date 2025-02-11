
import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';

import '../../../core/common/controller/current_user_controller.dart';
import '../../tell_us_about_yourself/repository/tell_me_about_ur_repository.dart';


class ProfileScreenController extends GetxController {
 static ProfileScreenController get instance => Get.find();

 RxBool isProfileUpdate = false.obs;
 RxBool isLoading = false.obs;
 BuildContext context ;
 ProfileScreenController(this.context) ;
 RxBool isInitilized = false.obs;
 RxBool onInitRun = false.obs;


  @override
  Future<void> onInit() async {
    CurrentUserController currentUserController = Get.put(CurrentUserController());
    if(onInitRun.value){
      return;
    }
    try {
      isInitilized.value = false;
      print("-----------------------------profile screen controller 1");
      await currentUserController.fetchUserDataUid(context);
    }  catch (e,s) {
      print("-----------------------------profile screen controller $s");
    } finally{
      isInitilized.value = true;
      print("-----------------------------profile screen controller 2");
      super.onInit();
    }

  }


}
