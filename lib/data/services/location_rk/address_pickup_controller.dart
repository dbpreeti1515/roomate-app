
import 'dart:developer';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:roomate/features/tell_us_about_yourself/controller/tell_us_about_ur_controller.dart';
import 'package:uuid/uuid.dart';

import '../../../core/utils/utils.dart';
import '../../../features/profile_multi_screen/profile_details/controller/profile_detail_controller.dart';
import 'address_auto_complete.dart';
class AddressPickupController extends GetxController {
  static AddressPickupController get instance => Get.find();
  // -- Variables
  Uuid uuid = const Uuid();
  TextEditingController addressController = TextEditingController();
  GlobalKey formKey = GlobalKey<FormState>();
  RxString userInput = ''.obs;
  String _sessionToken = '';
  final RxList _addressList = [].obs;
  final Rx<String> _selectedAddress = ''.obs;
  final RxInt _selectedIndex = 0.obs;


  // -- Getters
  RxList get addressList => _addressList;
  Rx get selectedAddress => _selectedAddress;
  RxInt get selectedIndex => _selectedIndex;
  // Add Listener to addressController
  @override
  void onInit() {
    super.onInit();
    addressController.addListener(() {
      _onChange();
    });
  }
  // OnChange Address Controller
  void _onChange() async {
    //
    if (_sessionToken.isEmpty) _sessionToken = uuid.v4();
    // Auto Adreess Suggestions
    _addressList.value = await AddressAutocomplete.getSuggestions(
      addressController.text,
      _sessionToken,
    );
  }
  void setSelectedAdress(BuildContext context, String address) {
    _selectedAddress.value = address;
    addressController.text = address;
    setLocationInTellMeAbout(address);
    setLocationProfileDetails(address);

  }
  void clearSelectedAddress() {
    _selectedAddress.value = "";
    addressController.text = "";
  }

  // Set Selected Address for Signup
  // void selectGoogleAddress(BuildContext context, String address) {
  //   final PublishRideController publishRideController =
  //       PublishRideController.instance;
  //   _selectedAddress.value = address;
  //   addressController.text = address;
  //   publishRideController.setFromAddress(context);
  //   print("======= selectedAddress on Tap ======");
  //   print(selectedAddress);
  //   GoRouter.of(context).pop();
  // }

  void setSelectedIndex(int index) {
    _selectedIndex.value = index;
    _selectedIndex.refresh();
  }
  // Get Address Cordinates
  Future getAddressCordinates() async {
    if (_selectedAddress.value.isNotEmpty) {
      var addresses = await Utils.getCordinates(_selectedAddress.value);
      final coordinates = addresses.first;
      return coordinates;
    }
  }
  // Clear All Fields
  void clearAllFields() {
    addressController.clear();
    _selectedAddress.value = '';
  }

  // -- Set Location to TellMeAbout Controller
void setLocationInTellMeAbout(String location)async{
    final cordinates = await Utils.getCordinates(location);
  TellMeAboutUrController.instance.updateLocation(locality: location, city: '' , lat: cordinates.first.latitude.toString(), lng: cordinates.first.longitude.toString(),);
    log('-----------latitude---------- ${cordinates.first.latitude.toString()}');
}

// -- Set Location to TellMeAbout Controller
void setLocationProfileDetails(String location) async {
    final cordinates = await Utils.getCordinates(location);
  ProfileDetailController.instance.updateLocation(locality: location, city: '' , lat: cordinates.first.latitude.toString(), lng: cordinates.first.longitude.toString(),);
    log('-----------latitude---------- ${cordinates.first.latitude.toString()}');
}

}