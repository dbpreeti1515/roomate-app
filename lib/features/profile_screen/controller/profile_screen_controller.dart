
import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';

import '../../../core/common/controller/current_user_controller.dart';
import '../../tell_us_about_yourself/repository/tell_me_about_ur_repository.dart';


class ProfileDetailController extends GetxController {
 static ProfileDetailController get instance => Get.find();

 RxBool isProfileUpdate = false.obs;

}
